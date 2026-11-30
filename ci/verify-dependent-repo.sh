#!/bin/bash
#
# Validates that a dependent jEAP repository builds against a given version of the
# jeap-spring-boot-parent: clones the repository, points its <parent> at the given
# version and runs the repository's full Maven build.
#
# Designed to be invoked once per repository, so multiple repositories can be
# validated in parallel.

set -euo pipefail

DEFAULT_GIT_BASE_URL="ssh://git@bitbucket.bit.admin.ch/jeap"
GIT_HOST="bitbucket.bit.admin.ch"
VERSIONS_PLUGIN="org.codehaus.mojo:versions-maven-plugin:2.21.0"
# Proxy env vars would be inherited by the forked test JVMs (the AWS SDK reads them by default)
# and route Testcontainers traffic to the Docker bridge IP through the proxy, which fails.
# They are only removed from the test JVMs: the rest of the build (npm ci, Angular font
# inlining, ...) needs the proxy to reach the internet.
TEST_JVM_EXCLUDED_ENV_VARS="http_proxy,HTTP_PROXY,https_proxy,HTTPS_PROXY"
# Playwright downloads its browsers from within the test JVMs. It also reads all_proxy, which
# neither the AWS SDK nor the JVM do, so the proxy is handed to it that way (see export_all_proxy).

REPO_NAME=""
PARENT_VERSION=""
BRANCH="master"
WORK_DIR="./dependent-repos"
SETTINGS_FILE=""
NPMRC_FILE=""
GIT_BASE_URL="${DEFAULT_GIT_BASE_URL}"

usage() {
    cat <<EOF
Usage: $(basename "${BASH_SOURCE[0]}") [options] <repo-name> <parent-version>

Clones the given repository, sets its jeap-spring-boot-parent version
to <parent-version> and runs ./mvnw verify on it.

Arguments:
  repo-name                 Repository to validate (e.g. jeap-oauth-mock-server)
  parent-version            jeap-spring-boot-parent version to validate against

Options:
  -b, --branch <branch>       Branch to check out (default: ${BRANCH})
  -w, --work-dir <dir>        Directory to clone into (default: ${WORK_DIR})
  -s, --settings <file>       Maven settings.xml passed to mvnw (default: none)
  -n, --npmrc <file>          npm config file (e.g. with the Nexus npm mirror and its credentials).
                              Its registry replaces the repository's own npm registry, so npm
                              does not depend on the internet proxy (default: none)
  -g, --git-base-url <url>    Clone base URL (default: ${DEFAULT_GIT_BASE_URL})
  -h, --help                  Show this help
EOF
}

log() {
    echo "[${REPO_NAME:-verify-dependent-repo}] $*"
}

fail() {
    log "ERROR: $*" >&2
    exit 1
}

