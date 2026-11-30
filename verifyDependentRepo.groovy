// Validates that a dependent jEAP repository builds against a given version of the
// jeap-spring-boot-parent. Triggered once per repository (in parallel).
//
// Jenkins job: BIT/jEAP/jeap.jeap-spring-boot-parent.verify-dependent-repo
// (Pipeline script from SCM, script path verifyDependentRepo.groovy — deliberately not named
// Jenkinsfile.* so the seed job does not auto-create a parameterless job for it)

@Library('jeap-microservice-pipeline@v2')
import ch.admin.bit.jeap.microservicePipeline.config.Config
import ch.admin.bit.jeap.microservicePipeline.helper.Docker
import ch.admin.bit.jeap.microservicePipeline.helper.Git
import ch.admin.bit.jeap.microservicePipeline.maven.Maven

pipeline {
    agent { node { label 'docker' } }

    options {
        buildDiscarder(logRotator(numToKeepStr: '20'))
        timeout(time: 30, unit: 'MINUTES')
        timestamps()
    }

    parameters {
        string(name: 'REPO_NAME', defaultValue: '', description: 'Repository to validate (e.g. jeap-oauth-mock-server)')
        string(name: 'PARENT_VERSION', defaultValue: '', description: 'jeap-spring-boot-parent version to validate against')
        string(name: 'REPO_BRANCH', defaultValue: 'master', description: 'Branch of the repository to validate')
    }

    stages {
        stage('Verify repository against jEAP parent') {
            steps {
                script {
                    if (!params.REPO_NAME || !params.PARENT_VERSION) {
                        error 'Parameters REPO_NAME and PARENT_VERSION are required'
                    }
                    currentBuild.description = "${params.REPO_NAME}@${params.REPO_BRANCH} vs parent ${params.PARENT_VERSION}"
                    Docker docker = new Docker('bit/eclipse-temurin-node-extras:25-node-24-browsers', this, 'jenkins')
                    // docker.sock is mounted because the repositories' integration tests use Testcontainers
                    docker.runInContainer('-v /var/run/docker.sock:/var/run/docker.sock', [:]) {
                        sshagent(['bitbucketCredentials']) {
                            Maven maven = new Maven(new Config([:]), new Git(this), this)
                            // writes ${WORKSPACE}/settings.xml and ${WORKSPACE}/.npmrc (Nexus mirrors + credentials)
                            maven.setup()
                            sh label: "Verify ${params.REPO_NAME} with parent ${params.PARENT_VERSION}",
                               script: "ci/verify-dependent-repo.sh " +
                                       "--work-dir '${WORKSPACE}/dependent-repos' " +
                                       "--settings '${WORKSPACE}/settings.xml' " +
                                       "--npmrc '${WORKSPACE}/.npmrc' " +
                                       "--branch '${params.REPO_BRANCH}' " +
                                       "'${params.REPO_NAME}' '${params.PARENT_VERSION}'"
                        }
                    }
                }
            }
        }
    }

    post { always { cleanWs() } }
}