parse_args() {
    local positional=()
    while [[ $# -gt 0 ]]; do
        case "$1" in
            -b|--branch)
                [[ $# -ge 2 ]] || fail "Option $1 requires an argument"
                BRANCH="$2"
                shift 2
                ;;
            -w|--work-dir)
                [[ $# -ge 2 ]] || fail "Option $1 requires an argument"
                WORK_DIR="$2"
                shift 2
                ;;
            -s|--settings)
                [[ $# -ge 2 ]] || fail "Option $1 requires an argument"
                SETTINGS_FILE="$2"
                shift 2
                ;;
            -n|--npmrc)
                [[ $# -ge 2 ]] || fail "Option $1 requires an argument"
                NPMRC_FILE="$2"
                shift 2
                ;;
            -g|--git-base-url)
                [[ $# -ge 2 ]] || fail "Option $1 requires an argument"
                GIT_BASE_URL="$2"
                shift 2
                ;;
            -h|--help)
                usage
                exit 0
                ;;
            -*)
                usage >&2
                fail "Unknown option: $1"
                ;;
            *)
                positional+=("$1")
                shift
                ;;
        esac
    done

    if [[ ${#positional[@]} -ne 2 ]]; then
        usage >&2
        fail "Expected exactly 2 arguments (repo-name, parent-version), got ${#positional[@]}"
    fi
    REPO_NAME="${positional[0]}"
    PARENT_VERSION="${positional[1]}"

    if [[ -n "${SETTINGS_FILE}" && ! -f "${SETTINGS_FILE}" ]]; then
        fail "Maven settings file not found: ${SETTINGS_FILE}"
    fi
    if [[ -n "${NPMRC_FILE}" && ! -f "${NPMRC_FILE}" ]]; then
        fail "npm config file not found: ${NPMRC_FILE}"
    fi
}

# Trusts the git host's SSH key if it is not known yet (no-op for non-ssh URLs).
ensure_known_hosts() {
    [[ "${GIT_BASE_URL}" == ssh://* ]] || return 0
    mkdir -p ~/.ssh
    if ! grep -qs "${GIT_HOST}" ~/.ssh/known_hosts; then
        log "Adding ${GIT_HOST} to ~/.ssh/known_hosts"
        ssh-keyscan -t rsa "${GIT_HOST}" >> ~/.ssh/known_hosts
    fi
}

checkout_repo() {
    local repo_url="${GIT_BASE_URL}/${REPO_NAME}.git"
    local target_dir="${WORK_DIR}/${REPO_NAME}"
    [[ ! -e "${target_dir}" ]] || fail "Target directory already exists: ${target_dir}"
    log "Cloning ${repo_url} (branch ${BRANCH}) into ${target_dir}"
    git clone --depth 1 --branch "${BRANCH}" "${repo_url}" "${target_dir}"
}

mvnw() {
    local settings_args=()
    if [[ -n "${SETTINGS_FILE}" ]]; then
        settings_args=(-s "${SETTINGS_FILE}")
    fi
    ./mvnw -B "${settings_args[@]}" "$@"
}

set_parent_version() {
    log "Setting jeap-spring-boot-parent version to ${PARENT_VERSION}"
    mvnw "${VERSIONS_PLUGIN}:update-parent" \
        "-DparentVersion=${PARENT_VERSION}" \
        -DskipResolution=true \
        -DgenerateBackupPoms=false
}

run_verify() {
    log "Running ./mvnw verify"
    if ! mvnw verify \
        "-Dsurefire.excludedEnvironmentVariables=${TEST_JVM_EXCLUDED_ENV_VARS}" \
        "-Dfailsafe.excludedEnvironmentVariables=${TEST_JVM_EXCLUDED_ENV_VARS}"; then
        print_npm_debug_log
        fail "./mvnw verify failed"
    fi
}

# npm only prints the path of its debug log on failure. The log lives in the build
# container and is gone after the job, so print its errors and its last lines.
print_npm_debug_log() {
    local logs_dir="${npm_config_cache:-${HOME}/.npm}/_logs"
    local latest_log
    latest_log="$(ls -t "${logs_dir}"/*-debug-*.log 2>/dev/null | head -n 1 || true)"
    [[ -n "${latest_log}" ]] || return 0
    log "Errors and warnings in the npm debug log ${latest_log}:"
    grep -E '^[0-9]+ (error|warn) ' "${latest_log}" | tail -n 80 || true
    log "Last lines of the npm debug log ${latest_log}:"
    tail -n 40 "${latest_log}"
}

# Points npm at the registry of the given npm config file instead of the registry configured
# by the repository (usually registry.npmjs.org, reachable only through the unreliable internet
# proxy). npm_config_registry overrides the repository's .npmrc, and npm rewrites the
# registry.npmjs.org URLs in package-lock.json to it (replace-registry-host defaults to npmjs).
configure_npm_registry() {
    [[ -n "${NPMRC_FILE}" ]] || return 0
    local registry registry_host existing_no_proxy
    registry="$(sed -n 's/^registry=//p' "${NPMRC_FILE}" | head -n 1 | tr -d '[:space:]')"
    [[ -n "${registry}" ]] || fail "No registry configured in npm config file: ${NPMRC_FILE}"
    registry_host="$(sed -E 's#^[a-z]+://([^/:]+).*#\1#' <<< "${registry}")"
    existing_no_proxy="${no_proxy:-${NO_PROXY:-}}"

    log "Using npm registry ${registry}"
    export npm_config_userconfig="${NPMRC_FILE}"
    export npm_config_registry="${registry}"
    # The registry is internal, it must not be accessed through the internet proxy
    export npm_config_noproxy="${existing_no_proxy:+${existing_no_proxy},}${registry_host}"
    # The audit endpoint is not needed to verify the build and would go to registry.npmjs.org
    export npm_config_audit=false
}

# Exports all_proxy from the generic proxy env vars, unless already set.
export_all_proxy() {
    [[ -z "${all_proxy:-}${ALL_PROXY:-}" ]] || return 0
    local proxy="${https_proxy:-${HTTPS_PROXY:-${http_proxy:-${HTTP_PROXY:-}}}}"
    [[ -z "${proxy}" ]] || export all_proxy="${proxy}"
}

main() {
    parse_args "$@"

    # Absolute path, as it is used again after changing into the repo directory
    mkdir -p "${WORK_DIR}"
    WORK_DIR="$(cd "${WORK_DIR}" && pwd)"

    # Each repository gets its own Maven wrapper home so parallel invocations
    # do not race on the Maven distribution download.
    export MAVEN_USER_HOME="${WORK_DIR}/${REPO_NAME}/.m2"
    export MAVEN_OPTS="${MAVEN_OPTS:--Xms1G -Xmx2G -XX:MaxMetaspaceSize=1G -Dorg.slf4j.simpleLogger.log.org.apache.maven.cli.transfer.Slf4jMavenTransferListener=warn}"

    export_all_proxy
    configure_npm_registry
    ensure_known_hosts
    checkout_repo
    cd "${WORK_DIR}/${REPO_NAME}"
    set_parent_version
    run_verify
    log "Validation of ${REPO_NAME}@${BRANCH} against parent ${PARENT_VERSION} succeeded"
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
    main "$@"
fi
