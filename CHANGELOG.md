# Changelog

## [44.2.0] - 2026-12-22

### Changed
- Update parent from 15.4.1 to 15.5.0
- update jeap-truststore-maven-plugin from 3.86.0 to 3.87.0
- update jeap-spring-boot-roles-anywhere-starter from 3.88.0 to 3.89.0
- update jeap-spring-boot-tls-starter from 19.86.0 to 19.87.0
- update jeap-spring-boot-config-aws-starter from 19.88.0 to 19.89.0
- update jeap-db-schema-publisher from 3.87.0 to 3.88.0
- update jeap-spring-boot-jwe-starter from 1.81.0 to 1.82.0
- update jeap-spring-boot-db-rhos-starter from 19.87.0 to 19.88.0
- update jeap-spring-boot-starters from 25.52.0 to 25.53.1
- No changes. Republished to fix a missing artifact in the previous release.
- update jeap-open-api-publisher from 8.51.0 to 8.52.0
- update jeap-spring-boot-security-client-starter from 25.52.0 to 25.53.1
- update jeap-spring-boot-mcp-starter from 1.24.0 to 1.25.0
- update jeap-starter from 25.52.0 to 25.53.1
- update jeap-opensearch-index-type from 1.84.0 to 1.85.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.66.0 to 3.67.0
- update jeap-opensearch-searchitem-api from 3.53.0 to 3.54.0
- update jeap-opensearch-client-starter from 3.53.0 to 3.54.0
- update jeap-crypto from 11.52.0 to 11.53.1
- update jeap-messaging from 19.57.0 to 19.58.0
- update jeap-messaging-outbox from 19.6.0 to 19.7.0
- update jeap-server-sent-events from 13.56.0 to 13.57.0
- update jeap-reaction-observer from 12.1.0 to 12.2.0
- Clearer failure of the start when the URL or the client registration of the transport http is missing: it names why
  the transport is http, both settings, and `jeap.reaction.observer.enabled=false` for tests and local runs.
- update jeap-messaging-sequential-inbox from 22.52.0 to 22.53.0
- update jeap-spring-boot-security-starter from 25.52.0 to 25.53.1
- update jeap-spring-modulith-error-handling-starter from 1.64.0 to 1.65.0
- update jeap-audit from 11.58.0 to 11.59.0

## [44.1.0] - 2026-12-21

### Changed
- Update parent from 15.3.0 to 15.4.1
- update jeap-opensearch-index-type from 1.83.0 to 1.84.0
- update jeap-truststore-maven-plugin from 3.85.0 to 3.86.0
- update jeap-spring-boot-roles-anywhere-starter from 3.87.0 to 3.88.0
- update jeap-spring-boot-tls-starter from 19.85.0 to 19.86.0
- update jeap-spring-boot-config-aws-starter from 19.87.0 to 19.88.0
- update jeap-db-schema-publisher from 3.86.0 to 3.87.0
- update jeap-spring-boot-jwe-starter from 1.80.0 to 1.81.0
- update jeap-spring-boot-starters from 25.51.0 to 25.52.0
- update jeap-spring-boot-db-rhos-starter from 19.86.0 to 19.87.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.65.0 to 3.66.0
- update jeap-open-api-publisher from 8.50.0 to 8.51.0
- update jeap-spring-boot-security-client-starter from 25.51.0 to 25.52.0
- update jeap-spring-boot-mcp-starter from 1.23.0 to 1.24.0
- update jeap-starter from 25.51.0 to 25.52.0
- update jeap-opensearch-searchitem-api from 3.52.0 to 3.53.0
- update jeap-opensearch-client-starter from 3.52.0 to 3.53.0
- update jeap-crypto from 11.51.0 to 11.52.0
- update jeap-spring-boot-vault-starter from 25.51.0 to 25.52.0
- update jeap-messaging from 19.56.0 to 19.57.0
- update jeap-server-sent-events from 13.55.0 to 13.56.0
- update jeap-messaging-outbox from 19.5.0 to 19.6.0
- update jeap-messaging-sequential-inbox from 22.51.0 to 22.52.0
- update jeap-spring-boot-security-starter from 25.51.0 to 25.52.0
- update jeap-reaction-observer from 12.0.0 to 12.1.0
- update jeap-spring-modulith-error-handling-starter from 1.63.0 to 1.64.0
- update jeap-audit from 11.57.0 to 11.58.0

## [44.0.0] - 2026-12-21
### Changed
- update jeap-reaction-observer from 11.59.0 to 12.0.0
- Property `jeap.reaction.observer.reporting.transport` (`kafka` or `http`) chooses the way an instance reports its
  reactions. Not set, it follows the service: `kafka` with jEAP Messaging, else `http`.
- Module `jeap-reaction-observer-core-autoconfigure`: the Spring configuration of the core, without jEAP Messaging,
  Kafka or Avro. The starter brings it.
- Transport `http`: module `jeap-reaction-observer-http-reporter`, part of the starter, sends the reactions as
  reaction reports to the ingestion API of the Reaction Observer Service (version 15.0.0 or later), authenticated by
  OAuth2 client credentials of a client registration the service brings (e.g. with
  `jeap-spring-boot-security-client-starter`), configured with `jeap.reaction.observer.reporting.http.*`. Missing settings fail the
  start. An interval larger than `jeap.reaction.observer.reporting.http.max-body-size` is sent as several reports.
  Metrics `jeap.reaction.observer.reports` and `jeap.reaction.observer.reports.discarded`.
- Internal refactoring without change of behaviour: the core hands identifications and counts over to a reporter of
  the transport; the Kafka event publication is the reporter of the transport `kafka`. Events, reaction ids and the
  reaction model version are unchanged.
- `ReactionsObservedEventScheduler` is replaced by `ReactionReportingScheduler` in the core.
- The starter can be used by every service, also one without jEAP Messaging: it no longer brings jEAP Messaging,
  Kafka, Avro or a schema registry, and activates only what fits the service. The observation of messages and the
  transport `kafka` are active with jEAP Messaging, which services that use it bring themselves; without it the
  starter reports by `http`. Services that got jEAP Messaging only through the starter have to declare a dependency
  on jEAP Messaging (`jeap-messaging-infrastructure-kafka`) themselves to keep reporting by `kafka`.
- Keep Kafka count events distinct when the clock moves back.

## [43.5.0] - 2026-12-19

### Changed
- Update parent from 15.2.0 to 15.3.0
- update jeap-spring-boot-tls-starter from 19.84.0 to 19.85.0
- update jeap-spring-boot-config-aws-starter from 19.86.0 to 19.87.0
- update jeap-spring-boot-roles-anywhere-starter from 3.86.0 to 3.87.0
- update jeap-db-schema-publisher from 3.85.0 to 3.86.0
- update jeap-spring-boot-db-rhos-starter from 19.85.0 to 19.86.0
- update jeap-spring-boot-jwe-starter from 1.79.0 to 1.80.0
- update jeap-spring-boot-starters from 25.50.0 to 25.51.0
- update jeap-open-api-publisher from 8.49.0 to 8.50.0
- update jeap-spring-boot-security-client-starter from 25.50.0 to 25.51.0
- update jeap-spring-boot-mcp-starter from 1.22.0 to 1.23.0
- update jeap-starter from 25.50.0 to 25.51.0
- update jeap-crypto from 11.50.0 to 11.51.0
- update jeap-spring-boot-vault-starter from 25.50.0 to 25.51.0
- update jeap-messaging from 19.55.1 to 19.56.0
- update jeap-server-sent-events from 13.54.1 to 13.55.0
- update jeap-messaging-outbox from 19.4.1 to 19.5.0
- update jeap-reaction-observer from 11.58.1 to 11.59.0
- update jeap-messaging-sequential-inbox from 22.50.1 to 22.51.0
- update jeap-spring-boot-security-starter from 25.50.0 to 25.51.0
- update jeap-spring-modulith-error-handling-starter from 1.62.1 to 1.63.0
- update jeap-audit from 11.56.1 to 11.57.0
- update jeap-opensearch-index-type from 1.82.0 to 1.83.0
- update jeap-truststore-maven-plugin from 3.84.0 to 3.85.0
- update jeap-opensearch-searchitem-api from 3.51.0 to 3.52.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.64.0 to 3.65.0
- update jeap-opensearch-client-starter from 3.51.0 to 3.52.0

## [43.4.0] - 2026-12-18

### Changed
- Update parent from 15.1.1 to 15.2.0
- update jeap-truststore-maven-plugin from 3.83.0 to 3.84.0
- update jeap-spring-boot-tls-starter from 19.83.0 to 19.84.0
- update jeap-spring-boot-roles-anywhere-starter from 3.85.0 to 3.86.0
- update jeap-spring-boot-config-aws-starter from 19.85.0 to 19.86.0
- update jeap-opensearch-index-type from 1.81.0 to 1.82.0
- update jeap-db-schema-publisher from 3.84.0 to 3.85.0
- update jeap-spring-boot-db-rhos-starter from 19.84.0 to 19.85.0
- update jeap-spring-boot-starters from 25.49.0 to 25.50.0
- update jeap-spring-boot-jwe-starter from 1.78.0 to 1.79.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.63.0 to 3.64.0
- update jeap-open-api-publisher from 8.48.0 to 8.49.0
- update jeap-spring-boot-security-client-starter from 25.49.0 to 25.50.0
- update jeap-spring-boot-mcp-starter from 1.21.0 to 1.22.0
- update jeap-starter from 25.49.0 to 25.50.0
- update jeap-opensearch-client-starter from 3.50.0 to 3.51.0
- update jeap-crypto from 11.49.0 to 11.50.0
- update jeap-spring-boot-vault-starter from 25.49.0 to 25.50.0
- update jeap-opensearch-searchitem-api from 3.50.0 to 3.51.0
- update jeap-messaging from 19.54.0 to 19.55.0
- update jeap-server-sent-events from 13.53.0 to 13.54.0
- update jeap-messaging-outbox from 19.3.0 to 19.4.0
- update jeap-messaging-sequential-inbox from 22.49.0 to 22.50.0
- update jeap-spring-boot-security-starter from 25.49.0 to 25.50.0
- update jeap-reaction-observer from 11.57.0 to 11.58.0
- update jeap-spring-modulith-error-handling-starter from 1.61.0 to 1.62.0
- update jeap-audit from 11.55.0 to 11.56.0
- update jeap-messaging from 19.55.0 to 19.55.1
- Fixed flaky encryption integration tests in `jeap-messaging-confluent-schema-registry`: poll until records arrive instead of a single short poll
- update jeap-server-sent-events from 13.54.0 to 13.54.1
- update jeap-messaging-outbox from 19.4.0 to 19.4.1
- update jeap-messaging-sequential-inbox from 22.50.0 to 22.50.1
- update jeap-reaction-observer from 11.58.0 to 11.58.1
- update jeap-spring-modulith-error-handling-starter from 1.62.0 to 1.62.1
- update jeap-audit from 11.56.0 to 11.56.1

## [43.3.0] - 2026-12-17
### Changed
- update jeap-messaging-outbox from 19.2.0 to 19.3.0
- `JeapKafkaMessageCallback.onSend` is now invoked after the commit instead of while a message is put into the outbox, and no
  longer for transactions that are rolled back, e.g. in tests. See [`onSend` callbacks](https://github.com/jeap-admin-ch/jeap-messaging-outbox/blob/main/docs/sending-messages.md#onsend-callbacks).
- If the outbox is called after the commit or rollback of the surrounding transaction, it now logs an error, and it rejects
  messages with Kafka headers or of encrypted message types with a `TransactionalOutboxException`. See
  [Do not send while a transaction completes](https://github.com/jeap-admin-ch/jeap-messaging-outbox/blob/main/docs/sending-messages.md#do-not-send-while-a-transaction-completes).
- Log and exception messages about a message that could not be sent now contain its `messageId`.
- **Breaking**, only for code that creates a `TransactionalOutbox` itself: the constructor parameter
  `List<JeapKafkaMessageCallback>` was replaced by `AfterCommitMessageCallbackInvoker`, and `TransactionalOutboxConfiguration`
  was added.
- **Breaking**, only for code that implements `DeferredMessageRepository` or calls `DeferredMessage.createDeferredMessage(..)`:
  new method `isJoinedToTransaction()` and new parameter `scheduleAfter`.
- Messages sent with `sendMessage(..)` without transaction synchronization or while the transaction was already being committed
  could get stranded, i.e. they were never sent. The relay now sends them, see
  [Fallback to the relay](https://github.com/jeap-admin-ch/jeap-messaging-outbox/blob/main/docs/sending-messages.md#fallback-to-the-relay).
  - **Upgrade:** messages that are already stranded are not sent automatically, see
    [Stranded messages](https://github.com/jeap-admin-ch/jeap-messaging-outbox/blob/main/docs/failure-handling.md#stranded-messages).
- The gauge `outbox_messages_oldest_waiting_age_seconds` no longer counts stranded messages.
- Some permanent Kafka errors were not recognized as such, so the relay kept retrying the message and did not send the messages
  behind it: message too large for the topic, no write access to the topic, topic does not exist, and message rejected as invalid
  (new failure reason `INVALID_RECORD`). These messages are now marked as failed.
  - **Upgrade:** messages that have blocked the relay up to now are marked as failed, too. Resend them once the cause has been
    fixed and all instances have been upgraded.
  - **Rollback:** older versions cannot read the failure reason `INVALID_RECORD`, remove it first. See
    [Upgrade and rollback](https://github.com/jeap-admin-ch/jeap-messaging-outbox/blob/main/docs/failure-handling.md#upgrade-and-rollback).
- update jeap-spring-modulith-error-handling-starter from 1.60.0 to 1.61.0
- update jeap-audit from 11.54.0 to 11.55.0

## [43.2.0] - 2026-12-17
### Changed
- update jeap-crypto from 11.48.0 to 11.49.0
- Improved the validation of Vault key references: the secret engine path and the key name may contain letters, digits, `_`, `-` and `.`, with path segments separated by a single `/`. The path and the key name are each limited to 512 characters. Other secret engine paths and key names are no longer supported, neither in the configuration nor when decrypting existing data.
- Vault key references are now validated when they are created, e.g. from the configuration at application startup.
- Key references and key provider ids that are not valid are no longer included in exception messages.
- update jeap-messaging from 19.53.0 to 19.54.0
- update jeap-server-sent-events from 13.52.0 to 13.53.0
- update jeap-messaging-outbox from 19.1.0 to 19.2.0
- update jeap-messaging-sequential-inbox from 22.48.0 to 22.49.0
- update jeap-reaction-observer from 11.56.0 to 11.57.0
- update jeap-spring-modulith-error-handling-starter from 1.59.0 to 1.60.0
- update jeap-audit from 11.53.0 to 11.54.0

## [43.1.0] - 2026-12-16

### Changed
- Update parent from 15.1.0 to 15.1.1
- update jeap-truststore-maven-plugin from 3.82.0 to 3.83.0
- update jeap-spring-boot-tls-starter from 19.82.0 to 19.83.0
- update jeap-spring-boot-config-aws-starter from 19.84.0 to 19.85.0
- update jeap-opensearch-index-type from 1.80.0 to 1.81.0
- update jeap-spring-boot-roles-anywhere-starter from 3.84.0 to 3.85.0
- update jeap-db-schema-publisher from 3.83.0 to 3.84.0
- update jeap-spring-boot-jwe-starter from 1.77.0 to 1.78.0
- update jeap-spring-boot-starters from 25.48.0 to 25.49.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.62.0 to 3.63.0
- update jeap-spring-boot-mcp-starter from 1.20.0 to 1.21.0
- update jeap-starter from 25.48.0 to 25.49.0
- update jeap-opensearch-searchitem-api from 3.49.0 to 3.50.0
- update jeap-opensearch-client-starter from 3.49.0 to 3.50.0
- update jeap-crypto from 11.47.0 to 11.48.0
- update jeap-spring-boot-vault-starter from 25.48.0 to 25.49.0
- update jeap-messaging from 19.52.0 to 19.53.0
- update jeap-server-sent-events from 13.51.0 to 13.52.0
- update jeap-messaging-outbox from 19.0.0 to 19.1.0
- update jeap-messaging-sequential-inbox from 22.47.0 to 22.48.0
- update jeap-spring-boot-security-starter from 25.48.0 to 25.49.0
- update jeap-reaction-observer from 11.55.0 to 11.56.0
- update jeap-spring-modulith-error-handling-starter from 1.58.0 to 1.59.0
- update jeap-audit from 11.52.0 to 11.53.0
- update jeap-open-api-publisher from 8.47.0 to 8.48.0
- update jeap-spring-boot-security-client-starter from 25.48.0 to 25.49.0
- update jeap-spring-boot-db-rhos-starter from 19.83.0 to 19.84.0

## [43.0.0] - 2026-12-16
### Changed
- update jeap-messaging from 19.51.0 to 19.52.0
- The Glue serializer fails with an explanatory `IllegalStateException` instead of a `NullPointerException` if a value of
  an encrypted message type is serialized without record headers.
- Documented the rotation of the publisher certificate and that encryption requires record headers.
- update jeap-server-sent-events from 13.50.0 to 13.51.0
- update jeap-messaging-sequential-inbox from 22.46.0 to 22.47.0
- update jeap-reaction-observer from 11.54.0 to 11.55.0
- update jeap-messaging-outbox from 18.51.0 to 19.0.0
- Message types whose producer contract declares an `encryptionKeyId` are now signed and encrypted with jeap-crypto when they are
  put into the outbox. Previously they were stored and sent in plain text (Confluent) or could not be enqueued (Glue,
  `NullPointerException`). The signature and encryption headers are stored in `deferred_message_header` and sent unchanged by the
  relay. See [Encryption and signing](https://github.com/jeap-admin-ch/jeap-messaging-outbox/blob/main/docs/encryption-and-signing.md).
- update jeap-messaging from 19.51.0 to 19.52.0.
- **Breaking:** The table `deferred_message_header` is now part of the outbox schema and required in every service, see
  [Database](https://github.com/jeap-admin-ch/jeap-messaging-outbox/blob/main/docs/database.md#header-storage). Create it with a migration before you update. The application fails to start if the
  table cannot be read. The property `jeap.messaging.transactional-outbox.headers-enabled` was removed, header storage is
  always on. The built-in header repository builds its own `JdbcTemplate` from the primary `DataSource`. Services that create their
  schema with `spring.jpa.hibernate.ddl-auto` (for example in tests) need a script for this table, because it has no JPA entity.
- **Breaking:** The constructor of `TransactionalOutbox` has a new parameter `OutboxMessageHeadersRepository` and its method
  `setMessageHeadersRepository` was removed.
- **Breaking:** `OutboxMetrics.countMessagingSend` has a new parameter `boolean encrypted`, `DeferredMessageRepository` has a new method
  `findCreatedOfOldestWaitingMessage()`, and custom `MessageSerializer` implementations must implement the new method
  `isEncryptionRequired` and, if it returns `true`, override `serializeMessage(message, topic, headers)` and
  `serializeKey(key, topic, headers)` (they delegate to the old methods by default).
- Messages of encrypted types that are still plain text when the outbox is updated are signed and encrypted when they are sent,
  see [Rollout](https://github.com/jeap-admin-ch/jeap-messaging-outbox/blob/main/docs/encryption-and-signing.md#rollout).
- **Rollback:** Do not roll back to 18.x while encrypted message types are in use, see
  [Rollback](https://github.com/jeap-admin-ch/jeap-messaging-outbox/blob/main/docs/encryption-and-signing.md#rollback). Older instances cannot read the new failure reasons either.
- New send failure reason `ENCRYPTION_FAILED`, see [Failure handling](https://github.com/jeap-admin-ch/jeap-messaging-outbox/blob/main/docs/failure-handling.md).
- New gauge `outbox_messages_oldest_waiting_age_seconds` and `encrypted` tag value on the `jeap_messaging` send metric, see
  [Metrics](https://github.com/jeap-admin-ch/jeap-messaging-outbox/blob/main/docs/metrics.md).
- The header name `jeap_encrypted_value` is reserved.
- update jeap-spring-modulith-error-handling-starter from 1.57.0 to 1.58.0
- update jeap-audit from 11.51.0 to 11.52.0

## [42.9.0] - 2026-12-15

### Changed
- Update parent from 15.0.0 to 15.1.0
- update jeap-spring-boot-tls-starter from 19.81.0 to 19.82.0
- update jeap-opensearch-index-type from 1.79.0 to 1.80.0
- update jeap-db-schema-publisher from 3.82.0 to 3.83.0
- update jeap-spring-boot-roles-anywhere-starter from 3.83.0 to 3.84.0
- update jeap-spring-boot-config-aws-starter from 19.83.0 to 19.84.0
- update jeap-spring-boot-jwe-starter from 1.76.0 to 1.77.0
- update jeap-spring-boot-db-rhos-starter from 19.82.0 to 19.83.0
- update jeap-spring-boot-starters from 25.47.1 to 25.48.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.61.0 to 3.62.0
- update jeap-open-api-publisher from 8.46.0 to 8.47.0
- update jeap-spring-boot-security-client-starter from 25.47.1 to 25.48.0
- update jeap-opensearch-searchitem-api from 3.48.1 to 3.49.0
- update jeap-starter from 25.47.1 to 25.48.0
- update jeap-spring-boot-mcp-starter from 1.19.1 to 1.20.0
- update jeap-opensearch-client-starter from 3.48.1 to 3.49.0
- update jeap-crypto from 11.46.1 to 11.47.0
- update jeap-spring-boot-vault-starter from 25.47.1 to 25.48.0
- update jeap-messaging from 19.50.1 to 19.51.0
- update jeap-messaging-outbox from 18.50.1 to 18.51.0
- update jeap-server-sent-events from 13.49.1 to 13.50.0
- update jeap-messaging-sequential-inbox from 22.45.1 to 22.46.0
- update jeap-spring-boot-security-starter from 25.47.1 to 25.48.0
- update jeap-reaction-observer from 11.53.1 to 11.54.0
- update jeap-spring-modulith-error-handling-starter from 1.56.1 to 1.57.0
- update jeap-audit from 11.50.1 to 11.51.0
- update jeap-truststore-maven-plugin from 3.81.0 to 3.82.0

## [42.8.1] - 2026-12-15
### Changed
- update jeap-spring-boot-starters from 25.47.0 to 25.47.1
- security-starter: read the client id of access tokens from the claims `client_id`, `azp` and `clientId` (in this order) instead of from `clientId` only. `JeapAuthenticationToken.getClientId()` and the log messages about tokens without an audience now also provide the client id for user tokens issued by Keycloak.
- security-starter: the log message about a token with a non-matching audience now identifies the token (issuer, subject, client id, context, audience).
- update jeap-spring-boot-mcp-starter from 1.19.0 to 1.19.1
- update jeap-starter from 25.47.0 to 25.47.1
- update jeap-crypto from 11.46.0 to 11.46.1
- update jeap-spring-boot-vault-starter from 25.47.0 to 25.47.1
- update jeap-opensearch-searchitem-api from 3.48.0 to 3.48.1
- update jeap-opensearch-client-starter from 3.48.0 to 3.48.1
- update jeap-messaging from 19.50.0 to 19.50.1
- update jeap-server-sent-events from 13.49.0 to 13.49.1
- update jeap-messaging-outbox from 18.50.0 to 18.50.1
- update jeap-messaging-sequential-inbox from 22.45.0 to 22.45.1
- update jeap-spring-boot-security-starter from 25.47.0 to 25.47.1
- update jeap-reaction-observer from 11.53.0 to 11.53.1
- update jeap-spring-modulith-error-handling-starter from 1.56.0 to 1.56.1
- update jeap-audit from 11.50.0 to 11.50.1

## [42.8.0] - 2026-12-12

### Changed
- Update parent from 14.1.0 to 15.0.0
- update jeap-spring-boot-starters from 25.45.0 to 25.46.0
- security-starter: suppress Bearer authentication error descriptions by default (`suppress-error-description: false` opts out); retain suppressed diagnostics at DEBUG when INFO failure logging is disabled (ALVA-486).
- update jeap-open-api-publisher from 8.44.0 to 8.45.0
- update jeap-spring-boot-security-client-starter from 25.45.0 to 25.46.0
- update jeap-spring-boot-mcp-starter from 1.17.0 to 1.18.0
- update jeap-starter from 25.45.0 to 25.46.0
- update jeap-opensearch-searchitem-api from 3.46.0 to 3.47.0
- update jeap-opensearch-client-starter from 3.46.0 to 3.47.0
- update jeap-crypto from 11.44.0 to 11.45.0
- update jeap-spring-boot-vault-starter from 25.45.0 to 25.46.0
- update jeap-messaging from 19.48.0 to 19.49.0
- update jeap-messaging-outbox from 18.48.0 to 18.49.0
- update jeap-messaging-sequential-inbox from 22.43.0 to 22.44.0
- update jeap-spring-boot-security-starter from 25.45.0 to 25.46.0
- update jeap-reaction-observer from 11.51.0 to 11.52.0
- update jeap-spring-modulith-error-handling-starter from 1.54.0 to 1.55.0
- update jeap-audit from 11.48.0 to 11.49.0
- update jeap-opensearch-index-type from 1.78.0 to 1.79.0
- update jeap-db-schema-publisher from 3.81.0 to 3.82.0
- update jeap-spring-boot-config-aws-starter from 19.82.0 to 19.83.0
- update jeap-spring-boot-jwe-starter from 1.75.0 to 1.76.0
- update jeap-spring-boot-starters from 25.46.0 to 25.47.0
- update jeap-spring-boot-db-rhos-starter from 19.81.0 to 19.82.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.60.0 to 3.61.0
- update jeap-open-api-publisher from 8.45.0 to 8.46.0
- update jeap-spring-boot-security-client-starter from 25.46.0 to 25.47.0
- update jeap-spring-boot-mcp-starter from 1.18.0 to 1.19.0
- update jeap-starter from 25.46.0 to 25.47.0
- update jeap-opensearch-searchitem-api from 3.47.0 to 3.48.0
- update jeap-opensearch-client-starter from 3.47.0 to 3.48.0
- update jeap-crypto from 11.45.0 to 11.46.0
- update jeap-spring-boot-vault-starter from 25.46.0 to 25.47.0
- update jeap-spring-boot-tls-starter from 19.80.0 to 19.81.0
- update jeap-truststore-maven-plugin from 3.80.0 to 3.81.0
- update jeap-spring-boot-roles-anywhere-starter from 3.82.0 to 3.83.0
- update jeap-messaging from 19.49.0 to 19.50.0
- update jeap-server-sent-events from 13.47.0 to 13.49.0
- update jeap-messaging-outbox from 18.49.0 to 18.50.0
- update jeap-messaging-sequential-inbox from 22.44.0 to 22.45.0
- update jeap-spring-boot-security-starter from 25.46.0 to 25.47.0
- update jeap-reaction-observer from 11.52.0 to 11.53.0
- update jeap-spring-modulith-error-handling-starter from 1.55.0 to 1.56.0
- update jeap-audit from 11.49.0 to 11.50.0

## [42.7.0] - 2026-12-11

### Changed
- Update parent from 14.0.0 to 14.1.0
- update jeap-truststore-maven-plugin from 3.79.0 to 3.80.0
- update jeap-spring-boot-tls-starter from 19.79.0 to 19.80.0
- update jeap-spring-boot-config-aws-starter from 19.81.0 to 19.82.0
- update jeap-opensearch-index-type from 1.77.0 to 1.78.0
- update jeap-spring-boot-roles-anywhere-starter from 3.81.0 to 3.82.0
- update jeap-db-schema-publisher from 3.80.0 to 3.81.0
- update jeap-spring-boot-db-rhos-starter from 19.80.0 to 19.81.0
- update jeap-spring-boot-jwe-starter from 1.74.0 to 1.75.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.59.0 to 3.60.0
- update jeap-spring-boot-starters from 25.44.0 to 25.45.0
- update jeap-open-api-publisher from 8.43.0 to 8.44.0
- update jeap-spring-boot-security-client-starter from 25.44.0 to 25.45.0
- update jeap-spring-boot-mcp-starter from 1.16.0 to 1.17.0
- update jeap-starter from 25.44.0 to 25.45.0
- update jeap-opensearch-searchitem-api from 3.45.0 to 3.46.0
- update jeap-crypto from 11.43.0 to 11.44.0
- update jeap-spring-boot-vault-starter from 25.44.0 to 25.45.0
- update jeap-opensearch-client-starter from 3.45.0 to 3.46.0
- update jeap-messaging from 19.47.0 to 19.48.0
- update jeap-server-sent-events from 13.46.1 to 13.47.0
- update jeap-messaging-outbox from 18.47.1 to 18.48.0
- update jeap-messaging-sequential-inbox from 22.42.1 to 22.43.0
- update jeap-spring-boot-security-starter from 25.44.0 to 25.45.0
- update jeap-reaction-observer from 11.50.1 to 11.51.0
- update jeap-spring-modulith-error-handling-starter from 1.53.0 to 1.54.0
- update jeap-audit from 11.47.1 to 11.48.0

## [42.6.1] - 2026-12-10

### Changed
- Update parent from 13.5.0 to 14.0.0
- postgresql-aws-starter: avoid an additional DB roundtrip per NULL parameter without SQL type (JEAP-7981) by
  setting `spring.jdbc.getParameterType.ignore=true` (Spring does not detect the PostgreSQL driver behind the
  AWS JDBC Wrapper)
- Refactor `CertificateHelperTest` so that the lambdas passed to `assertThrows` contain a single invocation
- postgresql-aws-starter: fix Sonar code smell (empty methods) in the NullParameterRoundtripProbe test helper
- update jeap-spring-boot-starters from 25.43.0 to 25.44.0
- update jeap-messaging from 19.46.0 to 19.47.0
- update jeap-messaging-outbox from 18.47.0 to 18.47.1
- update jeap-messaging-sequential-inbox from 22.42.0 to 22.42.1
- update jeap-reaction-observer from 11.50.0 to 11.50.1
- update jeap-crypto from 11.42.0 to 11.43.0
- update jeap-server-sent-events from 13.46.0 to 13.46.1
- update jeap-open-api-publisher from 8.42.0 to 8.43.0
- update jeap-audit from 11.47.0 to 11.47.1
- update jeap-opensearch-index-type from 1.76.0 to 1.77.0
- update jeap-opensearch-searchitem-api and jeap-opensearch-client-starter from 3.44.0 to 3.45.0
- update jeap-spring-boot-jwe-starter from 1.73.0 to 1.74.0
- update jeap-spring-modulith-error-handling-starter from 1.52.0 to 1.53.0
- update jeap-spring-boot-mcp-starter from 1.15.0 to 1.16.0
- update jeap-spring-boot-tls-starter from 19.78.0 to 19.79.0
- update jeap-spring-boot-config-aws-starter from 19.80.0 to 19.81.0
- update jeap-spring-boot-db-rhos-starter from 19.79.0 to 19.80.0
- update jeap-spring-boot-roles-anywhere-starter from 3.80.0 to 3.81.0
- update jeap-db-schema-publisher from 3.79.0 to 3.80.0
- update jeap-truststore-maven-plugin from 3.78.0 to 3.79.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.58.0 to 3.59.0

## [42.6.0] - 2026-12-09

### Changed
- Update parent from 13.4.0 to 13.5.0
- update jeap-truststore-maven-plugin from 3.77.0 to 3.78.0
- update jeap-spring-boot-tls-starter from 19.77.0 to 19.78.0
- update jeap-db-schema-publisher from 3.78.0 to 3.79.0
- update jeap-opensearch-index-type from 1.75.0 to 1.76.0
- update jeap-spring-boot-roles-anywhere-starter from 3.79.0 to 3.80.0
- update jeap-spring-boot-config-aws-starter from 19.79.0 to 19.80.0
- update jeap-spring-boot-db-rhos-starter from 19.78.0 to 19.79.0
- update jeap-spring-boot-starters from 25.42.0 to 25.43.0
- update jeap-spring-boot-jwe-starter from 1.72.0 to 1.73.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.57.0 to 3.58.0
- update jeap-open-api-publisher from 8.41.0 to 8.42.0
- update jeap-spring-boot-security-client-starter from 25.42.0 to 25.43.0
- update jeap-spring-boot-mcp-starter from 1.14.0 to 1.15.0
- update jeap-starter from 25.42.0 to 25.43.0
- update jeap-opensearch-searchitem-api from 3.43.0 to 3.44.0
- update jeap-opensearch-client-starter from 3.43.0 to 3.44.0
- update jeap-crypto from 11.41.0 to 11.42.0
- update jeap-spring-boot-vault-starter from 25.42.0 to 25.43.0
- update jeap-messaging from 19.45.0 to 19.46.0
- update jeap-messaging-outbox from 18.46.0 to 18.47.0
- update jeap-server-sent-events from 13.45.0 to 13.46.0
- update jeap-messaging-sequential-inbox from 22.41.0 to 22.42.0
- update jeap-spring-boot-security-starter from 25.42.0 to 25.43.0
- update jeap-reaction-observer from 11.49.0 to 11.50.0
- update jeap-spring-modulith-error-handling-starter from 1.51.0 to 1.52.0
- update jeap-audit from 11.46.0 to 11.47.0

## [42.5.0] - 2026-12-09
### Changed
- update jeap-messaging from 19.44.0 to 19.45.0
- Message signing: the certificates of a subscriber certificate chain can now be configured in any order, the chain is
  ordered by issuer/subject relationship before validation
- Message signing: an entry of a subscriber certificate chain can contain several certificates, e.g. a PEM bundle of
  the intermediate and the root certificate
- update jeap-server-sent-events from 13.44.0 to 13.45.0
- update jeap-messaging-outbox from 18.45.0 to 18.46.0
- update jeap-messaging-sequential-inbox from 22.40.0 to 22.41.0
- update jeap-reaction-observer from 11.48.0 to 11.49.0
- update jeap-spring-modulith-error-handling-starter from 1.50.0 to 1.51.0
- update jeap-audit from 11.45.0 to 11.46.0

## [42.4.0] - 2026-12-08

### Changed
- Update parent from 13.3.0 to 13.4.0
- update jeap-opensearch-index-type from 1.74.0 to 1.75.0
- update jeap-db-schema-publisher from 3.77.0 to 3.78.0
- update jeap-spring-boot-db-rhos-starter from 19.77.0 to 19.78.0
- update jeap-spring-boot-jwe-starter from 1.71.0 to 1.72.0
- update jeap-spring-boot-starters from 25.41.0 to 25.42.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.56.0 to 3.57.0
- update jeap-spring-boot-mcp-starter from 1.13.0 to 1.14.0
- update jeap-starter from 25.41.0 to 25.42.0
- update jeap-opensearch-searchitem-api from 3.42.0 to 3.43.0
- update jeap-open-api-publisher from 8.40.0 to 8.41.0
- update jeap-spring-boot-security-client-starter from 25.41.0 to 25.42.0
- update jeap-opensearch-client-starter from 3.42.0 to 3.43.0
- update jeap-crypto from 11.40.0 to 11.41.0
- update jeap-spring-boot-vault-starter from 25.41.0 to 25.42.0
- update jeap-truststore-maven-plugin from 3.76.0 to 3.77.0
- update jeap-spring-boot-roles-anywhere-starter from 3.78.0 to 3.79.0
- update jeap-spring-boot-tls-starter from 19.76.0 to 19.77.0
- update jeap-spring-boot-config-aws-starter from 19.78.0 to 19.79.0
- update jeap-messaging from 19.43.1 to 19.44.0
- update jeap-server-sent-events from 13.43.1 to 13.44.0
- update jeap-messaging-outbox from 18.44.1 to 18.45.0
- update jeap-messaging-sequential-inbox from 22.39.1 to 22.40.0
- update jeap-spring-boot-security-starter from 25.41.0 to 25.42.0
- update jeap-reaction-observer from 11.47.1 to 11.48.0
- update jeap-spring-modulith-error-handling-starter from 1.49.1 to 1.50.0
- update jeap-audit from 11.44.1 to 11.45.0

## [42.3.1] - 2026-12-07
### Changed
- update jeap-messaging from 19.43.0 to 19.43.1
- jeap-messaging-avro-maven-plugin: when deploying message type artifacts, also treat Nexus rejecting the upload with a
  bare "HTTP Status: 409" as an already deployed artifact instead of failing the build
- update jeap-messaging-outbox from 18.44.0 to 18.44.1
- update jeap-server-sent-events from 13.43.0 to 13.43.1
- update jeap-messaging-sequential-inbox from 22.39.0 to 22.39.1
- update jeap-reaction-observer from 11.47.0 to 11.47.1
- update jeap-spring-modulith-error-handling-starter from 1.49.0 to 1.49.1
- update jeap-audit from 11.44.0 to 11.44.1

## [42.3.0] - 2026-12-07

### Changed
- Update parent from 13.1.0 to 13.3.0
- update jeap-truststore-maven-plugin from 3.74.0 to 3.76.0
- Update parent from 13.2.0 to 13.3.0
- update jeap-spring-boot-tls-starter from 19.74.0 to 19.76.0
- update jeap-opensearch-index-type from 1.72.0 to 1.74.0
- update jeap-spring-boot-config-aws-starter from 19.76.0 to 19.78.0
- update jeap-spring-boot-db-rhos-starter from 19.75.0 to 19.77.0
- update jeap-db-schema-publisher from 3.75.0 to 3.77.0
- update jeap-spring-boot-jwe-starter from 1.69.0 to 1.71.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.54.0 to 3.56.0
- update jeap-opensearch-index-type from 1.73.0 to 1.74.0
- update jeap-spring-boot-roles-anywhere-starter from 3.76.0 to 3.78.0
- update jeap-spring-boot-starters from 25.39.0 to 25.41.0
- update jeap-open-api-publisher from 8.38.0 to 8.40.0
- update jeap-spring-boot-security-client-starter from 25.40.0 to 25.41.0
- update jeap-spring-boot-mcp-starter from 1.11.0 to 1.13.0
- update jeap-starter from 25.40.0 to 25.41.0
- update jeap-opensearch-searchitem-api from 3.40.0 to 3.42.0
- update jeap-crypto from 11.38.0 to 11.40.0
- update jeap-spring-boot-vault-starter from 25.40.0 to 25.41.0
- update jeap-opensearch-client-starter from 3.40.0 to 3.42.0
- update jeap-messaging from 19.41.0 to 19.43.0
- update jeap-spring-boot-roles-anywhere-starter from 3.77.0 to 3.78.0
- 
- update jeap-crypto from 11.39.0 to 11.40.0
- update jeap-server-sent-events from 13.41.0 to 13.43.0
- update jeap-messaging from 19.42.0 to 19.43.0
- update jeap-messaging-outbox from 18.42.0 to 18.44.0
- update jeap-reaction-observer from 11.45.0 to 11.47.0
- update jeap-spring-boot-starters from 25.40.0 to 25.41.0
- update jeap-messaging-sequential-inbox from 22.37.0 to 22.39.0
- update jeap-spring-boot-security-starter from 25.40.0 to 25.41.0
- update jeap-spring-modulith-error-handling-starter from 1.47.0 to 1.49.0
- update jeap-messaging-outbox from 18.43.0 to 18.44.0
- update jeap-audit from 11.42.0 to 11.44.0

## [42.2.0] - 2026-12-04

### Added
- Manage `jeap-spring-boot-db-rhos-starter` 19.75.0, which evicts HikariCP connections that became read-only after a
  PostgreSQL BCP/RHOS failover or switchover (SQLSTATE `25006`).

### Changed
- `jeap-spring-boot-db-migration-starter` now lives in the `jeap-spring-boot-db-rhos-starter` repository and is
  released together with it. Both artifacts are managed by `jeap-db-rhos-starter.version`, which replaces
  `jeap-db-migration-starter.version`. `jeap-spring-boot-db-migration-starter` is updated from 19.74.0 to 19.75.0.
  **Note:** projects that override the old property must override the new one.

## [42.1.0] - 2026-12-04

### Changed
- Update parent from 13.0.0 to 13.1.0
- update jeap-spring-boot-tls-starter from 19.73.0 to 19.74.0
- update jeap-spring-boot-roles-anywhere-starter from 3.75.0 to 3.76.0
- update jeap-spring-boot-db-migration-starter from 19.73.0 to 19.74.0
- update jeap-opensearch-index-type from 1.71.0 to 1.72.0
- update jeap-spring-boot-config-aws-starter from 19.75.0 to 19.76.0
- update jeap-db-schema-publisher from 3.74.0 to 3.75.0
- update jeap-spring-boot-jwe-starter from 1.68.0 to 1.69.0
- update jeap-spring-boot-starters from 25.38.0 to 25.39.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.53.0 to 3.54.0
- update jeap-open-api-publisher from 8.37.0 to 8.38.0
- update jeap-spring-boot-security-client-starter from 25.38.0 to 25.39.0
- update jeap-crypto from 11.37.0 to 11.38.0
- update jeap-spring-boot-vault-starter from 25.38.0 to 25.39.0
- update jeap-opensearch-searchitem-api from 3.39.0 to 3.40.0
- update jeap-starter from 25.38.0 to 25.39.0
- update jeap-truststore-maven-plugin from 3.73.0 to 3.74.0
- update jeap-opensearch-client-starter from 3.39.0 to 3.40.0
- update jeap-messaging from 19.40.0 to 19.41.0
- update jeap-messaging-outbox from 18.41.0 to 18.42.0
- update jeap-server-sent-events from 13.40.0 to 13.41.0
- update jeap-reaction-observer from 11.44.0 to 11.45.0
- update jeap-messaging-sequential-inbox from 22.36.0 to 22.37.0
- update jeap-spring-boot-security-starter from 25.38.0 to 25.39.0
- update jeap-spring-modulith-error-handling-starter from 1.46.0 to 1.47.0
- update jeap-spring-boot-mcp-starter from 1.10.0 to 1.11.0
- update jeap-audit from 11.41.0 to 11.42.0

## [42.0.0] - 2026-12-03

### Changed
- Update parent from 12.0.1 to 13.0.0
  - io.rest-assured 6.3.0 → 7.0.0 (major)
- REST Assured 7 renamed `json-path` and `xml-path` to `json-path-gpath` and `xml-path-gpath` and no longer
  brings them along with `rest-assured`. The new modules are now managed as well. **Breaking:** projects whose
  tests evaluate JSON or XML paths (e.g. `body("field", ...)`) fail with "no JSON path engine is on the
  classpath" until they add `io.rest-assured:json-path-gpath` (or `xml-path-gpath`) as a test dependency.
  `json-path` and `xml-path` stay managed for now; they relocate to the new names and are removed in REST Assured 8.

## [41.46.0] - 2026-12-02
### Changed
- Update parent from 12.0.0 to 12.0.1
  - Publish releases to Maven Central again
- The `jeap_messaging_total` metric has a new `encrypted` (`0`/`1`) tag, so it shows per message type whether
  messages are sent and received encrypted

## [41.45.1] - 2026-12-01
### Changed
- update jeap-server-sent-events from 13.37.0 to 13.37.1
- No code changes, only a version bump to trigger a new release with the same content as 13.37.0.

## [41.45.0] - 2026-11-30

### Changed
- Add jeap-spring-boot-security-client-starter as managed dependency
- Update jEAP Spring Boot Starters from 25.35.0 to 25.36.0, which fixes Vault startup in RHOS database migration jobs

## [41.44.0] - 2026-11-25

### Changed
- **Spring Boot 4.2.0**: update parent from 11.17.0 to 12.0.0 (Spring Framework 7.1, Spring Security 7.2,
  Spring Cloud 2026.0.0, Spring AI 2.1.0)
- Update all jEAP libraries to their releases built on Spring Boot 4.2.0
- Application starter: the forwarded header default is now `server.request.header.forwarded.strategy=web-server`
  (replacing the deprecated `server.forward-headers-strategy`), applied only if the application sets neither
- Reaction observer: periodic reidentification of reactions (`jeap.reaction.observer.reidentification-period`),
  new metrics for identified and dropped executions, `QUERY` requests are observed as triggers

## [41.43.0] - 2026-11-24
### Changed
- update jeap-reaction-observer from 11.38.0 to 11.39.0: reaction model version 2 also observes incoming HTTP requests as
  triggers and needs Reaction Observer Service 12.26.0 or later, see the jeap-reaction-observer changelog for details

## [41.42.0] - 2026-11-24

### Changed

- Update parent from 11.16.0 to 11.17.0
- Update jEAP dependencies

## [41.41.0] - 2026-11-19

### Added
- Manage `jeap-reaction-observer-header-starter` and include it in every service via the default `spring` profile

### Changed
- update jeap-opensearch-client-starter from 3.34.0 to 3.35.0

## [41.40.0] - 2026-11-19

### Changed
- Update parent from 11.15.0 to 11.16.0
- update jeap-spring-boot-tls-starter from 19.68.0 to 19.69.0
- update jeap-spring-boot-roles-anywhere-starter from 3.70.0 to 3.71.0
- update jeap-truststore-maven-plugin from 3.68.0 to 3.69.0
- update jeap-opensearch-index-type from 1.66.0 to 1.67.0
- update jeap-spring-boot-config-aws-starter from 19.70.0 to 19.71.0
- update jeap-spring-boot-db-migration-starter from 19.68.0 to 19.69.0
- update jeap-spring-boot-starters from 25.32.0 to 25.33.0
- update jeap-db-schema-publisher from 3.69.0 to 3.70.0
- update jeap-spring-boot-jwe-starter from 1.63.0 to 1.64.0
- update jeap-spring-boot-mcp-starter from 1.5.0 to 1.6.0
- update jeap-starter from 25.32.0 to 25.33.0
- update jeap-open-api-publisher from 8.32.0 to 8.33.0
- update jeap-spring-boot-security-client-starter from 25.32.0 to 25.33.0
- update jeap-opensearch-searchitem-api from 3.34.0 to 3.35.0
- update jeap-crypto from 11.32.0 to 11.33.0
- update jeap-spring-boot-vault-starter from 25.32.0 to 25.33.0
- update jeap-opensearch-client-starter from 3.33.0 to 3.34.0
- update jeap-messaging from 19.34.0 to 19.35.0
- update jeap-messaging-outbox from 18.35.0 to 18.36.0
- update jeap-server-sent-events from 13.34.0 to 13.35.0
- update jeap-reaction-observer from 11.35.0 to 11.36.0
- update jeap-messaging-sequential-inbox from 22.30.0 to 22.31.0
- update jeap-spring-boot-security-starter from 25.32.0 to 25.33.0
- update jeap-spring-modulith-error-handling-starter from 1.40.0 to 1.41.0
- update jeap-audit from 11.35.0 to 11.36.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.47.0 to 3.49.0

## [41.39.0] - 2026-11-17

### Changed
- Update parent from 11.14.0 to 11.15.0
- update jeap-spring-boot-db-migration-starter from 19.67.0 to 19.68.0
- update jeap-opensearch-index-type from 1.65.0 to 1.66.0
- update jeap-spring-boot-tls-starter from 19.67.0 to 19.68.0
- update jeap-spring-boot-roles-anywhere-starter from 3.69.0 to 3.70.0
- update jeap-truststore-maven-plugin from 3.67.0 to 3.68.0
- update jeap-db-schema-publisher from 3.68.0 to 3.69.0
- update jeap-spring-boot-config-aws-starter from 19.69.0 to 19.70.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.46.0 to 3.47.0
- update jeap-spring-boot-jwe-starter from 1.62.0 to 1.63.0
- update jeap-spring-boot-starters from 25.31.0 to 25.32.0
- update jeap-open-api-publisher from 8.31.0 to 8.32.0
- update jeap-spring-boot-security-client-starter from 25.31.0 to 25.32.0
- update jeap-spring-boot-mcp-starter from 1.4.0 to 1.5.0
- update jeap-starter from 25.31.0 to 25.32.0
- update jeap-opensearch-searchitem-api from 3.33.0 to 3.34.0
- update jeap-crypto from 11.31.0 to 11.32.0
- update jeap-spring-boot-vault-starter from 25.31.0 to 25.32.0
- update jeap-opensearch-client-starter from 3.32.0 to 3.33.0
- update jeap-messaging from 19.33.1 to 19.34.0
- update jeap-messaging-outbox from 18.34.1 to 18.35.0
- update jeap-reaction-observer from 11.34.1 to 11.35.0
- update jeap-server-sent-events from 13.33.1 to 13.34.0
- update jeap-messaging-sequential-inbox from 22.29.1 to 22.30.0
- update jeap-spring-boot-security-starter from 25.31.0 to 25.32.0
- update jeap-spring-modulith-error-handling-starter from 1.39.1 to 1.40.0
- update jeap-audit from 11.34.1 to 11.35.0

## [41.38.0] - 2026-11-17

### Changed
- Update parent from 11.13.0 to 11.14.0
- update jeap-spring-boot-roles-anywhere-starter from 3.68.0 to 3.69.0
- update jeap-spring-boot-db-migration-starter from 19.66.0 to 19.67.0
- update jeap-truststore-maven-plugin from 3.66.0 to 3.67.0
- update jeap-opensearch-index-type from 1.64.0 to 1.65.0
- update jeap-spring-boot-tls-starter from 19.66.0 to 19.67.0
- update jeap-spring-boot-config-aws-starter from 19.68.0 to 19.69.0
- update jeap-db-schema-publisher from 3.67.0 to 3.68.0
- update jeap-spring-boot-jwe-starter from 1.61.0 to 1.62.0
- update jeap-spring-boot-starters from 25.30.0 to 25.31.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.45.0 to 3.46.0
- update jeap-open-api-publisher from 8.30.0 to 8.31.0
- update jeap-spring-boot-security-client-starter from 25.30.0 to 25.31.0
- update jeap-opensearch-searchitem-api from 3.32.0 to 3.33.0
- update jeap-starter from 25.30.0 to 25.31.0
- update jeap-spring-boot-mcp-starter from 1.3.0 to 1.4.0
- update jeap-opensearch-client-starter from 3.31.0 to 3.32.0
- update jeap-crypto from 11.30.0 to 11.31.0
- update jeap-spring-boot-vault-starter from 25.30.0 to 25.31.0
- update jeap-messaging from 19.32.0 to 19.33.0
- update jeap-messaging-outbox from 18.33.0 to 18.34.0
- update jeap-messaging-sequential-inbox from 22.28.0 to 22.29.0
- update jeap-spring-boot-security-starter from 25.30.0 to 25.31.0
- update jeap-server-sent-events from 13.32.0 to 13.33.0
- update jeap-reaction-observer from 11.33.0 to 11.34.0
- update jeap-spring-modulith-error-handling-starter from 1.38.0 to 1.39.0
- update jeap-audit from 11.33.0 to 11.34.0
- update jeap-messaging from 19.33.0 to 19.33.1
- update jeap-messaging-outbox from 18.34.0 to 18.34.1
- update jeap-server-sent-events from 13.33.0 to 13.33.1
- update jeap-reaction-observer from 11.34.0 to 11.34.1
- update jeap-messaging-sequential-inbox from 22.29.0 to 22.29.1
- update jeap-spring-modulith-error-handling-starter from 1.39.0 to 1.39.1
- update jeap-audit from 11.34.0 to 11.34.1

## [41.37.0] - 2026-11-12

### Changed
- update jeap-opensearch-searchitem-api from 3.31.0 to 3.32.0

## [41.36.0] - 2026-11-10

### Changed
- Update parent from 11.12.0 to 11.13.0
- update jeap-truststore-maven-plugin from 3.65.0 to 3.66.0
- update jeap-spring-boot-db-migration-starter from 19.65.0 to 19.66.0
- update jeap-spring-boot-tls-starter from 19.65.0 to 19.66.0
- update jeap-spring-boot-config-aws-starter from 19.67.0 to 19.68.0
- update jeap-spring-boot-roles-anywhere-starter from 3.67.0 to 3.68.0
- update jeap-db-schema-publisher from 3.66.0 to 3.67.0
- update jeap-opensearch-index-type from 1.63.0 to 1.64.0
- update jeap-spring-boot-jwe-starter from 1.60.0 to 1.61.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.44.0 to 3.45.0
- update jeap-spring-boot-starters from 25.29.0 to 25.30.0
- update jeap-open-api-publisher from 8.29.0 to 8.30.0
- update jeap-spring-boot-security-client-starter from 25.29.0 to 25.30.0
- update jeap-spring-boot-mcp-starter from 1.2.0 to 1.3.0
- update jeap-starter from 25.29.0 to 25.30.0
- update jeap-opensearch-searchitem-api from 3.30.0 to 3.31.0
- update jeap-opensearch-client-starter from 3.30.0 to 3.31.0
- update jeap-crypto from 11.29.0 to 11.30.0
- update jeap-spring-boot-vault-starter from 25.29.0 to 25.30.0
- update jeap-messaging from 19.31.0 to 19.32.0
- update jeap-messaging-outbox from 18.32.0 to 18.33.0
- update jeap-server-sent-events from 13.31.0 to 13.32.0
- update jeap-reaction-observer from 11.32.0 to 11.33.0
- update jeap-messaging-sequential-inbox from 22.27.0 to 22.28.0
- update jeap-spring-boot-security-starter from 25.29.0 to 25.30.0
- update jeap-spring-modulith-error-handling-starter from 1.37.0 to 1.38.0
- update jeap-audit from 11.32.0 to 11.33.0

## [41.35.0] - 2026-11-09

### Changed
- Update parent from 11.11.0 to 11.12.0
- update jeap-truststore-maven-plugin from 3.64.0 to 3.65.0
- update jeap-spring-boot-roles-anywhere-starter from 3.66.0 to 3.67.0
- update jeap-spring-boot-db-migration-starter from 19.64.0 to 19.65.0
- update jeap-opensearch-index-type from 1.62.0 to 1.63.0
- update jeap-spring-boot-tls-starter from 19.64.0 to 19.65.0
- update jeap-spring-boot-config-aws-starter from 19.66.0 to 19.67.0
- update jeap-db-schema-publisher from 3.65.0 to 3.66.0
- update jeap-spring-boot-jwe-starter from 1.59.0 to 1.60.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.43.0 to 3.44.0
- update jeap-spring-boot-starters from 25.28.0 to 25.29.0
- update jeap-open-api-publisher from 8.28.0 to 8.29.0
- update jeap-spring-boot-security-client-starter from 25.28.0 to 25.29.0
- update jeap-opensearch-searchitem-api from 3.29.0 to 3.30.0
- update jeap-starter from 25.28.0 to 25.29.0
- update jeap-spring-boot-mcp-starter from 1.1.0 to 1.2.0
- update jeap-opensearch-client-starter from 3.29.0 to 3.30.0
- update jeap-crypto from 11.28.0 to 11.29.0
- update jeap-spring-boot-vault-starter from 25.28.0 to 25.29.0
- update jeap-messaging from 19.30.0 to 19.31.0
- update jeap-messaging-outbox from 18.31.0 to 18.32.0
- update jeap-messaging-sequential-inbox from 22.26.0 to 22.27.0
- update jeap-spring-boot-security-starter from 25.28.0 to 25.29.0
- update jeap-server-sent-events from 13.30.0 to 13.31.0
- update jeap-reaction-observer from 11.31.0 to 11.32.0
- update jeap-audit from 11.31.0 to 11.32.0
- update jeap-spring-modulith-error-handling-starter from 1.36.0 to 1.37.0

## [41.34.0] - 2026-11-05
### Changed
- update jeap-reaction-observer from 11.30.0 to 11.31.0
- New standalone `jeap-reaction-observer-header-starter` module setting the `JEAP-REACTION-OBSERVATION`
  response header on requests carrying `JEAP-REACTION-MODEL-VERSION`, see [docs/response-header.md](docs/response-header.md)
  (long operation names are shortened with a SHA-256 suffix)

## [41.33.0] - 2026-11-04
### Changed
- update jeap-messaging from 19.29.0 to 19.30.0
- Message type registry verifier compares existing schema files by the schema they define: comments,
  documentation and formatting may change, schema changes are still rejected
- Unused-import check of the message type registry verifier no longer depends on comments or formatting
- Message type registry verifier reports changed common files and changed message type schemas in one run
- Lexical errors in Avro IDL files (e.g. an unterminated comment or an invalid unicode escape such as a Windows path
  in a comment) are reported as parse errors instead of aborting the build
- update jeap-reaction-observer from 11.29.0 to 11.30.0
- update jeap-server-sent-events from 13.29.0 to 13.30.0
- update jeap-messaging-sequential-inbox from 22.25.0 to 22.26.0
- update jeap-messaging-outbox from 18.30.0 to 18.31.0
- update jeap-spring-modulith-error-handling-starter from 1.35.0 to 1.36.0
- update jeap-audit from 11.30.0 to 11.31.0

## [41.32.0] - 2026-11-03

### Changed
- Update parent from 11.10.0 to 11.11.0
- update jeap-truststore-maven-plugin from 3.63.0 to 3.64.0
- update jeap-spring-boot-tls-starter from 19.63.0 to 19.64.0
- update jeap-spring-boot-db-migration-starter from 19.63.0 to 19.64.0
- update jeap-spring-boot-roles-anywhere-starter from 3.65.0 to 3.66.0
- update jeap-spring-boot-config-aws-starter from 19.65.0 to 19.66.0
- update jeap-opensearch-index-type from 1.61.0 to 1.62.0
- update jeap-spring-boot-starters from 25.27.0 to 25.28.0
- update jeap-db-schema-publisher from 3.64.0 to 3.65.0
- update jeap-spring-boot-jwe-starter from 1.58.0 to 1.59.0
- update jeap-open-api-publisher from 8.27.0 to 8.28.0
- update jeap-spring-boot-security-client-starter from 25.27.0 to 25.28.0
- update jeap-opensearch-searchitem-api from 3.28.0 to 3.29.0
- update jeap-starter from 25.27.0 to 25.28.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.42.0 to 3.43.0
- update jeap-crypto from 11.27.0 to 11.28.0
- update jeap-spring-boot-vault-starter from 25.27.0 to 25.28.0
- update jeap-opensearch-client-starter from 3.28.0 to 3.29.0
- update jeap-messaging from 19.28.0 to 19.29.0
- update jeap-messaging-outbox from 18.29.0 to 18.30.0
- update jeap-server-sent-events from 13.28.0 to 13.29.0
- update jeap-reaction-observer from 11.28.0 to 11.29.0
- update jeap-messaging-sequential-inbox from 22.24.0 to 22.25.0
- update jeap-spring-boot-security-starter from 25.27.0 to 25.28.0
- update jeap-spring-modulith-error-handling-starter from 1.34.0 to 1.35.0
- update jeap-audit from 11.29.0 to 11.30.0
- update jeap-spring-boot-mcp-starter from 1.0.0 to 1.1.0

## [41.31.0] - 2026-11-03

### Changed
- Update parent from 11.9.2 to 11.10.0
- Add version management for jeap-spring-boot-mcp-starter starting with version 1.0.0
- update jeap-spring-boot-db-migration-starter from 19.62.0 to 19.63.0
- update jeap-truststore-maven-plugin from 3.62.0 to 3.63.0
- update jeap-spring-boot-roles-anywhere-starter from 3.64.0 to 3.65.0
- update jeap-spring-boot-tls-starter from 19.62.0 to 19.63.0
- update jeap-opensearch-index-type from 1.60.0 to 1.61.0
- update jeap-db-schema-publisher from 3.63.0 to 3.64.0
- update jeap-spring-boot-starters from 25.26.0 to 25.27.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.41.0 to 3.42.0
- update jeap-spring-boot-config-aws-starter from 19.64.0 to 19.65.0
- update jeap-spring-boot-jwe-starter from 1.57.0 to 1.58.0
- update jeap-open-api-publisher from 8.26.0 to 8.27.0
- update jeap-spring-boot-security-client-starter from 25.26.0 to 25.27.0
- update jeap-opensearch-client-starter from 3.27.0 to 3.28.0
- update jeap-starter from 25.26.0 to 25.27.0
- update jeap-opensearch-searchitem-api from 3.27.0 to 3.28.0
- update jeap-crypto from 11.26.0 to 11.27.0
- update jeap-spring-boot-vault-starter from 25.26.0 to 25.27.0
- update jeap-spring-boot-mcp-starter from 1.0.0-feature-JEAP-7478-SNAPSHOT to 1.0.0
- Initial starter setup
- update jeap-messaging from 19.27.0 to 19.28.0
- update jeap-server-sent-events from 13.27.0 to 13.28.0
- update jeap-reaction-observer from 11.27.0 to 11.28.0
- update jeap-messaging-outbox from 18.28.0 to 18.29.0
- update jeap-messaging-sequential-inbox from 22.23.0 to 22.24.0
- update jeap-spring-boot-security-starter from 25.26.0 to 25.27.0
- update jeap-spring-modulith-error-handling-starter from 1.33.0 to 1.34.0
- update jeap-audit from 11.28.0 to 11.29.0

## [41.30.0] - 2026-10-31

### Changed
- Update parent from 11.9.1 to 11.9.2
- update jeap-spring-boot-roles-anywhere-starter from 3.63.0 to 3.64.0
- update jeap-spring-boot-db-migration-starter from 19.61.0 to 19.62.0
- update jeap-truststore-maven-plugin from 3.61.0 to 3.62.0
- update jeap-opensearch-index-type from 1.59.0 to 1.60.0
- update jeap-spring-boot-tls-starter from 19.61.0 to 19.62.0
- update jeap-spring-boot-config-aws-starter from 19.63.0 to 19.64.0
- update jeap-db-schema-publisher from 3.62.0 to 3.63.0
- update jeap-spring-boot-jwe-starter from 1.56.1 to 1.57.0
- update jeap-spring-boot-starters from 25.25.0 to 25.26.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.40.0 to 3.41.0
- update jeap-open-api-publisher from 8.25.0 to 8.26.0
- update jeap-spring-boot-security-client-starter from 25.25.0 to 25.26.0
- update jeap-opensearch-searchitem-api from 3.26.0 to 3.27.0
- update jeap-starter from 25.25.0 to 25.26.0
- update jeap-opensearch-client-starter from 3.26.0 to 3.27.0
- update jeap-crypto from 11.25.0 to 11.26.0
- update jeap-spring-boot-vault-starter from 25.25.0 to 25.26.0
- update jeap-messaging from 19.26.0 to 19.27.0
- update jeap-messaging-outbox from 18.27.0 to 18.28.0
- update jeap-reaction-observer from 11.26.0 to 11.27.0
- update jeap-messaging-sequential-inbox from 22.22.0 to 22.23.0
- update jeap-spring-boot-security-starter from 25.25.0 to 25.26.0
- update jeap-spring-modulith-error-handling-starter from 1.32.0 to 1.33.0
- update jeap-audit from 11.27.0 to 11.28.0
- update jeap-server-sent-events from 13.26.0 to 13.27.0

## [41.29.1] - 2026-10-29
### Changed
- update jeap-spring-boot-jwe-starter from 1.56.0 to 1.56.1
- Maven wrapper: download Maven from the `maven-central` repository instead of `maven-public`. The mirror to GitHub only
  rewrites `maven-central` URLs to the public Maven Central, so the GitHub Actions security scan could not download
  Maven (Snyk scan error, exit code 2).

## [41.29.0] - 2026-10-28

### Changed
- Update parent from 11.9.0 to 11.9.1
- update jeap-truststore-maven-plugin from 3.60.0 to 3.61.0
- update jeap-spring-boot-db-migration-starter from 19.60.0 to 19.61.0
- update jeap-spring-boot-config-aws-starter from 19.62.0 to 19.63.0
- update jeap-spring-boot-tls-starter from 19.60.0 to 19.61.0
- update jeap-spring-boot-roles-anywhere-starter from 3.62.0 to 3.63.0
- update jeap-db-schema-publisher from 3.61.0 to 3.62.0
- update jeap-spring-boot-jwe-starter from 1.55.0 to 1.56.0
- update jeap-spring-boot-starters from 25.24.0 to 25.25.0
- update jeap-opensearch-index-type from 1.58.0 to 1.59.0
- update jeap-open-api-publisher from 8.24.0 to 8.25.0
- update jeap-spring-boot-security-client-starter from 25.24.0 to 25.25.0
- update jeap-opensearch-searchitem-api from 3.25.0 to 3.26.0
- update jeap-starter from 25.24.0 to 25.25.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.39.0 to 3.40.0
- update jeap-crypto from 11.24.0 to 11.25.0
- update jeap-spring-boot-vault-starter from 25.24.0 to 25.25.0
- update jeap-messaging from 19.25.0 to 19.26.0
- update jeap-opensearch-client-starter from 3.25.0 to 3.26.0
- update jeap-reaction-observer from 11.25.0 to 11.26.0
- update jeap-messaging-outbox from 18.26.0 to 18.27.0
- update jeap-spring-modulith-error-handling-starter from 1.31.0 to 1.32.0
- update jeap-audit from 11.26.0 to 11.27.0
- update jeap-server-sent-events from 13.25.0 to 13.26.0
- update jeap-messaging-sequential-inbox from 22.21.0 to 22.22.0
- update jeap-spring-boot-security-starter from 25.24.0 to 25.25.0

## [41.28.0] - 2026-10-27

### Changed
- Update parent from 11.8.1 to 11.9.0
- update jeap-spring-boot-tls-starter from 19.59.0 to 19.60.0
- update jeap-spring-boot-db-migration-starter from 19.59.0 to 19.60.0
- update jeap-opensearch-index-type from 1.57.0 to 1.58.0
- update jeap-spring-boot-roles-anywhere-starter from 3.61.0 to 3.62.0
- update jeap-db-schema-publisher from 3.60.0 to 3.61.0
- update jeap-spring-boot-config-aws-starter from 19.61.0 to 19.62.0
- update jeap-spring-boot-jwe-starter from 1.54.0 to 1.55.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.38.0 to 3.39.0
- update jeap-spring-boot-starters from 25.23.0 to 25.24.0
- update jeap-open-api-publisher from 8.23.0 to 8.24.0
- update jeap-spring-boot-security-client-starter from 25.23.0 to 25.24.0
- update jeap-opensearch-searchitem-api from 3.24.0 to 3.25.0
- update jeap-starter from 25.23.0 to 25.24.0
- update jeap-opensearch-client-starter from 3.24.0 to 3.25.0
- update jeap-crypto from 11.23.0 to 11.24.0
- update jeap-spring-boot-vault-starter from 25.23.0 to 25.24.0
- update jeap-messaging from 19.24.0 to 19.25.0
- update jeap-messaging-outbox from 18.25.0 to 18.26.0
- update jeap-reaction-observer from 11.24.0 to 11.25.0
- update jeap-server-sent-events from 13.24.0 to 13.25.0
- update jeap-messaging-sequential-inbox from 22.20.0 to 22.21.0
- update jeap-spring-boot-security-starter from 25.23.0 to 25.24.0
- update jeap-spring-modulith-error-handling-starter from 1.30.0 to 1.31.0
- update jeap-audit from 11.25.0 to 11.26.0
- update jeap-truststore-maven-plugin from 3.59.0 to 3.60.0

## [41.27.0] - 2026-10-27

### Changed
- Update parent from 11.8.0 to 11.8.1
- update jeap-spring-boot-roles-anywhere-starter from 3.60.0 to 3.61.0
- update jeap-spring-boot-db-migration-starter from 19.58.0 to 19.59.0
- update jeap-spring-boot-config-aws-starter from 19.60.0 to 19.61.0
- update jeap-opensearch-index-type from 1.56.0 to 1.57.0
- update jeap-truststore-maven-plugin from 3.58.0 to 3.59.0
- update jeap-spring-boot-tls-starter from 19.58.0 to 19.59.0
- update jeap-db-schema-publisher from 3.59.0 to 3.60.0
- update jeap-spring-boot-starters from 25.22.0 to 25.23.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.37.0 to 3.38.0
- update jeap-spring-boot-jwe-starter from 1.53.0 to 1.54.0
- update jeap-opensearch-searchitem-api from 3.23.0 to 3.24.0
- update jeap-starter from 25.22.0 to 25.23.0
- update jeap-open-api-publisher from 8.22.0 to 8.23.0
- update jeap-spring-boot-security-client-starter from 25.22.0 to 25.23.0
- update jeap-crypto from 11.22.0 to 11.23.0
- update jeap-spring-boot-vault-starter from 25.22.0 to 25.23.0
- update jeap-opensearch-client-starter from 3.23.0 to 3.24.0
- update jeap-messaging from 19.23.0 to 19.24.0
- update jeap-messaging-outbox from 18.24.0 to 18.25.0
- update jeap-reaction-observer from 11.23.0 to 11.24.0
- update jeap-server-sent-events from 13.23.0 to 13.24.0
- update jeap-messaging-sequential-inbox from 22.19.0 to 22.20.0
- update jeap-spring-boot-security-starter from 25.22.0 to 25.23.0
- update jeap-spring-modulith-error-handling-starter from 1.29.0 to 1.30.0
- update jeap-audit from 11.24.0 to 11.25.0

## [41.26.0] - 2026-10-27
### Changed
- update jeap-messaging from 19.22.0 to 19.23.0
- Classify a database failover with the AWS Advanced JDBC Wrapper (`SQLException` with SQLState `08S02`) as
  `TEMPORARY`, also when it is wrapped, e.g. in a `DataAccessResourceFailureException`.
- update jeap-server-sent-events from 13.22.0 to 13.23.0
- update jeap-reaction-observer from 11.22.0 to 11.23.0
- update jeap-messaging-outbox from 18.23.0 to 18.24.0
- update jeap-messaging-sequential-inbox from 22.18.0 to 22.19.0
- update jeap-spring-modulith-error-handling-starter from 1.28.0 to 1.29.0
- update jeap-audit from 11.23.0 to 11.24.0

## [41.25.0] - 2026-10-26

### Changed
- Update parent from 11.7.0 to 11.8.0
- update jeap-spring-boot-roles-anywhere-starter from 3.59.0 to 3.60.0
- update jeap-spring-boot-db-migration-starter from 19.57.0 to 19.58.0
- update jeap-truststore-maven-plugin from 3.57.0 to 3.58.0
- update jeap-spring-boot-tls-starter from 19.57.0 to 19.58.0
- update jeap-opensearch-index-type from 1.55.0 to 1.56.0
- update jeap-spring-boot-config-aws-starter from 19.59.0 to 19.60.0
- update jeap-db-schema-publisher from 3.58.0 to 3.59.0
- update jeap-spring-boot-starters from 25.21.0 to 25.22.0
- update jeap-spring-boot-jwe-starter from 1.52.0 to 1.53.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.36.0 to 3.37.0
- update jeap-open-api-publisher from 8.21.0 to 8.22.0
- update jeap-spring-boot-security-client-starter from 25.21.0 to 25.22.0
- update jeap-opensearch-searchitem-api from 3.22.0 to 3.23.0
- update jeap-starter from 25.21.0 to 25.22.0
- update jeap-opensearch-client-starter from 3.22.0 to 3.23.0
- update jeap-crypto from 11.21.0 to 11.22.0
- update jeap-spring-boot-vault-starter from 25.21.0 to 25.22.0
- update jeap-messaging from 19.21.0 to 19.22.0
- update jeap-server-sent-events from 13.21.0 to 13.22.0
- update jeap-reaction-observer from 11.21.0 to 11.22.0
- update jeap-messaging-sequential-inbox from 22.17.0 to 22.18.0
- update jeap-spring-boot-security-starter from 25.21.0 to 25.22.0
- update jeap-messaging-outbox from 18.22.0 to 18.23.0
- update jeap-spring-modulith-error-handling-starter from 1.27.0 to 1.28.0
- update jeap-audit from 11.22.0 to 11.23.0

## [41.24.0] - 2026-10-24

### Changed
- Update parent from 11.6.0 to 11.7.0
- update jeap-truststore-maven-plugin from 3.56.0 to 3.57.0
- update jeap-spring-boot-tls-starter from 19.56.0 to 19.57.0
- update jeap-spring-boot-config-aws-starter from 19.58.0 to 19.59.0
- update jeap-spring-boot-jwe-starter from 1.51.0 to 1.52.0
- update jeap-spring-boot-starters from 25.20.0 to 25.21.0
- update jeap-open-api-publisher from 8.20.0 to 8.21.0
- update jeap-spring-boot-security-client-starter from 25.20.0 to 25.21.0
- update jeap-crypto from 11.20.0 to 11.21.0
- update jeap-spring-boot-vault-starter from 25.20.0 to 25.21.0
- update jeap-spring-boot-roles-anywhere-starter from 3.58.0 to 3.59.0
- update jeap-opensearch-index-type from 1.54.0 to 1.55.0
- update jeap-opensearch-searchitem-api from 3.21.0 to 3.22.0
- update jeap-starter from 25.20.0 to 25.21.0
- update jeap-opensearch-client-starter from 3.21.0 to 3.22.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.35.0 to 3.36.0
- update jeap-db-schema-publisher from 3.57.0 to 3.58.0
- update jeap-messaging from 19.20.0 to 19.21.0
- update jeap-spring-boot-db-migration-starter from 19.56.0 to 19.57.0
- update jeap-server-sent-events from 13.20.0 to 13.21.0
- update jeap-messaging-outbox from 18.21.0 to 18.22.0
- update jeap-reaction-observer from 11.20.0 to 11.21.0
- update jeap-messaging-sequential-inbox from 22.16.0 to 22.17.0
- update jeap-spring-boot-security-starter from 25.20.0 to 25.21.0
- update jeap-spring-modulith-error-handling-starter from 1.26.0 to 1.27.0
- update jeap-audit from 11.21.0 to 11.22.0

## [41.23.0] - 2026-10-20

### Changed
- Update parent from 11.5.0 to 11.6.0
- update jeap-opensearch-index-type from 1.53.0 to 1.54.0
- update jeap-db-schema-publisher from 3.56.0 to 3.57.0
- update jeap-spring-boot-roles-anywhere-starter from 3.57.0 to 3.58.0
- update jeap-spring-boot-jwe-starter from 1.50.0 to 1.51.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.34.0 to 3.35.0
- update jeap-spring-boot-config-aws-starter from 19.57.0 to 19.58.0
- update jeap-spring-boot-starters from 25.19.0 to 25.20.0
- update jeap-open-api-publisher from 8.19.0 to 8.20.0
- update jeap-spring-boot-security-client-starter from 25.19.0 to 25.20.0
- update jeap-opensearch-client-starter from 3.20.0 to 3.21.0
- update jeap-starter from 25.19.0 to 25.20.0
- update jeap-opensearch-searchitem-api from 3.20.0 to 3.21.0
- update jeap-crypto from 11.19.0 to 11.20.0
- update jeap-spring-boot-vault-starter from 25.19.0 to 25.20.0
- update jeap-messaging from 19.19.0 to 19.20.0
- update jeap-server-sent-events from 13.19.0 to 13.20.0
- update jeap-messaging-sequential-inbox from 22.15.0 to 22.16.0
- update jeap-spring-boot-security-starter from 25.19.0 to 25.20.0
- update jeap-reaction-observer from 11.19.0 to 11.20.0
- update jeap-messaging-outbox from 18.20.0 to 18.21.0
- update jeap-spring-modulith-error-handling-starter from 1.25.0 to 1.26.0
- update jeap-audit from 11.20.0 to 11.21.0
- update jeap-truststore-maven-plugin from 3.55.0 to 3.56.0
- update jeap-spring-boot-tls-starter from 19.55.0 to 19.56.0
- update jeap-spring-boot-db-migration-starter from 19.55.0 to 19.56.0

## [41.22.0] - 2026-10-17

### Changed
- Update parent from 11.4.1 to 11.5.0
- update jeap-truststore-maven-plugin from 3.54.0 to 3.55.0
- update jeap-spring-boot-tls-starter from 19.54.0 to 19.55.0
- update jeap-spring-boot-config-aws-starter from 19.56.0 to 19.57.0
- update jeap-opensearch-index-type from 1.52.0 to 1.53.0
- update jeap-spring-boot-roles-anywhere-starter from 3.56.0 to 3.57.0
- update jeap-db-schema-publisher from 3.55.0 to 3.56.0
- update jeap-spring-boot-db-migration-starter from 19.54.0 to 19.55.0
- update jeap-spring-boot-jwe-starter from 1.49.0 to 1.50.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.33.0 to 3.34.0
- update jeap-spring-boot-starters from 25.18.0 to 25.19.0
- update jeap-open-api-publisher from 8.18.0 to 8.19.0
- update jeap-spring-boot-security-client-starter from 25.18.0 to 25.19.0
- update jeap-opensearch-searchitem-api from 3.19.0 to 3.20.0
- update jeap-starter from 25.18.0 to 25.19.0
- update jeap-opensearch-client-starter from 3.19.0 to 3.20.0
- update jeap-crypto from 11.18.0 to 11.19.0
- update jeap-spring-boot-vault-starter from 25.18.0 to 25.19.0
- update jeap-messaging from 19.18.0 to 19.19.0
- update jeap-messaging-outbox from 18.19.0 to 18.20.0
- update jeap-server-sent-events from 13.18.0 to 13.19.0
- update jeap-reaction-observer from 11.18.0 to 11.19.0
- update jeap-messaging-sequential-inbox from 22.14.0 to 22.15.0
- update jeap-spring-boot-security-starter from 25.18.0 to 25.19.0
- update jeap-spring-modulith-error-handling-starter from 1.24.0 to 1.25.0
- update jeap-audit from 11.19.0 to 11.20.0

## [41.21.0] - 2026-10-15
### Changed
- update jeap-spring-boot-starters from 25.17.0 to 25.18.0
- Add the platform-independent `@RetryOnDatabaseFailover` annotation. Retryable failures remain
  limited to the supported AWS JDBC failover case.
- Deprecate `@RetryOnAwsJdbcFailover` in favor of `@RetryOnDatabaseFailover`; retain it as a
  compatibility alias with the same retry settings.
- update jeap-open-api-publisher from 8.17.0 to 8.18.0
- update jeap-spring-boot-security-client-starter from 25.17.0 to 25.18.0
- update jeap-opensearch-searchitem-api from 3.18.0 to 3.19.0
- update jeap-starter from 25.17.0 to 25.18.0
- update jeap-opensearch-client-starter from 3.18.0 to 3.19.0
- update jeap-crypto from 11.17.0 to 11.18.0
- update jeap-spring-boot-vault-starter from 25.17.0 to 25.18.0
- update jeap-messaging from 19.17.1 to 19.18.0
- update jeap-server-sent-events from 13.17.1 to 13.18.0
- update jeap-messaging-outbox from 18.18.1 to 18.19.0
- update jeap-reaction-observer from 11.17.1 to 11.18.0
- update jeap-messaging-sequential-inbox from 22.13.1 to 22.14.0
- update jeap-spring-boot-security-starter from 25.17.0 to 25.18.0
- update jeap-audit from 11.18.1 to 11.19.0
- update jeap-spring-modulith-error-handling-starter from 1.23.1 to 1.24.0

## [41.20.1] - 2026-10-14
### Changed
- update jeap-messaging from 19.17.0 to 19.17.1
- Consolidate error-handling documentation and configuration, preserve consumer safety guidance, and link service setup to the EHS documentation.
- update jeap-server-sent-events from 13.17.0 to 13.17.1
- update jeap-messaging-outbox from 18.18.0 to 18.18.1
- update jeap-reaction-observer from 11.17.0 to 11.17.1
- update jeap-messaging-sequential-inbox from 22.13.0 to 22.13.1
- update jeap-spring-modulith-error-handling-starter from 1.23.0 to 1.23.1
- update jeap-audit from 11.18.0 to 11.18.1

## [41.20.0] - 2026-10-13

### Changed
- Update parent from 11.4.0 to 11.4.1
- update jeap-truststore-maven-plugin from 3.53.0 to 3.54.0
- update jeap-spring-boot-tls-starter from 19.53.0 to 19.54.0
- update jeap-spring-boot-db-migration-starter from 19.53.0 to 19.54.0
- update jeap-spring-boot-config-aws-starter from 19.55.0 to 19.56.0
- update jeap-spring-boot-roles-anywhere-starter from 3.55.0 to 3.56.0
- update jeap-opensearch-index-type from 1.51.0 to 1.52.0
- update jeap-db-schema-publisher from 3.54.0 to 3.55.0
- update jeap-spring-boot-jwe-starter from 1.48.0 to 1.49.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.32.0 to 3.33.0
- update jeap-spring-boot-starters from 25.16.0 to 25.17.0
- update jeap-opensearch-searchitem-api from 3.17.0 to 3.18.0
- update jeap-starter from 25.16.0 to 25.17.0
- update jeap-open-api-publisher from 8.16.0 to 8.17.0
- update jeap-spring-boot-security-client-starter from 25.16.0 to 25.17.0
- update jeap-opensearch-client-starter from 3.17.0 to 3.18.0
- update jeap-crypto from 11.16.0 to 11.17.0
- update jeap-spring-boot-vault-starter from 25.16.0 to 25.17.0
- update jeap-messaging from 19.16.0 to 19.17.0
- update jeap-reaction-observer from 11.16.0 to 11.17.0
- update jeap-messaging-outbox from 18.17.0 to 18.18.0
- update jeap-messaging-sequential-inbox from 22.12.0 to 22.13.0
- update jeap-spring-boot-security-starter from 25.16.0 to 25.17.0
- update jeap-server-sent-events from 13.16.0 to 13.17.0
- update jeap-spring-modulith-error-handling-starter from 1.22.0 to 1.23.0
- update jeap-audit from 11.17.0 to 11.18.0

## [41.19.0] - 2026-10-10

### Changed
- Update parent from 11.2.0 to 11.4.0
- update jeap-spring-boot-roles-anywhere-starter from 3.54.0 to 3.55.0
- update jeap-spring-boot-db-migration-starter from 19.52.0 to 19.53.0
- update jeap-spring-boot-tls-starter from 19.52.0 to 19.53.0
- update jeap-opensearch-index-type from 1.50.0 to 1.51.0
- update jeap-spring-boot-config-aws-starter from 19.54.0 to 19.55.0
- update jeap-db-schema-publisher from 3.53.0 to 3.54.0
- update jeap-spring-boot-jwe-starter from 1.47.0 to 1.48.0
- update jeap-spring-boot-starters from 25.15.0 to 25.16.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.31.0 to 3.32.0
- update jeap-open-api-publisher from 8.15.0 to 8.16.0
- update jeap-spring-boot-security-client-starter from 25.15.0 to 25.16.0
- update jeap-opensearch-searchitem-api from 3.16.0 to 3.17.0
- update jeap-starter from 25.15.0 to 25.16.0
- update jeap-opensearch-client-starter from 3.16.0 to 3.17.0
- update jeap-crypto from 11.15.0 to 11.16.0
- update jeap-spring-boot-vault-starter from 25.15.0 to 25.16.0
- update jeap-messaging from 19.15.2 to 19.16.0
- update jeap-messaging-outbox from 18.16.2 to 18.17.0
- update jeap-reaction-observer from 11.15.2 to 11.16.0
- update jeap-server-sent-events from 13.15.2 to 13.16.0
- update jeap-messaging-sequential-inbox from 22.11.2 to 22.12.0
- update jeap-spring-boot-security-starter from 25.15.0 to 25.16.0
- update jeap-spring-modulith-error-handling-starter from 1.21.3 to 1.22.0
- update jeap-audit from 11.16.2 to 11.17.0
- update jeap-truststore-maven-plugin from 3.52.0 to 3.53.0

## [41.18.1] - 2026-10-08
### Changed
- update jeap-messaging from 19.15.0 to 19.15.1
- Clean up the contract annotation processors and the schema extraction without changing their behaviour: no longer catch `Error`, and reduce the complexity of the schema classfile and source readers.
- update jeap-messaging-sequential-inbox from 22.11.0 to 22.11.1
- update jeap-server-sent-events from 13.15.0 to 13.15.1
- update jeap-messaging-outbox from 18.16.0 to 18.16.1
- update jeap-spring-modulith-error-handling-starter from 1.21.1 to 1.21.2
- update jeap-reaction-observer from 11.15.0 to 11.15.1
- update jeap-audit from 11.16.0 to 11.16.1
- update jeap-messaging from 19.15.1 to 19.15.2
- Removed the duplicated processing round cleanup in the contract annotation processors without changing their behaviour.
- update jeap-messaging-outbox from 18.16.1 to 18.16.2
- update jeap-spring-modulith-error-handling-starter from 1.21.2 to 1.21.3
- update jeap-reaction-observer from 11.15.1 to 11.15.2
- update jeap-audit from 11.16.1 to 11.16.2
- update jeap-messaging-sequential-inbox from 22.11.1 to 22.11.2
- update jeap-server-sent-events from 13.15.1 to 13.15.2

## [41.18.0] - 2026-10-07
### Changed
- update jeap-messaging from 19.14.0 to 19.15.0
- Generate and upload Avro schemas with message contracts without executing message classes, avoiding registry access in the Message Contract Service. Schema generation and upload can be disabled independently.
- update jeap-server-sent-events from 13.14.0 to 13.15.0
- update jeap-reaction-observer from 11.14.0 to 11.15.0
- update jeap-messaging-outbox from 18.15.0 to 18.16.0
- update jeap-messaging-sequential-inbox from 22.10.1 to 22.11.0
- update jeap-spring-modulith-error-handling-starter from 1.20.0 to 1.21.0
- update jeap-audit from 11.14.0 to 11.15.0
- update jeap-spring-modulith-error-handling-starter from 1.21.0 to 1.21.1
- Architecture documentation: a diagram of how a failed Spring Modulith publication reaches an operator and comes
  back, showing the boundary between the application's own tables and the jEAP Error Handling Service's. The
  diagram is kept as a draw.io source next to the SVG exported from it, `docs/images/failed-publication-flow.drawio`
  and `.svg`; edit the source, export it over the SVG and commit both files. The build refuses a source that was
  committed without re-exporting its image.
- update jeap-audit from 11.15.0 to 11.16.0
- Support scheduled audit command delivery through `auditEventScheduled`.

## [41.17.1] - 2026-10-06
### Changed
- update jeap-messaging-sequential-inbox from 22.10.0 to 22.10.1
- Restore the public single-topic `KafkaSequentialInboxMessageConsumerFactory.startConsumer(String, ...)` API and its default-topic fallback.

## [41.17.0] - 2026-10-05
### Changed
- update jeap-messaging from 19.13.0 to 19.14.0
- Automatically classify known transient framework and jEAP exceptions as `TEMPORARY` for the Error Handling
  Service, with an `ExceptionTemporalityResolver` hook for application-specific classification.
- update jeap-messaging-outbox from 18.14.0 to 18.15.0
- update jeap-server-sent-events from 13.13.0 to 13.14.0
- update jeap-reaction-observer from 11.13.0 to 11.14.0
- update jeap-messaging-sequential-inbox from 22.9.0 to 22.10.0
- update jeap-audit from 11.13.0 to 11.14.0
- update jeap-spring-modulith-error-handling-starter from 1.19.0 to 1.20.0

## [41.16.0] - 2026-10-05

### Changed
- Update parent from 11.1.3 to 11.2.0
- update jeap-truststore-maven-plugin from 3.51.0 to 3.52.0
- update jeap-spring-boot-db-migration-starter from 19.51.0 to 19.52.0
- update jeap-spring-boot-tls-starter from 19.51.0 to 19.52.0
- update jeap-opensearch-index-type from 1.49.0 to 1.50.0
- update jeap-spring-boot-roles-anywhere-starter from 3.53.0 to 3.54.0
- update jeap-spring-boot-config-aws-starter from 19.53.0 to 19.54.0
- update jeap-db-schema-publisher from 3.52.0 to 3.53.0
- update jeap-spring-boot-starters from 25.14.0 to 25.15.0
- update jeap-spring-boot-jwe-starter from 1.46.0 to 1.47.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.30.0 to 3.31.0
- update jeap-open-api-publisher from 8.14.0 to 8.15.0
- update jeap-spring-boot-security-client-starter from 25.14.0 to 25.15.0
- update jeap-opensearch-searchitem-api from 3.15.0 to 3.16.0
- update jeap-starter from 25.14.0 to 25.15.0
- update jeap-crypto from 11.14.0 to 11.15.0
- update jeap-spring-boot-vault-starter from 25.14.0 to 25.15.0
- update jeap-opensearch-client-starter from 3.15.0 to 3.16.0
- update jeap-messaging from 19.12.0 to 19.13.0
- update jeap-messaging-outbox from 18.13.0 to 18.14.0
- update jeap-messaging-sequential-inbox from 22.8.0 to 22.9.0
- update jeap-spring-boot-security-starter from 25.14.0 to 25.15.0
- update jeap-server-sent-events from 13.12.0 to 13.13.0
- update jeap-reaction-observer from 11.12.0 to 11.13.0
- update jeap-spring-modulith-error-handling-starter from 1.18.0 to 1.19.0
- update jeap-audit from 11.12.0 to 11.13.0

## [41.15.0] - 2026-10-05
### Changed
- update jeap-messaging-sequential-inbox from 22.7.0 to 22.8.0
- Support for consuming the same message type from several Kafka topics: declare `topics` instead of `topic`
  in the sequence declaration to let the sequential inbox start one consumer per topic. This makes it possible
  to consume from the old and the new topic at the same time during a topic migration.

## [41.14.0] - 2026-10-01

### Changed
- Update parent from 11.1.2 to 11.1.3
- update jeap-spring-boot-tls-starter from 19.50.0 to 19.51.0
- update jeap-truststore-maven-plugin from 3.50.0 to 3.51.0
- update jeap-spring-boot-db-migration-starter from 19.50.0 to 19.51.0
- update jeap-spring-boot-config-aws-starter from 19.52.0 to 19.53.0
- update jeap-spring-boot-roles-anywhere-starter from 3.52.0 to 3.53.0
- update jeap-db-schema-publisher from 3.51.0 to 3.52.0
- update jeap-opensearch-index-type from 1.48.0 to 1.49.0
- update jeap-spring-boot-jwe-starter from 1.45.0 to 1.46.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.29.0 to 3.30.0
- update jeap-spring-boot-starters from 25.13.0 to 25.14.0
- update jeap-open-api-publisher from 8.13.0 to 8.14.0
- update jeap-spring-boot-security-client-starter from 25.13.0 to 25.14.0
- update jeap-opensearch-searchitem-api from 3.14.0 to 3.15.0
- update jeap-starter from 25.13.0 to 25.14.0
- update jeap-opensearch-client-starter from 3.14.0 to 3.15.0
- update jeap-crypto from 11.13.0 to 11.14.0
- update jeap-spring-boot-vault-starter from 25.13.0 to 25.14.0
- update jeap-messaging from 19.11.0 to 19.12.0
- update jeap-messaging-outbox from 18.12.0 to 18.13.0
- update jeap-reaction-observer from 11.11.0 to 11.12.0
- update jeap-server-sent-events from 13.11.0 to 13.12.0
- update jeap-messaging-sequential-inbox from 22.6.0 to 22.7.0
- update jeap-spring-boot-security-starter from 25.13.0 to 25.14.0
- update jeap-spring-modulith-error-handling-starter from 1.17.0 to 1.18.0
- update jeap-audit from 11.11.0 to 11.12.0

## [41.13.0] - 2026-10-01

### Changed
- Update parent from 11.1.1 to 11.1.2
- update jeap-truststore-maven-plugin from 3.49.0 to 3.50.0
- update jeap-spring-boot-db-migration-starter from 19.49.0 to 19.50.0
- update jeap-spring-boot-tls-starter from 19.49.0 to 19.50.0
- update jeap-opensearch-index-type from 1.47.0 to 1.48.0
- update jeap-spring-boot-roles-anywhere-starter from 3.51.0 to 3.52.0
- update jeap-spring-boot-config-aws-starter from 19.51.0 to 19.52.0
- update jeap-db-schema-publisher from 3.50.0 to 3.51.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.28.0 to 3.29.0
- update jeap-spring-boot-starters from 25.12.0 to 25.13.0
- update jeap-spring-boot-jwe-starter from 1.44.0 to 1.45.0
- update jeap-open-api-publisher from 8.12.0 to 8.13.0
- update jeap-spring-boot-security-client-starter from 25.12.0 to 25.13.0
- update jeap-opensearch-client-starter from 3.13.0 to 3.14.0
- update jeap-starter from 25.12.0 to 25.13.0
- update jeap-crypto from 11.12.0 to 11.13.0
- update jeap-spring-boot-vault-starter from 25.12.0 to 25.13.0
- update jeap-opensearch-searchitem-api from 3.13.0 to 3.14.0
- update jeap-messaging from 19.10.0 to 19.11.0
- update jeap-reaction-observer from 11.10.0 to 11.11.0
- update jeap-messaging-sequential-inbox from 22.5.0 to 22.6.0
- update jeap-spring-boot-security-starter from 25.12.0 to 25.13.0
- update jeap-messaging-outbox from 18.11.0 to 18.12.0
- update jeap-server-sent-events from 13.10.0 to 13.11.0
- update jeap-spring-modulith-error-handling-starter from 1.16.0 to 1.17.0
- update jeap-audit from 11.10.0 to 11.11.0

## [41.12.0] - 2026-09-29

### Changed
- Update parent from 11.1.0 to 11.1.1
- update jeap-opensearch-index-type from 1.46.0 to 1.47.0
- update jeap-truststore-maven-plugin from 3.48.0 to 3.49.0
- update jeap-spring-boot-roles-anywhere-starter from 3.50.0 to 3.51.0
- update jeap-spring-boot-db-migration-starter from 19.48.0 to 19.49.0
- update jeap-spring-boot-tls-starter from 19.48.0 to 19.49.0
- update jeap-spring-boot-config-aws-starter from 19.50.0 to 19.51.0
- update jeap-spring-boot-jwe-starter from 1.43.0 to 1.44.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.27.0 to 3.28.0
- update jeap-spring-boot-starters from 25.11.0 to 25.12.0
- update jeap-db-schema-publisher from 3.49.0 to 3.50.0
- update jeap-open-api-publisher from 8.11.0 to 8.12.0
- update jeap-spring-boot-security-client-starter from 25.11.0 to 25.12.0
- update jeap-opensearch-searchitem-api from 3.12.0 to 3.13.0
- update jeap-starter from 25.11.0 to 25.12.0
- update jeap-opensearch-client-starter from 3.12.0 to 3.13.0
- update jeap-crypto from 11.11.0 to 11.12.0
- update jeap-spring-boot-vault-starter from 25.11.0 to 25.12.0
- update jeap-messaging from 19.9.0 to 19.10.0
- update jeap-messaging-outbox from 18.10.0 to 18.11.0
- update jeap-server-sent-events from 13.9.0 to 13.10.0
- update jeap-messaging-sequential-inbox from 22.4.0 to 22.5.0
- update jeap-spring-boot-security-starter from 25.11.0 to 25.12.0
- update jeap-reaction-observer from 11.9.0 to 11.10.0
- update jeap-spring-modulith-error-handling-starter from 1.15.0 to 1.16.0
- update jeap-audit from 11.9.0 to 11.10.0

## [41.11.0] - 2026-09-26

### Changed
- Update parent from 11.0.0 to 11.1.0
- update jeap-opensearch-index-type from 1.45.0 to 1.46.0
- update jeap-spring-boot-db-migration-starter from 19.47.0 to 19.48.0
- update jeap-spring-boot-roles-anywhere-starter from 3.49.0 to 3.50.0
- update jeap-truststore-maven-plugin from 3.47.0 to 3.48.0
- update jeap-spring-boot-config-aws-starter from 19.49.0 to 19.50.0
- update jeap-db-schema-publisher from 3.48.0 to 3.49.0
- update jeap-spring-boot-jwe-starter from 1.42.0 to 1.43.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.26.0 to 3.27.0
- update jeap-spring-boot-starters from 25.10.0 to 25.11.0
- update jeap-open-api-publisher from 8.10.0 to 8.11.0
- update jeap-spring-boot-security-client-starter from 25.10.0 to 25.11.0
- update jeap-opensearch-searchitem-api from 3.11.0 to 3.12.0
- update jeap-starter from 25.10.0 to 25.11.0
- update jeap-opensearch-client-starter from 3.11.0 to 3.12.0
- update jeap-crypto from 11.10.0 to 11.11.0
- update jeap-spring-boot-vault-starter from 25.10.0 to 25.11.0
- update jeap-messaging from 19.8.0 to 19.9.0
- update jeap-messaging-outbox from 18.9.0 to 18.10.0
- update jeap-server-sent-events from 13.8.0 to 13.9.0
- update jeap-messaging-sequential-inbox from 22.3.0 to 22.4.0
- update jeap-spring-boot-security-starter from 25.10.0 to 25.11.0
- update jeap-reaction-observer from 11.8.0 to 11.9.0
- update jeap-spring-modulith-error-handling-starter from 1.14.0 to 1.15.0
- update jeap-audit from 11.7.0 to 11.9.0
- update jeap-spring-boot-tls-starter from 19.47.0 to 19.48.0

## [41.10.0] - 2026-09-24
### Changed
- update jeap-spring-boot-starters from 25.9.0 to 25.10.0
- Add configurable transaction retries for AWS JDBC Wrapper `FailoverSuccessSQLException` errors with SQL state
  `08S02`. Applications can opt in individual methods with `@RetryOnAwsJdbcFailover` or enable retries globally;
  every retryable top-level invocation gets a new transaction per attempt, existing `REQUIRED` transactions retain
  their atomicity, and unknown transaction outcomes are not retried.
- Retry failover errors only after observed rollback or transaction-begin failure; exclude committed attempts
  and uncertain completion outcomes, preserving checked-exception and `noRollbackFor` semantics.
- Preserve the original database failure when failover retry backoff is interrupted, attaching the interruption
  as a suppressed exception and retaining the thread's interrupt flag.
- Use the transaction context stack instead of a redundant nesting-depth counter.
- update jeap-open-api-publisher from 8.9.0 to 8.10.0
- update jeap-spring-boot-security-client-starter from 25.9.0 to 25.10.0
- update jeap-opensearch-searchitem-api from 3.10.0 to 3.11.0
- update jeap-starter from 25.9.0 to 25.10.0
- update jeap-opensearch-client-starter from 3.10.0 to 3.11.0
- update jeap-crypto from 11.9.0 to 11.10.0
- update jeap-spring-boot-vault-starter from 25.9.0 to 25.10.0
- update jeap-messaging from 19.7.0 to 19.8.0
- update jeap-reaction-observer from 11.7.0 to 11.8.0
- update jeap-server-sent-events from 13.7.0 to 13.8.0
- update jeap-messaging-outbox from 18.8.0 to 18.9.0
- update jeap-messaging-sequential-inbox from 22.2.0 to 22.3.0
- update jeap-spring-boot-security-starter from 25.9.0 to 25.10.0
- update jeap-spring-modulith-error-handling-starter from 1.13.0 to 1.14.0

## [41.9.0] - 2026-09-22

### Changed
- Update parent from 10.0.1 to 11.0.0
- update jeap-truststore-maven-plugin from 3.46.0 to 3.47.0
- update jeap-spring-boot-db-migration-starter from 19.46.0 to 19.47.0
- update jeap-spring-boot-tls-starter from 19.46.0 to 19.47.0
- update jeap-spring-boot-config-aws-starter from 19.48.0 to 19.49.0
- update jeap-opensearch-index-type from 1.44.0 to 1.45.0
- update jeap-spring-boot-roles-anywhere-starter from 3.48.0 to 3.49.0
- update jeap-db-schema-publisher from 3.47.0 to 3.48.0
- update jeap-spring-boot-starters from 25.8.0 to 25.9.0
- update jeap-spring-boot-jwe-starter from 1.41.0 to 1.42.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.25.0 to 3.26.0
- update jeap-open-api-publisher from 8.8.0 to 8.9.0
- update jeap-spring-boot-security-client-starter from 25.8.0 to 25.9.0
- update jeap-opensearch-searchitem-api from 3.9.0 to 3.10.0
- update jeap-starter from 25.8.0 to 25.9.0
- update jeap-opensearch-client-starter from 3.9.0 to 3.10.0
- update jeap-crypto from 11.8.0 to 11.9.0
- update jeap-spring-boot-vault-starter from 25.8.0 to 25.9.0
- update jeap-messaging from 19.6.0 to 19.7.0
- update jeap-messaging-outbox from 18.7.0 to 18.8.0
- update jeap-server-sent-events from 13.6.0 to 13.7.0
- update jeap-messaging-sequential-inbox from 22.1.0 to 22.2.0
- update jeap-spring-boot-security-starter from 25.8.0 to 25.9.0
- update jeap-spring-modulith-error-handling-starter from 1.12.0 to 1.13.0
- update jeap-audit from 11.6.0 to 11.7.0
- update jeap-reaction-observer from 11.6.0 to 11.7.0

## [41.8.0] - 2026-09-22

### Changed
- Update parent from 9.7.1 to 10.0.1
- update jeap-truststore-maven-plugin from 3.44.1 to 3.46.0
- update jeap-spring-boot-db-migration-starter from 19.44.0 to 19.46.0
- update jeap-spring-boot-tls-starter from 19.44.0 to 19.46.0
- update jeap-opensearch-index-type from 1.42.0 to 1.44.0
- update jeap-db-schema-publisher from 3.45.0 to 3.47.0
- update jeap-spring-boot-config-aws-starter from 19.46.0 to 19.48.0
- update jeap-spring-boot-roles-anywhere-starter from 3.46.0 to 3.48.0
- update jeap-spring-boot-starters from 25.6.0 to 25.8.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.23.0 to 3.25.0
- update jeap-opensearch-index-type from 1.43.0 to 1.44.0
- update jeap-open-api-publisher from 8.6.0 to 8.8.0
- update jeap-spring-boot-security-client-starter from 25.7.0 to 25.8.0
- update jeap-opensearch-searchitem-api from 3.7.0 to 3.9.0
- update jeap-opensearch-client-starter from 3.7.0 to 3.9.0
- update jeap-crypto from 11.6.0 to 11.8.0
- update jeap-spring-boot-vault-starter from 25.7.0 to 25.8.0
- update jeap-spring-boot-jwe-starter from 1.39.0 to 1.41.0
- update jeap-messaging from 19.5.0 to 19.6.0
- update jeap-server-sent-events from 13.5.0 to 13.6.0
- update jeap-messaging-sequential-inbox from 21.5.0 to 22.1.0
- update jeap-reaction-observer from 11.5.0 to 11.6.0
- update jeap-messaging-outbox from 18.6.0 to 18.7.0
- Update parent from 10.0.0 to 10.0.1
- update jeap-spring-modulith-error-handling-starter from 1.11.0 to 1.12.0
- update jeap-audit from 11.5.0 to 11.6.0
- update jeap-starter from 25.6.0 to 25.8.0

## [41.7.0] - 2026-09-17
### Changed
- update jeap-truststore-maven-plugin from 3.16.0 to 3.44.1
- Trigger the jEAP parent dependency update after a release, so that new plugin versions reach jeap-spring-boot-parent

## [41.6.0] - 2026-09-17

### Changed
- Update maven central publication plugin: better retry logic
- Configure the AWS JDBC Wrapper's HikariCP exception override so recoverable failover connections are not evicted.

## [41.5.1] - 2026-09-16
### Changed
- update jeap-spring-modulith-error-handling-starter from 1.10.0 to 1.10.1
- Align Modulith failure stack-trace hashes and limits with standard jEAP Messaging error handling.

## [41.5.0] - 2026-09-16
### Changed
- update jeap-opensearch-index-type-registry-maven-plugin from 3.20.0 to 3.21.0
- update jeap-opensearch-index-type from 1.39.0 to 1.40.0

## [41.4.0] - 2026-09-15

### Changed
- Update parent from 9.6.1 to 9.6.2
- update jeap-opensearch-index-type from 1.38.0 to 1.39.0
- update jeap-db-schema-publisher from 3.42.0 to 3.43.0
- update jeap-spring-boot-roles-anywhere-starter from 3.43.0 to 3.44.0
- update jeap-spring-modulith-error-handling-starter from 1.9.0 to 1.10.0
- update jeap-spring-boot-tls-starter from 19.41.0 to 19.42.0
- update jeap-spring-boot-db-migration-starter from 19.41.0 to 19.42.0
- update jeap-spring-boot-config-aws-starter from 19.43.0 to 19.44.0
- update jeap-spring-boot-jwe-starter from 1.36.0 to 1.37.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.18.0 to 3.19.0
- update jeap-spring-boot-starters from 25.3.0 to 25.4.0
- update jeap-open-api-publisher from 8.3.0 to 8.4.0
- update jeap-spring-boot-security-client-starter from 25.3.0 to 25.4.0
- update jeap-opensearch-searchitem-api from 3.3.0 to 3.4.0
- update jeap-starter from 25.3.0 to 25.4.0
- update jeap-opensearch-client-starter from 3.3.0 to 3.4.0
- update jeap-crypto from 11.3.0 to 11.4.0
- update jeap-spring-boot-vault-starter from 25.3.0 to 25.4.0
- update jeap-messaging from 19.3.0 to 19.4.0
- update jeap-server-sent-events from 13.3.0 to 13.4.0
- update jeap-messaging-outbox from 18.4.0 to 18.5.0
- update jeap-reaction-observer from 11.3.0 to 11.4.0
- update jeap-messaging-sequential-inbox from 21.3.0 to 21.4.0
- update jeap-spring-boot-security-starter from 25.3.0 to 25.4.0
- update jeap-audit from 11.3.0 to 11.4.0
- update jeap-opensearch-index-type from 1.39.0 to 1.40.0
- Clarify the native index definition contract to include optional `settings.analysis` alongside mappings.
- update jeap-opensearch-index-type-registry-maven-plugin from 3.19.0 to 3.20.0
- Support native `settings.analysis` in index definitions and enforce analysis-aware major/minor compatibility.
- update jeap-opensearch-searchitem-api from 3.4.0 to 3.5.0
- update jeap-opensearch-client-starter from 3.4.0 to 3.5.0

## [41.3.0] - 2026-09-15

### Changed
- Update parent from 9.6.0 to 9.6.1
- update jeap-spring-boot-tls-starter from 19.40.0 to 19.41.0
- update jeap-spring-boot-roles-anywhere-starter from 3.42.0 to 3.43.0
- update jeap-spring-modulith-error-handling-starter from 1.8.0 to 1.9.0
- update jeap-opensearch-index-type from 1.37.0 to 1.38.0
- update jeap-spring-boot-config-aws-starter from 19.42.0 to 19.43.0
- update jeap-spring-boot-db-migration-starter from 19.40.0 to 19.41.0
- update jeap-db-schema-publisher from 3.41.0 to 3.42.0
- update jeap-spring-boot-jwe-starter from 1.35.0 to 1.36.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.17.0 to 3.18.0
- update jeap-spring-boot-starters from 25.2.0 to 25.3.0
- update jeap-open-api-publisher from 8.2.0 to 8.3.0
- update jeap-spring-boot-security-client-starter from 25.2.0 to 25.3.0
- update jeap-opensearch-searchitem-api from 3.2.0 to 3.3.0
- update jeap-starter from 25.2.0 to 25.3.0
- update jeap-opensearch-client-starter from 3.2.0 to 3.3.0
- update jeap-crypto from 11.2.0 to 11.3.0
- update jeap-spring-boot-vault-starter from 25.2.0 to 25.3.0
- update jeap-messaging from 19.2.0 to 19.3.0
- update jeap-messaging-outbox from 18.3.0 to 18.4.0
- update jeap-server-sent-events from 13.2.0 to 13.3.0
- update jeap-messaging-sequential-inbox from 21.2.0 to 21.3.0
- update jeap-spring-boot-security-starter from 25.2.0 to 25.3.0
- update jeap-reaction-observer from 11.2.0 to 11.3.0
- update jeap-audit from 11.2.0 to 11.3.0

## [41.2.0] - 2026-09-12

### Changed
- Update parent from 9.5.0 to 9.6.0
- update jeap-spring-boot-starters from 25.1.0 to 25.2.0
- update jeap-open-api-publisher from 8.1.0 to 8.2.0
- update jeap-spring-boot-security-client-starter from 25.1.0 to 25.2.0
- update jeap-db-schema-publisher from 3.40.0 to 3.41.0
- update jeap-opensearch-index-type from 1.36.0 to 1.37.0
- update jeap-crypto from 11.1.0 to 11.2.0
- update jeap-spring-boot-vault-starter from 25.1.0 to 25.2.0
- update jeap-opensearch-searchitem-api from 3.1.0 to 3.2.0
- update jeap-starter from 25.1.0 to 25.2.0
- update jeap-opensearch-client-starter from 3.1.0 to 3.2.0
- update jeap-spring-boot-roles-anywhere-starter from 3.41.0 to 3.42.0
- update jeap-spring-boot-tls-starter from 19.39.0 to 19.40.0
- update jeap-spring-modulith-error-handling-starter from 1.7.0 to 1.8.0
- update jeap-spring-boot-config-aws-starter from 19.41.0 to 19.42.0
- update jeap-spring-boot-db-migration-starter from 19.39.0 to 19.40.0
- update jeap-spring-boot-jwe-starter from 1.34.0 to 1.35.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.16.0 to 3.17.0
- update jeap-messaging from 19.1.0 to 19.2.0
- update jeap-server-sent-events from 13.1.0 to 13.2.0
- update jeap-messaging-outbox from 18.2.0 to 18.3.0
- update jeap-reaction-observer from 11.1.0 to 11.2.0
- update jeap-messaging-sequential-inbox from 21.1.0 to 21.2.0
- update jeap-spring-boot-security-starter from 25.1.0 to 25.2.0
- update jeap-audit from 11.1.0 to 11.2.0

## [41.1.0] - 2026-09-11

### Changed
- Update parent from 9.4.2 to 9.5.0
- update jeap-opensearch-index-type from 1.35.0 to 1.36.0
- update jeap-db-schema-publisher from 3.39.0 to 3.40.0
- update jeap-spring-boot-roles-anywhere-starter from 3.40.0 to 3.41.0
- update jeap-spring-modulith-error-handling-starter from 1.6.0 to 1.7.0
- update jeap-spring-boot-jwe-starter from 1.33.0 to 1.34.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.15.0 to 3.16.0
- update jeap-spring-boot-starters from 25.0.0 to 25.1.0
- update jeap-open-api-publisher from 8.0.0 to 8.1.0
- update jeap-spring-boot-security-client-starter from 25.0.0 to 25.1.0
- update jeap-opensearch-searchitem-api from 3.0.0 to 3.1.0
- update jeap-starter from 25.0.0 to 25.1.0
- update jeap-opensearch-client-starter from 3.0.0 to 3.1.0
- update jeap-crypto from 11.0.0 to 11.1.0
- update jeap-spring-boot-vault-starter from 25.0.0 to 25.1.0
- update jeap-messaging-outbox from 18.0.0 to 18.1.0
- Optional durable message headers for immediate and scheduled sends. Header storage is disabled by default;
  existing APIs and the `deferred_message` schema remain unchanged.
- update jeap-messaging from 19.0.0 to 19.1.0
- update jeap-server-sent-events from 13.0.0 to 13.1.0
- update jeap-messaging-sequential-inbox from 21.0.0 to 21.1.0
- update jeap-spring-boot-security-starter from 25.0.0 to 25.1.0
- update jeap-reaction-observer from 11.0.0 to 11.1.0
- update jeap-messaging-outbox from 18.1.0 to 18.2.0
- update jeap-audit from 11.0.0 to 11.1.0
- update jeap-spring-boot-tls-starter from 19.38.0 to 19.39.0
- update jeap-spring-boot-db-migration-starter from 19.38.0 to 19.39.0
- update jeap-spring-boot-config-aws-starter from 19.40.0 to 19.41.0

## [41.0.0] - 2026-09-11
### Changed
- update jeap-spring-boot-starters from 24.33.0 to 25.0.0
- update jeap-open-api-publisher from 7.32.0 to 8.0.0
- update jeap-spring-boot-security-client-starter from 24.33.0 to 25.0.0
- update jeap-opensearch-searchitem-api from 2.31.0 to 3.0.0
- update jeap-starter from 24.33.0 to 25.0.0
- update jeap-opensearch-client-starter from 2.32.0 to 3.0.0
- update jeap-crypto from 10.31.0 to 11.0.0
- update jeap-spring-boot-vault-starter from 24.33.0 to 25.0.0
- update jeap-messaging from 18.14.0 to 19.0.0
- update jeap-messaging-outbox from 17.31.0 to 18.0.0
- update jeap-reaction-observer from 10.31.0 to 11.0.0
- update jeap-messaging-sequential-inbox from 20.30.0 to 21.0.0
- update jeap-spring-boot-security-starter from 24.33.0 to 25.0.0
- update jeap-audit from 10.28.0 to 11.0.0
- update jeap-server-sent-events from 12.30.0 to 13.0.0
- Use the Aurora PostgreSQL dialect `aurora-pg` by default in the AWS Advanced JDBC Wrapper to support
  Aurora cluster topology and connection management. **Breaking change.**

### Migration Note

The wrapper uses internal database connections to monitor Aurora's cluster topology, with a default
socket read timeout of five seconds. In Wrapper 4.4.0, reuse of the same DataSource can unintentionally
apply this timeout to application connections when no explicit socket timeout is configured.
Keep `aurora-pg` for Aurora and explicitly configure
`jeap.datasource.aws.wrapper.target-data-source-properties.socketTimeout`
to accommodate the application's query and lock waits. For example, `30000` means 30 seconds;
choose an application-specific value. The starter sets no default. `0` disables this socket read
timeout; leaving the property unset does not prevent application connections from inheriting the monitoring value.

Shorten transactions and lock holding times, for example with smaller batches in separate transactions
where business atomicity permits. Starting with parent 41.21.0 (starters 25.18.0), safely repeatable transactional
operations can use `@RetryOnDatabaseFailover`; alternatively, enable retries globally with
`jeap.datasource.aws.failover-retry.enabled=true` if all affected operations are safe to repeat.
Only eligible `08S02` failures are retried; unknown transaction outcomes (`08007`) are not.
Retry complements, but does not replace, explicit timeout configuration.

## [40.13.0] - 2026-09-10

### Changed
- Update parent from 9.4.1 to 9.4.2
- update jeap-spring-boot-starters from 24.32.0 to 24.33.0
- update jeap-db-schema-publisher from 3.38.0 to 3.39.0
- update jeap-opensearch-index-type from 1.34.0 to 1.35.0
- update jeap-spring-boot-roles-anywhere-starter from 3.39.0 to 3.40.0
- update jeap-spring-boot-tls-starter from 19.37.0 to 19.38.0
- update jeap-spring-boot-jwe-starter from 1.32.0 to 1.33.0
- update jeap-spring-boot-db-migration-starter from 19.37.0 to 19.38.0
- update jeap-spring-boot-config-aws-starter from 19.39.0 to 19.40.0
- update jeap-spring-modulith-error-handling-starter from 1.5.0 to 1.6.0
- update jeap-open-api-publisher from 7.31.0 to 7.32.0
- update jeap-spring-boot-security-client-starter from 24.32.0 to 24.33.0
- update jeap-opensearch-searchitem-api from 2.30.0 to 2.31.0
- update jeap-starter from 24.32.0 to 24.33.0
- update jeap-opensearch-client-starter from 2.31.0 to 2.32.0
- update jeap-crypto from 10.30.0 to 10.31.0
- update jeap-spring-boot-vault-starter from 24.32.0 to 24.33.0
- update jeap-messaging from 18.13.0 to 18.14.0
- update jeap-messaging-outbox from 17.30.0 to 17.31.0
- update jeap-messaging-sequential-inbox from 20.29.0 to 20.30.0
- update jeap-spring-boot-security-starter from 24.32.0 to 24.33.0
- update jeap-server-sent-events from 12.29.0 to 12.30.0
- update jeap-reaction-observer from 10.30.0 to 10.31.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.14.0 to 3.15.0
- update jeap-audit from 10.27.0 to 10.28.0

## [40.12.0] - 2026-09-09

### Changed
- Update parent from 9.4.0 to 9.4.1
- update jeap-spring-boot-tls-starter from 19.36.0 to 19.37.0
- update jeap-opensearch-index-type from 1.33.0 to 1.34.0
- update jeap-spring-boot-roles-anywhere-starter from 3.38.0 to 3.39.0
- update jeap-spring-modulith-error-handling-starter from 1.4.0 to 1.5.0
- update jeap-spring-boot-db-migration-starter from 19.36.0 to 19.37.0
- update jeap-spring-boot-config-aws-starter from 19.38.0 to 19.39.0
- update jeap-db-schema-publisher from 3.37.0 to 3.38.0
- update jeap-spring-boot-jwe-starter from 1.31.0 to 1.32.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.13.0 to 3.14.0
- update jeap-spring-boot-starters from 24.31.0 to 24.32.0
- update jeap-open-api-publisher from 7.30.0 to 7.31.0
- update jeap-spring-boot-security-client-starter from 24.31.0 to 24.32.0
- update jeap-opensearch-client-starter from 2.30.0 to 2.31.0
- update jeap-starter from 24.31.0 to 24.32.0
- update jeap-crypto from 10.29.0 to 10.30.0
- update jeap-spring-boot-vault-starter from 24.31.0 to 24.32.0
- update jeap-messaging from 18.12.0 to 18.13.0
- update jeap-messaging-outbox from 17.28.0 to 17.30.0
- update jeap-server-sent-events from 12.28.0 to 12.29.0
- update jeap-reaction-observer from 10.29.0 to 10.30.0
- update jeap-audit from 10.26.0 to 10.27.0
- update jeap-opensearch-searchitem-api from 2.29.0 to 2.30.0
- update jeap-messaging-sequential-inbox from 20.28.0 to 20.29.0
- update jeap-spring-boot-security-starter from 24.31.0 to 24.32.0

## [40.11.0] - 2026-09-09

### Changed
- Update parent from 9.3.0 to 9.4.0
- update jeap-spring-boot-roles-anywhere-starter from 3.37.0 to 3.38.0
- update jeap-spring-modulith-error-handling-starter from 1.3.1 to 1.4.0
- update jeap-spring-boot-tls-starter from 19.35.0 to 19.36.0
- update jeap-opensearch-index-type from 1.32.0 to 1.33.0
- update jeap-spring-boot-db-migration-starter from 19.35.0 to 19.36.0
- update jeap-spring-boot-config-aws-starter from 19.37.0 to 19.38.0
- update jeap-db-schema-publisher from 3.36.0 to 3.37.0
- update jeap-spring-boot-jwe-starter from 1.30.0 to 1.31.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.12.0 to 3.13.0
- update jeap-spring-boot-starters from 24.29.0 to 24.30.0
- update jeap-open-api-publisher from 7.28.0 to 7.29.0
- update jeap-spring-boot-security-client-starter from 24.29.0 to 24.30.0
- update jeap-opensearch-searchitem-api from 2.27.0 to 2.28.0
- update jeap-starter from 24.29.0 to 24.30.0
- update jeap-opensearch-client-starter from 2.28.0 to 2.29.0
- update jeap-crypto from 10.27.0 to 10.28.0
- update jeap-spring-boot-vault-starter from 24.29.0 to 24.30.0
- update jeap-messaging from 18.10.1 to 18.11.0
- update jeap-spring-boot-starters from 24.30.0 to 24.31.0
- Optional local caching of token introspection responses, configurable per authorization server and independently
  of the introspection mode (`...introspection.cache.enabled`, `.maximum-size`, `.time-to-live`; disabled by default)
  and backed by Caffeine. Whether the introspection responses may be cached is up to the application: only the
  transparent introspection enriching a token is served from the cache, explicit validity checks
  (`JeapJwtIntrospection.isValid`) always query the introspection endpoint and update the cache with the result.
  Cached responses are unmodifiable, never outlive the token or the response's own `exp`, and are keyed by issuer,
  `jti` and a SHA-256 hash of the token value; tokens without `jti` are not cached. Applications can replace the
  default cache by providing a `JeapTokenIntrospectionCacheFactory` bean. Added a new metric for cache lookups:
  `jeap.security.token.introspection.cache.lookups` (tags `issuer`, `result`). For analyzing the caching behavior,
  cache lookups and changes of the cache content are logged on level `trace` of the logger
  `ch.admin.bit.jeap.security.resource.introspection`. Note that Caffeine on the classpath makes Spring Boot's cache
  auto-configuration select Caffeine for applications using `@EnableCaching` without an explicit `spring.cache.type`
  advising otherwise.
- update jeap-open-api-publisher from 7.29.0 to 7.30.0
- update jeap-spring-boot-security-client-starter from 24.30.0 to 24.31.0
- update jeap-opensearch-client-starter from 2.29.0 to 2.30.0
- update jeap-starter from 24.30.0 to 24.31.0
- update jeap-reaction-observer from 10.27.1 to 10.28.0
- update jeap-opensearch-searchitem-api from 2.28.0 to 2.29.0
- update jeap-crypto from 10.28.0 to 10.29.0
- update jeap-spring-boot-vault-starter from 24.30.0 to 24.31.0
- update jeap-messaging from 18.11.0 to 18.12.0
- update jeap-messaging-outbox from 17.27.1 to 17.28.0
- update jeap-server-sent-events from 12.27.1 to 12.28.0
- update jeap-audit from 10.25.1 to 10.26.0
- update jeap-reaction-observer from 10.28.0 to 10.29.0
- update jeap-messaging-sequential-inbox from 20.27.1 to 20.28.0
- update jeap-spring-boot-security-starter from 24.29.0 to 24.30.0
- update jeap-spring-boot-security-starter from 24.30.0 to 24.31.0

## [40.10.1] - 2026-09-08
### Changed
- update jeap-messaging from 18.10.0 to 18.10.1
- Exempt the framework-owned `ModulithPublicationProcessingFailedEvent` from producer contract validation.
- Clarify that source microservices still require retry/discard consumer contracts, checked by the enabled starter
  at startup.
- update jeap-server-sent-events from 12.27.0 to 12.27.1
- update jeap-messaging-outbox from 17.27.0 to 17.27.1
- update jeap-reaction-observer from 10.27.0 to 10.27.1
- update jeap-messaging-sequential-inbox from 20.27.0 to 20.27.1
- update jeap-audit from 10.25.0 to 10.25.1
- update jeap-spring-modulith-error-handling-starter from 1.3.0 to 1.3.1
- Require explicit retry/discard consumer contracts and validate their configured topics at application startup.
- Use the Messaging producer exemption for framework-owned failure events, verified through the real transactional
  outbox without a failure-event producer contract.

## [40.10.0] - 2026-09-05

### Changed
- Update parent from 9.2.2 to 9.3.0
- update jeap-spring-boot-tls-starter from 19.34.0 to 19.35.0
- update jeap-spring-boot-roles-anywhere-starter from 3.36.0 to 3.37.0
- update jeap-spring-boot-db-migration-starter from 19.34.0 to 19.35.0
- update jeap-opensearch-index-type from 1.31.0 to 1.32.0
- update jeap-spring-modulith-error-handling-starter from 1.2.1 to 1.3.0
- update jeap-spring-boot-config-aws-starter from 19.36.0 to 19.37.0
- update jeap-db-schema-publisher from 3.35.0 to 3.36.0
- update jeap-spring-boot-jwe-starter from 1.29.0 to 1.30.0
- update jeap-spring-boot-starters from 24.28.0 to 24.29.0
- update jeap-open-api-publisher from 7.27.0 to 7.28.0
- update jeap-spring-boot-security-client-starter from 24.28.0 to 24.29.0
- update jeap-opensearch-searchitem-api from 2.26.0 to 2.27.0
- update jeap-starter from 24.28.0 to 24.29.0
- update jeap-crypto from 10.26.0 to 10.27.0
- update jeap-spring-boot-vault-starter from 24.28.0 to 24.29.0
- update jeap-messaging from 18.9.0 to 18.10.0
- update jeap-server-sent-events from 12.26.2 to 12.27.0
- update jeap-messaging-outbox from 17.26.0 to 17.27.0
- update jeap-reaction-observer from 10.26.0 to 10.27.0
- update jeap-messaging-sequential-inbox from 20.26.0 to 20.27.0
- update jeap-spring-boot-security-starter from 24.28.0 to 24.29.0
- update jeap-audit from 10.24.0 to 10.25.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.11.0 to 3.12.0
- update jeap-opensearch-client-starter from 2.27.0 to 2.28.0

## [40.9.2] - 2026-09-04
### Changed
- update jeap-spring-modulith-error-handling-starter from 1.2.0 to 1.2.1
- Replace the mocked tests of the starter with integration tests that run a real Spring Modulith application,
  with asynchronous and synchronous persistent listeners, PostgreSQL created from the reference DDL, the transactional
  outbox, and Kafka.
- Support asynchronous `@ApplicationModuleListener` and synchronous `@TransactionalEventListener(AFTER_COMMIT)`
  publications, and document that `max-completion-attempts` includes the first invocation of the listener.
- Make the initial delay of retry and reconciliation jobs configurable.
- Announce a new release to the jEAP parent dependency update job, so the managed version of this starter is
  updated automatically.

## [40.9.1] - 2026-09-04
### Changed
- update jeap-server-sent-events from 12.26.0 to 12.26.1
- Consume SSE notification commands from all Kafka partitions, including partitions added at runtime, without creating
  consumer groups or committing offsets.
- update jeap-server-sent-events from 12.26.1 to 12.26.2
- Improve null safety and concurrency handling in the groupless SSE Kafka consumers.

## [40.9.0] - 2026-09-03
### Changed
- update jeap-spring-boot-starters from 24.27.0 to 24.28.0
- Error responses from paths handled by `jeap-spring-boot-web-config-starter` now use
  `Cache-Control: no-store` instead of inheriting long-lived caching based on the request suffix.
  Cacheable responses now also emit standards-compliant HTTP dates in the `Expires` header.
- Resolve the built-in introspection conditions' fallback with `BindResult.orElseGet` instead of `orElse` so that the
  unboxed result is non-null by contract, addressing a SonarQube null-pointer finding. No behavior change.
- update jeap-open-api-publisher from 7.26.0 to 7.27.0
- update jeap-spring-boot-security-client-starter from 24.27.0 to 24.28.0
- update jeap-opensearch-searchitem-api from 2.25.0 to 2.26.0
- update jeap-starter from 24.27.0 to 24.28.0
- update jeap-opensearch-client-starter from 2.26.0 to 2.27.0
- update jeap-crypto from 10.25.0 to 10.26.0
- update jeap-spring-boot-vault-starter from 24.27.0 to 24.28.0
- update jeap-messaging from 18.8.0 to 18.9.0
- update jeap-messaging-outbox from 17.25.0 to 17.26.0
- update jeap-server-sent-events from 12.25.0 to 12.26.0
- update jeap-reaction-observer from 10.25.0 to 10.26.0
- update jeap-messaging-sequential-inbox from 20.25.0 to 20.26.0
- update jeap-spring-boot-security-starter from 24.27.0 to 24.28.0
- update jeap-audit from 10.23.0 to 10.24.0

## [40.8.0] - 2026-09-03

### Changed
- Update parent from 9.2.1 to 9.2.2
- update jeap-spring-boot-tls-starter from 19.33.0 to 19.34.0
- update jeap-spring-boot-db-migration-starter from 19.33.0 to 19.34.0
- update jeap-spring-boot-config-aws-starter from 19.35.0 to 19.36.0
- update jeap-opensearch-index-type from 1.30.0 to 1.31.0
- update jeap-spring-boot-roles-anywhere-starter from 3.35.0 to 3.36.0
- update jeap-db-schema-publisher from 3.34.0 to 3.35.0
- update jeap-spring-boot-jwe-starter from 1.28.0 to 1.29.0
- update jeap-spring-boot-starters from 24.26.0 to 24.27.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.10.0 to 3.11.0
- update jeap-open-api-publisher from 7.25.0 to 7.26.0
- update jeap-spring-boot-security-client-starter from 24.26.0 to 24.27.0
- update jeap-opensearch-searchitem-api from 2.24.0 to 2.25.0
- update jeap-starter from 24.26.0 to 24.27.0
- update jeap-crypto from 10.24.0 to 10.25.0
- update jeap-spring-boot-vault-starter from 24.26.0 to 24.27.0
- update jeap-opensearch-client-starter from 2.25.0 to 2.26.0
- update jeap-messaging from 18.7.0 to 18.8.0
- update jeap-messaging-outbox from 17.24.0 to 17.25.0
- update jeap-server-sent-events from 12.24.0 to 12.25.0
- update jeap-messaging-sequential-inbox from 20.24.0 to 20.25.0
- update jeap-spring-boot-security-starter from 24.26.0 to 24.27.0
- update jeap-reaction-observer from 10.24.0 to 10.25.0
- update jeap-audit from 10.22.0 to 10.23.0

## [40.7.0] - 2026-09-02

### Changed
- Update parent from 9.2.0 to 9.2.1
- update jeap-opensearch-index-type from 1.29.0 to 1.30.0
- update jeap-db-schema-publisher from 3.33.0 to 3.34.0
- update jeap-spring-boot-roles-anywhere-starter from 3.34.0 to 3.35.0
- update jeap-spring-boot-tls-starter from 19.32.0 to 19.33.0
- update jeap-spring-boot-db-migration-starter from 19.32.0 to 19.33.0
- update jeap-spring-boot-config-aws-starter from 19.34.0 to 19.35.0
- update jeap-spring-boot-jwe-starter from 1.27.0 to 1.28.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.9.0 to 3.10.0
- update jeap-spring-boot-starters from 24.24.0 to 24.25.0
- update jeap-open-api-publisher from 7.23.0 to 7.24.0
- update jeap-spring-boot-security-client-starter from 24.24.0 to 24.25.0
- update jeap-opensearch-searchitem-api from 2.22.0 to 2.23.0
- update jeap-starter from 24.24.0 to 24.25.0
- update jeap-opensearch-client-starter from 2.23.0 to 2.24.0
- update jeap-crypto from 10.22.0 to 10.23.0
- update jeap-spring-boot-vault-starter from 24.24.0 to 24.25.0
- update jeap-messaging from 18.5.0 to 18.6.0
- update jeap-messaging-outbox from 17.22.0 to 17.23.0
- update jeap-server-sent-events from 12.22.0 to 12.23.0
- update jeap-reaction-observer from 10.22.0 to 10.23.0
- update jeap-messaging-sequential-inbox from 20.22.0 to 20.23.0
- update jeap-spring-boot-security-starter from 24.24.0 to 24.25.0
- update jeap-audit from 10.20.0 to 10.21.0
- update jeap-spring-boot-starters from 24.25.0 to 24.26.0
- `jeap.security.oauth2.resourceserver.strict-audience-validation` (`off`/`on`/`warn`, default `off`): with `on`,
  access tokens in the USER and SYS contexts without an `aud` claim are rejected instead of being treated as valid for
  every resource; `warn` keeps accepting them but logs a warning identifying the token as a migration aid. Tokens in the
  B2B context remain unchecked. `on` will become the default in a future release.
- `JwsBuilder.withEmptyAudience()` (security test support): mints a token with an explicitly empty `aud` claim
  (`"aud": []`), which Nimbus' `JWTClaimsSet` cannot express, to test how a resource server treats such tokens.
- Introspection mode `CUSTOM` now actually uses the `JeapJwtIntrospectionCondition` bean provided by the application:
  the built-in condition previously did not back off because it checked a wrong property key. A custom condition bean
  combined with any other introspection mode now fails the application startup with a descriptive error, as such a bean
  would not be used.
- `jeap.security.oauth2.resourceserver.b2b-gateway.jwks-connect-timeout-in-millis` and
  `...b2b-gateway.jwks-read-timeout-in-millis` are now applied when fetching the B2B gateway's JWKS. They were
  accepted but silently ignored, the defaults of 15000 ms being used instead.
- The token introspection client id (`...introspection.client-id`) is now optional: if not configured, the resource id
  (`resource-id`, defaulting to `spring.application.name`) is used, as Keycloak requires the introspection client id to
  be identical to the resource id.
- update jeap-open-api-publisher from 7.24.0 to 7.25.0
- update jeap-spring-boot-security-client-starter from 24.25.0 to 24.26.0
- update jeap-opensearch-searchitem-api from 2.23.0 to 2.24.0
- update jeap-starter from 24.25.0 to 24.26.0
- update jeap-opensearch-client-starter from 2.24.0 to 2.25.0
- update jeap-crypto from 10.23.0 to 10.24.0
- update jeap-spring-boot-vault-starter from 24.25.0 to 24.26.0
- update jeap-messaging from 18.6.0 to 18.7.0
- update jeap-messaging-outbox from 17.23.0 to 17.24.0
- update jeap-reaction-observer from 10.23.0 to 10.24.0
- update jeap-server-sent-events from 12.23.0 to 12.24.0
- update jeap-messaging-sequential-inbox from 20.23.0 to 20.24.0
- update jeap-spring-boot-security-starter from 24.25.0 to 24.26.0
- update jeap-audit from 10.21.0 to 10.22.0

## [40.6.0] - 2026-09-01

### Added
- Manage jeap-spring-modulith-error-handling-starter 1.0.0.

## [40.5.1] - 2026-08-29

### Changed
- Update parent from 9.1.0 to 9.2.0
- update jeap-opensearch-client-starter from 2.22.0 to 2.22.1
- Exclude both AWS SDK Apache HTTP clients when using the URL connection client.
- update jeap-spring-boot-starters from 24.23.0 to 24.23.1
- update jeap-spring-boot-roles-anywhere-starter from 3.33.0 to 3.33.1
- update jeap-open-api-publisher from 7.22.0 to 7.22.1
- update jeap-spring-boot-security-client-starter from 24.23.0 to 24.23.1
- update jeap-opensearch-searchitem-api from 2.21.0 to 2.21.1
- update jeap-starter from 24.23.0 to 24.23.1
- update jeap-opensearch-client-starter from 2.22.1 to 2.22.2
- update jeap-crypto from 10.21.0 to 10.21.1
- update jeap-spring-boot-vault-starter from 24.23.0 to 24.23.1
- update jeap-messaging from 18.4.0 to 18.4.1
- update jeap-messaging from 18.4.1 to 18.4.2
- update jeap-messaging-outbox from 17.21.0 to 17.21.1
- update jeap-reaction-observer from 10.21.0 to 10.21.1
- update jeap-messaging-sequential-inbox from 20.21.0 to 20.21.1
- update jeap-spring-boot-security-starter from 24.23.0 to 24.23.1
- update jeap-messaging-outbox from 17.21.1 to 17.21.2
- update jeap-audit from 10.19.0 to 10.19.1
- update jeap-messaging-sequential-inbox from 20.21.1 to 20.21.2
- update jeap-crypto from 10.21.1 to 10.21.2
- update jeap-audit from 10.19.1 to 10.19.2
- update jeap-messaging from 18.4.2 to 18.4.3
- update jeap-messaging-outbox from 17.21.2 to 17.21.3
- update jeap-reaction-observer from 10.21.1 to 10.21.3
- update jeap-messaging-sequential-inbox from 20.21.2 to 20.21.3
- update jeap-audit from 10.19.2 to 10.19.3
- update jeap-spring-boot-tls-starter from 19.31.0 to 19.32.0
- update jeap-spring-boot-db-migration-starter from 19.31.0 to 19.32.0
- update jeap-opensearch-index-type from 1.28.0 to 1.29.0
- update jeap-db-schema-publisher from 3.32.0 to 3.33.0
- update jeap-spring-boot-roles-anywhere-starter from 3.33.1 to 3.34.0
- update jeap-spring-boot-config-aws-starter from 19.33.0 to 19.34.0
- update jeap-spring-boot-jwe-starter from 1.26.0 to 1.27.0
- update jeap-spring-boot-starters from 24.23.1 to 24.24.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.8.0 to 3.9.0
- update jeap-open-api-publisher from 7.22.1 to 7.23.0
- update jeap-spring-boot-security-client-starter from 24.23.1 to 24.24.0
- update jeap-opensearch-searchitem-api from 2.21.1 to 2.22.0
- update jeap-starter from 24.23.1 to 24.24.0
- update jeap-opensearch-client-starter from 2.22.2 to 2.23.0
- update jeap-crypto from 10.21.2 to 10.22.0
- update jeap-spring-boot-vault-starter from 24.23.1 to 24.24.0
- update jeap-messaging from 18.4.3 to 18.5.0
- update jeap-messaging-sequential-inbox from 20.21.3 to 20.22.0
- update jeap-spring-boot-security-starter from 24.23.1 to 24.24.0
- update jeap-reaction-observer from 10.21.3 to 10.22.0
- update jeap-messaging-outbox from 17.21.3 to 17.22.0
- update jeap-server-sent-events from 12.21.0 to 12.22.0
- Update parent from 9.0.3 to 9.2.0
- update jeap-starter from 24.23.0 to 24.24.0
- update jeap-messaging from 18.4.0 to 18.5.0
- update jeap-spring-boot-roles-anywhere-starter from 3.32.0 to 3.34.0
- update jeap-crypto from 10.20.0 to 10.22.0
- update jeap-spring-boot-vault-starter from 24.22.0 to 24.24.0
- update jeap-audit from 10.19.3 to 10.20.0

## [40.5.0] - 2026-08-27

### Changed
- Update parent from 9.0.3 to 9.1.0
- update jeap-server-sent-events from 12.19.0 to 12.20.0
- Acknowledge the received commands in NotifyClientCommandConsumer
- update jeap-server-sent-events from 12.20.0 to 12.20.1
- Ignores Exception when completing the emitter after an IOException
- update jeap-spring-boot-jwe-starter from 1.25.0 to 1.26.0
- update jeap-spring-boot-starters from 24.22.0 to 24.23.0
- update jeap-opensearch-index-type from 1.27.0 to 1.28.0
- update jeap-spring-boot-roles-anywhere-starter from 3.32.0 to 3.33.0
- update jeap-db-schema-publisher from 3.31.0 to 3.32.0
- update jeap-spring-boot-config-aws-starter from 19.32.0 to 19.33.0
- update jeap-open-api-publisher from 7.21.0 to 7.22.0
- update jeap-spring-boot-security-client-starter from 24.22.0 to 24.23.0
- update jeap-opensearch-searchitem-api from 2.20.0 to 2.21.0
- update jeap-starter from 24.22.0 to 24.23.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.7.0 to 3.8.0
- update jeap-spring-boot-tls-starter from 19.30.0 to 19.31.0
- update jeap-opensearch-client-starter from 2.21.0 to 2.22.0
- update jeap-crypto from 10.20.0 to 10.21.0
- update jeap-spring-boot-vault-starter from 24.22.0 to 24.23.0
- update jeap-spring-boot-db-migration-starter from 19.30.0 to 19.31.0
- update jeap-messaging from 18.3.0 to 18.4.0
- update jeap-messaging-outbox from 17.20.0 to 17.21.0
- update jeap-reaction-observer from 10.20.0 to 10.21.0
- update jeap-messaging-sequential-inbox from 20.20.0 to 20.21.0
- update jeap-spring-boot-security-starter from 24.22.0 to 24.23.0
- update jeap-server-sent-events from 12.20.1 to 12.21.0
- update jeap-audit from 10.18.0 to 10.19.0

## [40.4.0] - 2026-08-27

### Changed
- Update parent from 9.0.1 to 9.0.3
- update jeap-db-schema-publisher from 3.29.0 to 3.31.0
- Update parent from 9.0.2 to 9.0.3
- update jeap-spring-boot-roles-anywhere-starter from 3.30.1 to 3.32.0
- update jeap-spring-boot-tls-starter from 19.28.0 to 19.30.0
- update jeap-opensearch-index-type from 1.25.0 to 1.27.0
- update jeap-spring-boot-db-migration-starter from 19.28.0 to 19.30.0
- update jeap-spring-boot-config-aws-starter from 19.30.0 to 19.32.0
- update jeap-spring-boot-jwe-starter from 1.23.0 to 1.25.0
- update jeap-spring-boot-starters from 24.20.1 to 24.22.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.6.0 to 3.7.0
- update jeap-open-api-publisher from 7.20.1 to 7.21.0
- update jeap-spring-boot-security-client-starter from 24.20.1 to 24.22.0
- update jeap-opensearch-searchitem-api from 2.19.1 to 2.20.0
- update jeap-starter from 24.20.1 to 24.22.0
- update jeap-opensearch-client-starter from 2.20.1 to 2.21.0
- update jeap-crypto from 10.19.2 to 10.20.0
- update jeap-spring-boot-vault-starter from 24.20.1 to 24.22.0
- update jeap-messaging from 18.2.2 to 18.3.0
- update jeap-server-sent-events from 12.18.2 to 12.19.0
- update jeap-messaging-outbox from 17.19.1 to 17.20.0
- update jeap-messaging-sequential-inbox from 20.19.1 to 20.20.0
- update jeap-spring-boot-security-starter from 24.20.1 to 24.22.0
- update jeap-reaction-observer from 10.19.1 to 10.20.0
- update jeap-audit from 10.17.2 to 10.18.0

## [40.3.1] - 2026-08-27
### Changed
- update jeap-spring-boot-roles-anywhere-starter from 3.30.0 to 3.30.1
- Exclude the AWS SDK Apache 5 HTTP client when using the URL connection client.
- update jeap-messaging from 18.2.1 to 18.2.2
- update jeap-messaging-outbox from 17.19.0 to 17.19.1
- update jeap-server-sent-events from 12.18.1 to 12.18.2
- update jeap-messaging-sequential-inbox from 20.19.0 to 20.19.1
- update jeap-reaction-observer from 10.19.0 to 10.19.1
- update jeap-audit from 10.17.1 to 10.17.2

## [40.3.0] - 2026-08-26
### Changed
- update jeap-spring-boot-config-aws-starter from 19.29.0 to 19.30.0
- Replace the starter-owned Jackson 2 dependency and APIs with Jackson 3
- Exclude the AWS SDK Apache 5 HTTP client
- update jeap-spring-boot-starters from 24.20.0 to 24.20.1
- Exclude the AWS SDK Apache 5 HTTP client when using the URL connection client.
- update jeap-open-api-publisher from 7.20.0 to 7.20.1
- update jeap-spring-boot-security-client-starter from 24.20.0 to 24.20.1
- update jeap-opensearch-searchitem-api from 2.19.0 to 2.19.1
- update jeap-starter from 24.20.0 to 24.20.1
- update jeap-opensearch-client-starter from 2.20.0 to 2.20.1
- update jeap-crypto from 10.19.0 to 10.19.1
- update jeap-spring-boot-vault-starter from 24.20.0 to 24.20.1
- update jeap-crypto from 10.19.1 to 10.19.2
- Migrate jEAP-owned JSON databinding to Jackson 3 and remove the unused AWS SDK v1 Glue dependency.
- update jeap-messaging from 18.2.0 to 18.2.1
- update jeap-crypto from 10.19.0 to 10.19.2
- update jeap-server-sent-events from 12.18.0 to 12.18.1
- update jeap-messaging-outbox from 17.18.0 to 17.19.0
- update jeap-reaction-observer from 10.18.0 to 10.19.0
- update jeap-audit from 10.17.0 to 10.17.1
- update jeap-messaging-sequential-inbox from 20.18.0 to 20.19.0
- Migrate jEAP-owned Jackson usage from Jackson 2 to Jackson 3

## [40.2.0] - 2026-08-25
### Changed
- update jeap-opensearch-client-starter from 2.19.0 to 2.20.0
- Exclude the optional Jackson 2 core and databind dependencies from the OpenSearch Java client.

## [40.1.0] - 2026-08-22

### Changed
- Update parent from 9.0.0 to 9.0.1
- update jeap-spring-boot-tls-starter from 19.27.0 to 19.28.0
- update jeap-opensearch-index-type from 1.24.0 to 1.25.0
- update jeap-db-schema-publisher from 3.28.0 to 3.29.0
- update jeap-spring-boot-roles-anywhere-starter from 3.29.0 to 3.30.0
- update jeap-spring-boot-db-migration-starter from 19.27.0 to 19.28.0
- update jeap-spring-boot-config-aws-starter from 19.28.0 to 19.29.0
- update jeap-spring-boot-jwe-starter from 1.22.0 to 1.23.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.5.0 to 3.6.0
- update jeap-spring-boot-starters from 24.19.0 to 24.20.0
- update jeap-open-api-publisher from 7.19.0 to 7.20.0
- update jeap-spring-boot-security-client-starter from 24.19.0 to 24.20.0
- update jeap-opensearch-searchitem-api from 2.18.0 to 2.19.0
- update jeap-starter from 24.19.0 to 24.20.0
- update jeap-opensearch-client-starter from 2.18.0 to 2.19.0
- update jeap-crypto from 10.18.0 to 10.19.0
- update jeap-spring-boot-vault-starter from 24.19.0 to 24.20.0
- update jeap-messaging from 18.0.0 to 18.1.0
- update jeap-server-sent-events from 12.17.0 to 12.18.0
- update jeap-messaging-outbox from 17.17.0 to 17.18.0
- update jeap-reaction-observer from 10.17.0 to 10.18.0
- update jeap-messaging-sequential-inbox from 20.17.0 to 20.18.0
- update jeap-spring-boot-security-starter from 24.19.0 to 24.20.0
- update jeap-audit from 10.16.0 to 10.17.0

## [40.0.0] - 2026-08-20

### Changed
- update jeap-spring-boot-starters from 24.18.0 to 24.19.0
    - Fix failing token introspection when a client id contains colons by URL-encoding the client id and secret before
      using them as basic auth credentials (see RFC 6749).
- update jeap-messaging from 17.16.0 to 18.0.0
- Update parent from 8.13.0 to 9.0.0, which updates Avro from 1.12.1 to 1.12.2
    - Breaking test change: Major release because this parent updates jeap-messaging from 17.16.0 to 18.0.0, which
      introduces the Avro class whitelist. Tests without a Spring context that build, serialize or deserialize a
      generated Avro message have to install the whitelist themselves, see the notes below.
- Avro 1.12.2 only resolves classes from a schema when they are trusted, so jEAP Messaging installs an Avro
  `ClassSecurityValidator` whitelist. Trusted are the Avro generated types in `ch.admin.bit.jeap` and - as long as
  nothing is configured - in `ch.admin`, the common JDK collection and value types (`UUID`, `java.time`, the legacy
  `java.util.Date` / `java.sql` date types) that a schema can reference via `java-class` / `java-key-class`, and
  whatever `jeap.messaging.avro.trusted-packages` / `jeap.messaging.avro.trusted-classes` name - those regardless of
  whether the class is Avro generated. Being an Avro generated type narrows the built-in packages, it never trusts a
  class on its own.
- Tests without a Spring context have to install the avro class whitelist themselves. A plain unit test that builds,
  serializes or deserializes a generated Avro message now fails with `SecurityException: Forbidden ...` unless it
  installs the whitelist first:
  ```java
  @BeforeAll
  static void installAvroClassWhitelist() {
      AvroClassSecurity.installDefaultIfMissing();
  }
  ```

## [39.5.0] - 2026-08-19

### Changed
- Update parent from 8.12.1 to 8.13.0
- update jeap-spring-boot-tls-starter from 19.25.0 to 19.26.0
- update jeap-spring-boot-db-migration-starter from 19.25.0 to 19.26.0
- update jeap-spring-boot-config-aws-starter from 19.26.0 to 19.27.0
- update jeap-spring-boot-roles-anywhere-starter from 3.27.0 to 3.28.0
- update jeap-opensearch-index-type from 1.22.0 to 1.23.0
- update jeap-db-schema-publisher from 3.26.0 to 3.27.0
- update jeap-spring-boot-jwe-starter from 1.20.0 to 1.21.0
- update jeap-spring-boot-starters from 24.17.0 to 24.18.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.3.0 to 3.4.0
- update jeap-open-api-publisher from 7.17.0 to 7.18.0
- update jeap-spring-boot-security-client-starter from 24.17.0 to 24.18.0
- update jeap-opensearch-searchitem-api from 2.16.0 to 2.17.0
- update jeap-starter from 24.17.0 to 24.18.0
- update jeap-opensearch-client-starter from 2.16.0 to 2.17.0
- update jeap-crypto from 10.16.0 to 10.17.0
- update jeap-spring-boot-vault-starter from 24.17.0 to 24.18.0
- update jeap-messaging from 17.15.0 to 17.16.0
- update jeap-messaging-outbox from 17.15.0 to 17.16.0
- update jeap-server-sent-events from 12.15.0 to 12.16.0
- update jeap-reaction-observer from 10.15.0 to 10.16.0
- update jeap-messaging-sequential-inbox from 20.15.0 to 20.16.0
- update jeap-spring-boot-security-starter from 24.17.0 to 24.18.0
- update jeap-audit from 10.14.0 to 10.15.0

## [39.4.0] - 2026-08-19

### Changed
- Update parent from 8.12.0 to 8.12.1
- update jeap-spring-boot-tls-starter from 19.24.0 to 19.25.0
- update jeap-spring-boot-db-migration-starter from 19.24.0 to 19.25.0
- update jeap-opensearch-index-type from 1.21.0 to 1.22.0
- update jeap-spring-boot-config-aws-starter from 19.25.0 to 19.26.0
- update jeap-spring-boot-roles-anywhere-starter from 3.26.0 to 3.27.0
- update jeap-db-schema-publisher from 3.25.1 to 3.26.0
- update jeap-spring-boot-jwe-starter from 1.19.0 to 1.20.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.2.0 to 3.3.0
- update jeap-spring-boot-starters from 24.16.0 to 24.17.0
- update jeap-open-api-publisher from 7.16.0 to 7.17.0
- update jeap-spring-boot-security-client-starter from 24.16.0 to 24.17.0
- update jeap-opensearch-searchitem-api from 2.15.0 to 2.16.0
- update jeap-starter from 24.16.0 to 24.17.0
- update jeap-opensearch-client-starter from 2.15.0 to 2.16.0
- update jeap-crypto from 10.15.0 to 10.16.0
- update jeap-spring-boot-vault-starter from 24.16.0 to 24.17.0
- update jeap-messaging from 17.14.0 to 17.15.0
- update jeap-server-sent-events from 12.14.0 to 12.15.0
- update jeap-messaging-outbox from 17.14.0 to 17.15.0
- update jeap-reaction-observer from 10.14.0 to 10.15.0
- update jeap-messaging-sequential-inbox from 20.14.0 to 20.15.0
- update jeap-spring-boot-security-starter from 24.16.0 to 24.17.0
- update jeap-audit from 10.13.0 to 10.14.0

## [39.3.0] - 2026-08-18
### Changed
- update jeap-spring-boot-jwe-starter from 1.18.0 to 1.19.0
- Publish the master switch `jeap.jwe.enabled` as `enabled` in the protocol metadata, and keep the
  metadata endpoint answering while JWE is disabled, so clients can follow the switch instead of
  carrying their own build-time copy of it. Turn off with `jeap.jwe.metadata.publish-when-disabled=false`.
- The well-known security chain is now contributed whenever the metadata endpoint exists (previously
  only while `jeap.jwe.enabled=true`), so a disabled service does not answer discovery with `401`.
  While disabled it permits only the metadata path — there is no JWKS endpoint.
- **Services running with `jeap.jwe.enabled=false` change behaviour on this upgrade.** They now serve
  a public, read-only endpoint at `jeap.jwe.metadata.path` (payload: `{"enabled": false}`, no key
  material) and, with Spring Security on the classpath, contribute the well-known `SecurityFilterChain`
  at order `-100`. As documented for that chain, contributing one makes Spring Boot's auto-generated
  default security chain back off in applications that rely on it. Set
  `jeap.jwe.metadata.publish-when-disabled=false` to keep the previous behaviour — no endpoint, no chain.
- `JweConfigurationMetadata` is a public record and its canonical constructor gained a leading
  `boolean enabled`, so code constructing or deconstructing it does not compile against this version
  unchanged. On the wire the field is purely additive; a client deserializing the document into its own
  DTO with `FAIL_ON_UNKNOWN_PROPERTIES` enabled has to accept it.

## [39.2.1] - 2026-08-18
### Changed
- update jeap-db-schema-publisher from 3.25.0 to 3.25.1
- Publish the database schema explicitly as `application/json`. A `HttpMessageConverter` bean registered by the
  application was added ahead of the default converters and could write the request in another format (e.g. YAML),
  which archrepo rejected with HTTP 415.

## [39.2.0] - 2026-08-18

### Changed
- Update parent from 8.11.0 to 8.12.0
- Manage Sonar Plugin Version in parent to make sure builds use a defined and up-to-date version

## [39.1.0] - 2026-08-17

### Changed
- Update parent from 8.10.0 to 8.11.0
- update jeap-spring-boot-tls-starter from 19.22.0 to 19.23.0
- update jeap-opensearch-index-type from 1.19.0 to 1.20.0
- update jeap-db-schema-publisher from 3.23.0 to 3.24.0
- update jeap-spring-boot-roles-anywhere-starter from 3.24.0 to 3.25.0
- update jeap-spring-boot-db-migration-starter from 19.22.0 to 19.23.0
- update jeap-spring-boot-config-aws-starter from 19.23.0 to 19.24.0
- update jeap-spring-boot-jwe-starter from 1.16.0 to 1.17.0
- update jeap-opensearch-index-type-registry-maven-plugin from 3.0.1 to 3.1.0
- update jeap-spring-boot-starters from 24.14.0 to 24.15.0
- update jeap-open-api-publisher from 7.14.0 to 7.15.0
- update jeap-spring-boot-security-client-starter from 24.14.0 to 24.15.0
- update jeap-opensearch-searchitem-api from 2.13.0 to 2.14.0
- update jeap-starter from 24.14.0 to 24.15.0
- update jeap-crypto from 10.13.0 to 10.14.0
- update jeap-spring-boot-vault-starter from 24.14.0 to 24.15.0
- update jeap-messaging from 17.12.0 to 17.13.0
- update jeap-server-sent-events from 12.12.0 to 12.13.0
- update jeap-messaging-outbox from 17.12.0 to 17.13.0
- update jeap-reaction-observer from 10.12.0 to 10.13.0
- update jeap-messaging-sequential-inbox from 20.12.0 to 20.13.0
- update jeap-spring-boot-security-starter from 24.14.0 to 24.15.0
- update jeap-audit from 10.11.0 to 10.12.0
- update jeap-opensearch-client-starter from 2.13.1 to 2.14.0

## [39.0.1] - 2026-08-14
### Changed
- update jeap-opensearch-index-type-registry-maven-plugin from 3.0.0 to 3.0.1
- `deploy-index-type-artifacts`: skip internal deployment of release artifacts that already exist instead of partially uploading files before an immutable repository rejects the existing POM.

## [39.0.0] - 2026-08-13
### Changed
- update jeap-opensearch-index-type-registry-maven-plugin from 2.7.0 to 3.0.0
- `registry`: support `mappings._meta.jeap.collection_fields` for generating scalar and object fields as `List<T>`, including fields at arbitrary nesting depth.
- `registry`: validate collection field paths and reject generated API changes between minor mapping versions.
- `registry`: require `nested` fields to be declared in `collection_fields` to generate `List<T>`.
- `registry`: warn when structured `object` fields are declared as collections and report reordered field positions.

## [38.6.1] - 2026-08-13
### Changed
- update jeap-opensearch-client-starter from 2.13.0 to 2.13.1
- Normalize configured OpenSearch URIs and pass the scheme-less host expected by the AWS transport.

## [38.6.0] - 2026-08-13

### Changed
- Update parent from 8.9.1 to 8.10.0
- update jeap-opensearch-index-type from 1.18.0 to 1.19.0
- update jeap-spring-boot-tls-starter from 19.21.0 to 19.22.0
- update jeap-spring-boot-roles-anywhere-starter from 3.23.0 to 3.24.0
- update jeap-db-schema-publisher from 3.22.0 to 3.23.0
- update jeap-spring-boot-db-migration-starter from 19.21.0 to 19.22.0
- update jeap-spring-boot-config-aws-starter from 19.22.0 to 19.23.0
- update jeap-spring-boot-jwe-starter from 1.15.0 to 1.16.0
- update jeap-opensearch-index-type-registry-maven-plugin from 2.6.0 to 2.7.0
- update jeap-spring-boot-starters from 24.12.0 to 24.14.0
- update jeap-open-api-publisher from 7.13.0 to 7.14.0
- update jeap-spring-boot-security-client-starter from 24.12.0 to 24.14.0
- update jeap-opensearch-searchitem-api from 2.12.0 to 2.13.0
- update jeap-starter from 24.12.0 to 24.14.0
- update jeap-crypto from 10.12.0 to 10.13.0
- update jeap-spring-boot-vault-starter from 24.12.0 to 24.14.0
- update jeap-messaging from 17.11.0 to 17.12.0
- update jeap-server-sent-events from 12.11.0 to 12.12.0
- update jeap-messaging-outbox from 17.11.0 to 17.12.0
- update jeap-messaging-sequential-inbox from 20.11.0 to 20.12.0
- update jeap-spring-boot-security-starter from 24.12.0 to 24.14.0
- update jeap-reaction-observer from 10.11.0 to 10.12.0
- update jeap-audit from 10.10.0 to 10.11.0
- update jeap-opensearch-client-starter from 2.12.0 to 2.13.0

## [38.5.0] - 2026-08-12

### Changed
- Update parent from 8.8.0 to 8.9.1
- update jeap-spring-boot-starters from 24.11.0 to 24.12.0
- update jeap-db-schema-publisher from 3.21.0 to 3.22.0
- update jeap-spring-boot-roles-anywhere-starter from 3.22.0 to 3.23.0
- update jeap-opensearch-index-type from 1.17.0 to 1.18.0
- update jeap-spring-boot-db-migration-starter from 19.20.0 to 19.21.0
- update jeap-spring-boot-jwe-starter from 1.14.0 to 1.15.0
- update jeap-open-api-publisher from 7.12.0 to 7.13.0
- update jeap-spring-boot-security-client-starter from 24.11.0 to 24.12.0
- update jeap-opensearch-searchitem-api from 2.11.0 to 2.12.0
- update jeap-starter from 24.11.0 to 24.12.0
- update jeap-crypto from 10.11.0 to 10.12.0
- update jeap-spring-boot-vault-starter from 24.11.0 to 24.12.0
- update jeap-opensearch-index-type-registry-maven-plugin from 2.5.0 to 2.6.0
- update jeap-spring-boot-tls-starter from 19.20.0 to 19.21.0
- update jeap-spring-boot-config-aws-starter from 19.21.0 to 19.22.0
- update jeap-opensearch-client-starter from 2.11.0 to 2.12.0
- update jeap-messaging from 17.10.0 to 17.11.0
- update jeap-messaging-outbox from 17.10.0 to 17.11.0
- update jeap-reaction-observer from 10.10.0 to 10.11.0
- update jeap-messaging-sequential-inbox from 20.10.0 to 20.11.0
- update jeap-spring-boot-security-starter from 24.11.0 to 24.12.0
- update jeap-server-sent-events from 12.10.0 to 12.11.0
- update jeap-audit from 10.9.0 to 10.10.0

## [38.4.0] - 2026-08-11

### Changed
- Update parent from 8.7.1 to 8.8.0
- update jeap-spring-boot-tls-starter from 19.19.0 to 19.20.0
- update jeap-spring-boot-roles-anywhere-starter from 3.21.0 to 3.22.0
- update jeap-spring-boot-db-migration-starter from 19.19.0 to 19.20.0
- update jeap-spring-boot-config-aws-starter from 19.20.0 to 19.21.0
- update jeap-opensearch-index-type from 1.16.0 to 1.17.0
- update jeap-db-schema-publisher from 3.20.0 to 3.21.0
- update jeap-spring-boot-jwe-starter from 1.13.0 to 1.14.0
- update jeap-opensearch-index-type-registry-maven-plugin from 2.4.0 to 2.5.0
- update jeap-spring-boot-starters from 24.10.0 to 24.11.0
- update jeap-open-api-publisher from 7.11.0 to 7.12.0
- update jeap-spring-boot-security-client-starter from 24.10.0 to 24.11.0
- update jeap-opensearch-searchitem-api from 2.10.0 to 2.11.0
- update jeap-starter from 24.10.0 to 24.11.0
- update jeap-opensearch-client-starter from 2.10.0 to 2.11.0
- update jeap-crypto from 10.10.0 to 10.11.0
- update jeap-spring-boot-vault-starter from 24.10.0 to 24.11.0
- update jeap-messaging from 17.9.0 to 17.10.0
- update jeap-server-sent-events from 12.9.0 to 12.10.0
- update jeap-messaging-outbox from 17.9.0 to 17.10.0
- update jeap-reaction-observer from 10.9.0 to 10.10.0
- update jeap-messaging-sequential-inbox from 20.9.0 to 20.10.0
- update jeap-spring-boot-security-starter from 24.10.0 to 24.11.0
- update jeap-audit from 10.8.0 to 10.9.0

## [38.3.0] - 2026-08-10

### Changed
- Update parent from 8.7.0 to 8.7.1
- update jeap-spring-boot-jwe-starter from 1.12.0 to 1.13.0
- update jeap-db-schema-publisher from 3.19.0 to 3.20.0
- update jeap-spring-boot-roles-anywhere-starter from 3.20.0 to 3.21.0
- update jeap-spring-boot-starters from 24.9.0 to 24.10.0
- update aws-advanced-jdbc-wrapper from 4.0.1 to 4.3.0
- update springdoc-openapi from 3.0.3 to 3.1.0
- update jeap-spring-boot-tls-starter from 19.18.0 to 19.19.0
- update jeap-open-api-publisher from 7.10.0 to 7.11.0
- update jeap-spring-boot-security-client-starter from 24.9.0 to 24.10.0
- update jeap-crypto from 10.9.0 to 10.10.0
- update testcontainers-floci from 2.11.0 to 2.13.0
- update jeap-spring-boot-vault-starter from 24.9.0 to 24.10.0
- update jeap-spring-boot-config-aws-starter from 19.19.0 to 19.20.0
- update jeap-spring-boot-db-migration-starter from 19.18.0 to 19.19.0
- update jeap-opensearch-index-type from 1.15.0 to 1.16.0
- update jeap-opensearch-searchitem-api from 2.9.0 to 2.10.0
- update jeap-starter from 24.9.0 to 24.10.0
- update jeap-opensearch-index-type-registry-maven-plugin from 2.3.0 to 2.4.0
- update maven-plugin-testing-harness from 3.5.0 to 3.5.1
- update org.eclipse.jgit from 7.3.0.202506031305-r to 7.7.1.202607240634-r
- update json-schema-validator from 3.0.3 to 3.0.6
- update jeap-opensearch-client-starter from 2.9.0 to 2.10.0
- update opensearch-testcontainers from 2.1.3 to 4.1.0
- update jeap-messaging from 17.8.0 to 17.9.0
- update avro-serializer from 8.2.1 to 8.3.1
- update org.eclipse.jgit from 7.6.0.202603022253-r to 7.7.1.202607240634-r
- update jeap-server-sent-events from 12.8.0 to 12.9.0
- update jeap-messaging-outbox from 17.8.0 to 17.9.0
- update jeap-reaction-observer from 10.8.0 to 10.9.0
- update jeap-messaging-sequential-inbox from 20.8.0 to 20.9.0
- update jeap-spring-boot-security-starter from 24.9.0 to 24.10.0
- update jeap-audit from 10.7.0 to 10.8.0

## [38.2.0] - 2026-08-08

### Changed
- Update parent from 8.6.1 to 8.7.0
- update jeap-spring-boot-tls-starter from 19.16.0 to 19.18.0
- update jeap-spring-boot-config-aws-starter from 19.17.0 to 19.19.0
- update jeap-opensearch-index-type from 1.14.0 to 1.15.0
- update jeap-spring-boot-roles-anywhere-starter from 3.19.0 to 3.20.0
- update jeap-db-schema-publisher from 3.17.0 to 3.19.0
- update jeap-spring-boot-jwe-starter from 1.11.0 to 1.12.0
- update jeap-opensearch-index-type-registry-maven-plugin from 2.2.0 to 2.3.0
- update jeap-spring-boot-starters from 24.8.0 to 24.9.0
- update jeap-open-api-publisher from 7.9.0 to 7.10.0
- update jeap-spring-boot-security-client-starter from 24.8.0 to 24.9.0
- update jeap-opensearch-searchitem-api from 2.8.0 to 2.9.0
- update jeap-starter from 24.8.0 to 24.9.0
- update jeap-opensearch-client-starter from 2.8.0 to 2.9.0
- update jeap-crypto from 10.8.0 to 10.9.0
- update jeap-spring-boot-vault-starter from 24.8.0 to 24.9.0
- update jeap-messaging from 17.7.0 to 17.8.0
- update jeap-server-sent-events from 12.7.0 to 12.8.0
- update jeap-messaging-outbox from 17.7.0 to 17.8.0
- update jeap-reaction-observer from 10.7.0 to 10.8.0
- update jeap-messaging-sequential-inbox from 20.7.0 to 20.8.0
- update jeap-spring-boot-security-starter from 24.8.0 to 24.9.0
- update jeap-spring-boot-db-migration-starter from 19.16.0 to 19.18.0
- update jeap-audit from 10.6.0 to 10.7.0

## [38.1.0] - 2026-08-04

### Changed
- Replace the Jackson 2 `ObjectMapper` dependency with the Jackson 3 `JsonMapper` in jeap-spring-boot-roles-anywhere-starter

## [38.0.1] - 2026-07-30
### Changed
- update jeap-spring-boot-starters from 24.6.0 to 24.6.1
- `ReadReplicaAwareTransactionManager`: Fixed a race condition in the lazy creation of the transaction counters.
  Transactions started concurrently while the counters were being created could observe a partially initialized
  state and fail with a `NullPointerException`, e.g. when kafka messages are consumed right after startup. Both
  counters are now published together. In addition, a failure to resolve the `MeterRegistry` no longer fails the
  transaction: it is logged once, and the counters are created on a subsequent transaction.
- update jeap-open-api-publisher from 7.7.0 to 7.7.1
- update jeap-spring-boot-security-client-starter from 24.6.0 to 24.6.1
- update jeap-opensearch-searchitem-api from 2.6.0 to 2.6.1
- update jeap-starter from 24.6.0 to 24.6.1
- update jeap-opensearch-client-starter from 2.6.0 to 2.6.1
- update jeap-crypto from 10.6.0 to 10.6.1
- update jeap-spring-boot-vault-starter from 24.6.0 to 24.6.1
- update jeap-messaging from 17.4.0 to 17.4.1
- update jeap-server-sent-events from 12.4.0 to 12.4.1
- update jeap-messaging-outbox from 17.4.0 to 17.4.1
- update jeap-reaction-observer from 10.4.0 to 10.4.1
- update jeap-messaging-sequential-inbox from 20.4.0 to 20.4.1
- update jeap-spring-boot-security-starter from 24.6.0 to 24.6.1
- update jeap-audit from 10.4.0 to 10.4.1

## [38.0.0] - 2026-07-29
### Changed
- update jeap-opensearch-index-type-registry-maven-plugin from 1.14.0 to 2.0.0
- **BREAKING** `registry`: a mapping field declared `"type": "nested"` is now generated as `List<X>` instead of `X`. In OpenSearch, `nested` means *array of objects*; the generated single-valued component could not represent more than one element and made the index writer service fail with `MismatchedInputException` as soon as a producer sent the array the mapping asks for. Fields declared `"type": "object"` are unchanged. Registries using `nested` must expect the component type of those fields to change.
- `registry`: objects nested more than one level deep below `data` now get a generated record. Previously only top-level object/nested fields were declared, so a mapping such as `data.cases.control_pattern` generated a field referencing a record that was never emitted, and the generated data class failed to compile.
- `registry`: the `Instant`, `JsonNode` and `@JsonProperty` imports of the generated data class are now derived from fields at any nesting depth instead of only from top-level fields.

## [37.8.0] - 2026-07-28

### Changed
- Update parent from 8.5.5 to 8.5.6
- update jeap-spring-boot-jwe-starter from 1.8.0 to 1.9.0
- update jeap-spring-boot-starters from 24.5.0 to 24.6.0
- update jeap-open-api-publisher from 7.6.0 to 7.7.0
- update jeap-spring-boot-security-client-starter from 24.5.0 to 24.6.0
- update jeap-crypto from 10.5.0 to 10.6.0
- update jeap-spring-boot-vault-starter from 24.5.0 to 24.6.0
- update jeap-opensearch-index-type from 1.11.0 to 1.12.0
- update jeap-opensearch-index-type-registry-maven-plugin from 1.13.0 to 1.14.0
- update jeap-opensearch-searchitem-api from 2.5.0 to 2.6.0
- update jeap-starter from 24.5.0 to 24.6.0
- update jeap-opensearch-client-starter from 2.5.0 to 2.6.0
- update jeap-spring-boot-roles-anywhere-starter from 3.15.0 to 3.16.0
- update jeap-messaging from 17.3.0 to 17.4.0
- update jeap-messaging-outbox from 17.3.0 to 17.4.0
- update jeap-server-sent-events from 12.3.0 to 12.4.0
- update jeap-reaction-observer from 10.3.0 to 10.4.0
- update jeap-messaging-sequential-inbox from 20.3.0 to 20.4.0
- update jeap-spring-boot-security-starter from 24.5.0 to 24.6.0
- update jeap-audit from 10.3.0 to 10.4.0
- update jeap-db-schema-publisher from 3.15.0 to 3.16.0
- update jeap-spring-boot-tls-starter from 19.14.0 to 19.15.0
- update jeap-spring-boot-config-aws-starter from 19.15.0 to 19.16.0
- update jeap-spring-boot-db-migration-starter from 19.14.0 to 19.15.0

## [37.7.0] - 2026-07-25

### Changed
- Update parent from 8.5.4 to 8.5.5
- update jeap-spring-boot-tls-starter from 19.13.0 to 19.14.0
- update jeap-spring-boot-db-migration-starter from 19.13.0 to 19.14.0
- update jeap-spring-boot-config-aws-starter from 19.14.0 to 19.15.0
- update jeap-db-schema-publisher from 3.14.0 to 3.15.0
- update jeap-opensearch-index-type from 1.10.0 to 1.11.0
- update jeap-spring-boot-roles-anywhere-starter from 3.14.0 to 3.15.0
- update jeap-spring-boot-jwe-starter from 1.7.0 to 1.8.0
- update jeap-opensearch-index-type-registry-maven-plugin from 1.12.0 to 1.13.0
- update jeap-open-api-publisher from 7.4.0 to 7.6.0
- update jeap-spring-boot-security-client-starter from 24.3.0 to 24.5.0
- update jeap-opensearch-searchitem-api from 2.3.0 to 2.5.0
- update jeap-starter from 24.3.0 to 24.5.0
- update jeap-opensearch-client-starter from 2.3.0 to 2.5.0
- update jeap-crypto from 10.3.0 to 10.5.0
- update jeap-spring-boot-vault-starter from 24.3.0 to 24.5.0
- update jeap-messaging from 17.1.0 to 17.3.0
- update jeap-server-sent-events from 12.1.0 to 12.3.0
- update jeap-messaging-sequential-inbox from 20.1.0 to 20.3.0
- update jeap-spring-boot-security-starter from 24.3.0 to 24.5.0
- update jeap-messaging-outbox from 17.1.0 to 17.3.0
- update jeap-reaction-observer from 10.1.0 to 10.3.0
- update jeap-audit from 10.1.0 to 10.3.0
- update jeap-spring-boot-starters from 24.3.0 to 24.5.0
  - Load the existing monitoring and Actuator defaults early through
    `SpringBootActuatorEndpointActivator`, while retaining lower precedence than application
    configuration. Our working assumption is that loading these defaults later via
    `@PropertySource` allowed Spring Boot 4 to evaluate the Prometheus auto-configuration before the
    endpoint was enabled, so `/actuator/prometheus` was not registered and requests fell through to
    the application's OAuth security chain. The existing `management.endpoint.<id>.enabled`
    properties remain unchanged for backwards compatibility.

## [37.6.0] - 2026-07-24
### Changed
- update jeap-opensearch-index-type-registry-maven-plugin from 1.11.0 to 1.12.0
- `deploy-index-type-artifacts`: proxy system properties (e.g. `https.proxyHost`, `https.proxyPort`) from the outer Maven process are now forwarded to the nested per-index-type `mvn deploy` invocation, matching the convention used by `jeap-messaging-avro-maven-plugin` and `jeap-process-archive-avro-maven-plugin`. Previously, the nested invocation lost proxy configuration, which could cause connection timeouts when publishing to Maven Central through a proxy.
- `deploy-index-type-artifacts`: nested Maven invocations now also set `style.color=always` and `jansi.force=true` for colored console output, matching the convention used by `jeap-messaging-avro-maven-plugin` and `jeap-process-archive-avro-maven-plugin`.

## [37.5.0] - 2026-07-23

### Changed
- Update parent from 8.5.3 to 8.5.4
- update jeap-spring-boot-tls-starter from 19.12.0 to 19.13.0
- update jeap-spring-boot-config-aws-starter from 19.13.0 to 19.14.0
- update jeap-spring-boot-roles-anywhere-starter from 3.13.0 to 3.14.0
- update jeap-spring-boot-db-migration-starter from 19.12.0 to 19.13.0
- update jeap-db-schema-publisher from 3.13.0 to 3.14.0
- update jeap-opensearch-index-type from 1.9.0 to 1.10.0
- update jeap-spring-boot-starters from 24.2.0 to 24.3.0
- update jeap-spring-boot-jwe-starter from 1.6.0 to 1.7.0
- update jeap-opensearch-index-type-registry-maven-plugin from 1.9.0 to 1.10.0
- update jeap-open-api-publisher from 7.3.0 to 7.4.0
- update jeap-spring-boot-security-client-starter from 24.2.0 to 24.3.0
- update jeap-opensearch-searchitem-api from 2.2.0 to 2.3.0
- update jeap-starter from 24.2.0 to 24.3.0
- update jeap-opensearch-client-starter from 2.2.0 to 2.3.0
- update jeap-crypto from 10.2.0 to 10.3.0
- update jeap-spring-boot-vault-starter from 24.2.0 to 24.3.0
- update jeap-opensearch-index-type-registry-maven-plugin from 1.10.0 to 1.11.0
- `deploy-index-type-artifacts`: `mavenGlobalSettingsFile` now falls back to `settings.xml` in the project's basedir when not configured (or when the configured file does not exist), matching the convention used by `jeap-messaging-avro-maven-plugin`. Previously, if unset, no global settings file was passed to the nested Maven invocation at all.
- update jeap-messaging from 17.0.0 to 17.1.0
- update jeap-server-sent-events from 12.0.0 to 12.1.0
- update jeap-messaging-outbox from 17.0.0 to 17.1.0
- update jeap-messaging-sequential-inbox from 20.0.0 to 20.1.0
- update jeap-spring-boot-security-starter from 24.2.0 to 24.3.0
- update jeap-reaction-observer from 10.0.0 to 10.1.0
- update jeap-audit from 10.0.0 to 10.1.0

## [37.4.0] - 2026-07-23
### Changed
- update jeap-spring-boot-config-aws-starter from 19.12.0 to 19.13.0
- Using Floci as Test Container for AWS Secrets Manager in tests.
- update jeap-messaging from 16.3.0 to 17.0.0
- `silentIgnoreWithoutContract` again only suppresses the no-contract log statement: contract enforcement now always
  runs, i.e. messages without a contract are again filtered out on consumption (unless `consumeWithoutContractAllowed`
  is set) and rejected on publication (unless `publishWithoutContractAllowed` is set). The integration test exemption
  from consumer contract checks is now handled by a dedicated internal flag.
- New switch `silentIgnoreWithoutContract` on the `jeap.messaging.contract` metric
- update jeap-messaging-outbox from 16.3.0 to 17.0.0
- update jeap-server-sent-events from 11.3.0 to 12.0.0
- update jeap-messaging-sequential-inbox from 19.3.0 to 20.0.0
- update jeap-reaction-observer from 9.3.0 to 10.0.0
- update jeap-audit from 9.3.0 to 10.0.0

## [37.3.0] - 2026-07-23

### Changed
- Update parent from 8.5.2 to 8.5.3
- update jeap-spring-boot-tls-starter from 19.11.0 to 19.12.0
- update jeap-spring-boot-roles-anywhere-starter from 3.12.0 to 3.13.0
- update jeap-spring-boot-db-migration-starter from 19.11.0 to 19.12.0
- update jeap-spring-boot-config-aws-starter from 19.11.0 to 19.12.0
- update jeap-db-schema-publisher from 3.12.0 to 3.13.0
- update jeap-opensearch-index-type from 1.8.0 to 1.9.0
- update jeap-spring-boot-jwe-starter from 1.5.0 to 1.6.0
- update jeap-opensearch-index-type-registry-maven-plugin from 1.8.0 to 1.9.0
- update jeap-spring-boot-starters from 24.1.0 to 24.2.0
- update jeap-open-api-publisher from 7.2.1 to 7.3.0
- update jeap-spring-boot-security-client-starter from 24.1.0 to 24.2.0
- update jeap-opensearch-searchitem-api from 2.1.0 to 2.2.0
- update jeap-starter from 24.1.0 to 24.2.0
- update jeap-opensearch-client-starter from 2.1.0 to 2.2.0
- update jeap-crypto from 10.1.0 to 10.2.0
- update jeap-spring-boot-vault-starter from 24.1.0 to 24.2.0
- update jeap-messaging from 16.2.0 to 16.3.0
- update jeap-messaging-outbox from 16.2.0 to 16.3.0
- update jeap-server-sent-events from 11.2.0 to 11.3.0
- update jeap-reaction-observer from 9.2.0 to 9.3.0
- update jeap-messaging-sequential-inbox from 19.2.1 to 19.3.0
- update jeap-spring-boot-security-starter from 24.1.0 to 24.2.0
- update jeap-audit from 9.2.0 to 9.3.0

## [37.2.0] - 2026-07-22

### Changed
- Update parent from 8.5.0 to 8.5.2
- org.postgresql:postgresql: pinned to 42.7.12 due to CVE-2026-54291
- com.fasterxml.jackson:jackson-bom: pinned to 2.21.5 due to CVE-2026-54515, CVE-2026-59889, GHSA-mhm7-754m-9p8w
- tools.jackson:jackson-bom: pinned to 3.1.5 due to CVE-2026-59889
- software.amazon.awssdk:bom: 2.48.3 → 2.49.0 (minor)
- OpenAPI Publisher: Throw a dedicated OpenApiPublishingException on any publish failure instead of an UncheckedIOException on JSON errors only

## [37.1.0] - 2026-07-21
### Changed
- update jeap-open-api-publisher from 7.0.0 to 7.1.0
- Complete the migration to the standalone WireMock Spring Boot integration.
- update jeap-db-schema-publisher from 3.10.0 to 3.11.0
- Use the standalone WireMock Spring Boot integration without exposed Jetty dependencies.
- update jeap-messaging from 16.0.1 to 16.1.0
- update jeap-server-sent-events from 11.0.1 to 11.1.0
- update jeap-messaging-outbox from 16.0.1 to 16.1.0
- update jeap-reaction-observer from 9.0.1 to 9.1.0
- update jeap-audit from 9.0.1 to 9.1.0
- update jeap-messaging-sequential-inbox from 19.0.1 to 19.1.0

## [37.0.1] - 2026-07-21

### Changed
- update jeap-messaging from 16.0.0 to 16.0.1
- Remove arbitrary PostgreSQL length limits from the idempotent-processing and test example schema.
- update jeap-messaging-outbox from 16.0.0 to 16.0.1
- update jeap-server-sent-events from 11.0.0 to 11.0.1
- update jeap-reaction-observer from 9.0.0 to 9.0.1
- update jeap-messaging-sequential-inbox from 19.0.0 to 19.0.1
- update jeap-audit from 9.0.0 to 9.0.1

## [37.0.0] - 2026-07-17

### Changed
- update jeap-spring-boot-starters from 23.15.0 to 24.0.0
- Provide the official WireMock Spring Boot integration without exposing WireMock's Jetty dependencies, replacing direct WireMock standalone dependencies across all modules.
- update jeap-open-api-publisher from 6.16.0 to 7.0.0
- update jeap-spring-boot-security-client-starter from 23.15.0 to 24.0.0
- update jeap-opensearch-searchitem-api from 1.10.0 to 2.0.0
- update jeap-starter from 23.15.0 to 24.0.0
- update jeap-opensearch-client-starter from 1.10.0 to 2.0.0
- update jeap-crypto from 9.16.0 to 10.0.0
- update jeap-spring-boot-vault-starter from 23.15.0 to 24.0.0
- update jeap-messaging from 15.20.0 to 16.0.0
- update jeap-server-sent-events from 10.20.0 to 11.0.0
- update jeap-messaging-sequential-inbox from 18.20.0 to 19.0.0
- update jeap-spring-boot-security-starter from 23.15.0 to 24.0.0
- update jeap-messaging-outbox from 15.20.0 to 16.0.0
- update jeap-reaction-observer from 8.20.0 to 9.0.0
- update jeap-audit from 8.21.0 to 9.0.0

### Migration notes

- The `jeap-messaging-sequential-inbox` module needs a schema update to create the new `sequential_inbox_idempotence` table. See the Sequential Inbox Idempotence documentation for details.
 
## [36.10.0] - 2026-07-17

### Changed

- update jeap-messaging from 15.19.0 to 15.20.0
- `jeap-messaging-glue-schema-registry`: exclude okio, okio-fakefilesystem, wire-schema and kotlin-scripting-compiler(-impl)-embeddable
  from `schema-registry-serde`. These transitives only serve the serde's protobuf data format support, which is not functional in jEAP
  (wire-runtime already excluded, Avro only). The serde's stale okio 3.4.0 broke okhttp 5.x consumers at runtime, notably the
  OpenTelemetry OTLP trace exporter of the Spring Boot 4 based jeap monitoring starter (`NoSuchMethodError: okio.Okio.socket`).

## [36.9.0] - 2026-07-15

### Changed
- Update parent from 8.4.0 to 8.5.0
- update jeap-spring-boot-roles-anywhere-starter from 3.10.0 to 3.11.0
- update jeap-spring-boot-tls-starter from 19.9.0 to 19.10.0
- update jeap-spring-boot-db-migration-starter from 19.9.0 to 19.10.0
- update jeap-spring-boot-config-aws-starter from 19.9.0 to 19.10.0
- update jeap-db-schema-publisher from 3.9.0 to 3.10.0
- update jeap-opensearch-index-type from 1.6.0 to 1.7.0
- update jeap-spring-boot-jwe-starter from 1.3.0 to 1.4.0
- update jeap-spring-boot-starters from 23.14.0 to 23.15.0
- update jeap-opensearch-index-type-registry-maven-plugin from 1.6.0 to 1.7.0
- update jeap-open-api-publisher from 6.15.0 to 6.16.0
- update jeap-spring-boot-security-client-starter from 23.14.0 to 23.15.0
- update jeap-opensearch-searchitem-api from 1.9.0 to 1.10.0
- update jeap-starter from 23.14.0 to 23.15.0
- update jeap-opensearch-client-starter from 1.9.0 to 1.10.0
- update jeap-crypto from 9.15.0 to 9.16.0
- update jeap-spring-boot-vault-starter from 23.14.0 to 23.15.0
- update jeap-messaging from 15.18.0 to 15.19.0
- update jeap-server-sent-events from 10.18.0 to 10.19.0
- update jeap-messaging-outbox from 15.18.0 to 15.19.0
- update jeap-reaction-observer from 8.18.0 to 8.19.0
- update jeap-messaging-sequential-inbox from 18.18.0 to 18.19.0
- update jeap-spring-boot-security-starter from 23.14.0 to 23.15.0
- update jeap-audit from 8.19.0 to 8.20.0

## [36.8.0] - 2026-07-13

### Changed
- Update parent from 8.3.4 to 8.4.0
- update jeap-spring-boot-tls-starter from 19.8.0 to 19.9.0
- update jeap-spring-boot-roles-anywhere-starter from 3.9.0 to 3.10.0
- update jeap-spring-boot-config-aws-starter from 19.8.0 to 19.9.0
- update jeap-opensearch-index-type from 1.5.0 to 1.6.0
- update jeap-db-schema-publisher from 3.8.0 to 3.9.0
- update jeap-spring-boot-jwe-starter from 1.2.3 to 1.3.0
- update jeap-opensearch-index-type-registry-maven-plugin from 1.5.0 to 1.6.0
- update jeap-spring-boot-starters from 23.13.0 to 23.14.0
- update jeap-open-api-publisher from 6.14.0 to 6.15.0
- update jeap-spring-boot-security-client-starter from 23.13.0 to 23.14.0
- update jeap-opensearch-searchitem-api from 1.8.0 to 1.9.0
- update jeap-starter from 23.13.0 to 23.14.0
- update jeap-opensearch-client-starter from 1.7.0 to 1.9.0
- update jeap-crypto from 9.14.0 to 9.15.0
- update jeap-spring-boot-vault-starter from 23.13.0 to 23.14.0
- update jeap-messaging from 15.17.0 to 15.18.0
- update jeap-messaging-outbox from 15.17.0 to 15.18.0
- update jeap-server-sent-events from 10.17.0 to 10.18.0
- update jeap-messaging-sequential-inbox from 18.17.0 to 18.18.0
- update jeap-spring-boot-security-starter from 23.13.0 to 23.14.0
- update jeap-reaction-observer from 8.17.0 to 8.18.0
- update jeap-audit from 8.18.0 to 8.19.0
- update jeap-spring-boot-db-migration-starter from 19.8.0 to 19.9.0

## [36.7.0] - 2026-07-10
### Changed
- update jeap-crypto from 9.13.0 to 9.14.0
- update jeap-spring-boot-vault-starter from 23.12.0 to 23.13.0
- update jeap-messaging from 15.16.0 to 15.17.0
- update jeap-server-sent-events from 10.16.0 to 10.17.0
- update jeap-messaging-outbox from 15.16.0 to 15.17.0
- update jeap-reaction-observer from 8.16.0 to 8.17.0
- update jeap-messaging-sequential-inbox from 18.16.0 to 18.17.0
- update jeap-spring-boot-security-starter from 23.12.0 to 23.13.0
- update jeap-audit from 8.17.0 to 8.18.0

## [36.6.0] - 2026-07-09
### Changed
- update jeap-opensearch-searchitem-api from 1.7.0 to 1.8.0
- update jeap-starter from 23.12.0 to 23.13.0

## [36.5.0] - 2026-07-09
### Changed
- update jeap-spring-boot-starters from 23.11.0 to 23.12.0
- Add OIDC Authorization mock server.
- update jeap-open-api-publisher from 6.12.0 to 6.13.0
- update jeap-spring-boot-security-client-starter from 23.11.0 to 23.12.0
- update jeap-opensearch-searchitem-api from 1.6.0 to 1.7.0
- update jeap-starter from 23.11.0 to 23.12.0
- update jeap-opensearch-client-starter from 1.6.0 to 1.7.0
- update jeap-crypto from 9.12.0 to 9.13.0
- update jeap-spring-boot-vault-starter from 23.11.0 to 23.12.0
- update jeap-messaging from 15.15.0 to 15.16.0
- update jeap-messaging-outbox from 15.15.0 to 15.16.0
- update jeap-server-sent-events from 10.15.0 to 10.16.0
- update jeap-reaction-observer from 8.15.0 to 8.16.0
- update jeap-messaging-sequential-inbox from 18.15.0 to 18.16.0
- update jeap-spring-boot-security-starter from 23.11.0 to 23.12.0
- update jeap-spring-boot-starters from 23.12.0 to 23.13.0
- update jeap-audit from 8.16.0 to 8.17.0
- update jeap-open-api-publisher from 6.13.0 to 6.14.0
- update jeap-spring-boot-security-client-starter from 23.12.0 to 23.13.0

## [36.4.0] - 2026-07-09
### Changed
- update jeap-spring-boot-starters from 23.10.2 to 23.11.0
- `jeap-spring-boot-swagger`: translate the actuator OpenAPI group's title and description from German to English ("Monitoring Endpunkte" → "Monitoring Endpoints")
- Update documentation 
- update jeap-open-api-publisher from 6.11.2 to 6.12.0
- update jeap-spring-boot-security-client-starter from 23.10.2 to 23.11.0
- update jeap-opensearch-searchitem-api from 1.5.2 to 1.6.0
- update jeap-starter from 23.10.2 to 23.11.0
- update jeap-crypto from 9.11.2 to 9.12.0
- update jeap-spring-boot-vault-starter from 23.10.2 to 23.11.0
- update jeap-opensearch-client-starter from 1.5.2 to 1.6.0
- update jeap-messaging from 15.14.0 to 15.15.0
- update jeap-messaging-outbox from 15.14.0 to 15.15.0
- update jeap-server-sent-events from 10.14.0 to 10.15.0
- update jeap-messaging-sequential-inbox from 18.14.0 to 18.15.0
- update jeap-spring-boot-security-starter from 23.10.2 to 23.11.0
- update jeap-reaction-observer from 8.14.0 to 8.15.0
- update jeap-audit from 8.15.0 to 8.16.0

## [36.3.1] - 2026-07-07
### Changed
- update jeap-spring-boot-jwe-starter from 1.2.2 to 1.2.3
- Install the Amazon Corretto Crypto Provider eagerly at application startup instead of on the first encrypted request
- Route the RSA-OAEP-256 key unwrap through the generic JCA OAEP transformation so ACCP serves the RSA private-key operation
- Cache the ready-to-use decrypter incl. the derived JCA private key per key version, evicting retired versions on key refresh
- Share one SecureRandom for response-IV generation instead of allocating a new one per encrypted response

## [36.3.0] - 2026-07-07
### Changed
- update jeap-messaging from 15.13.2 to 15.14.0
- Idempotent message handler: on PostgreSQL, idempotent processing records are now created with `INSERT ... ON CONFLICT DO NOTHING`,
  so handling the same message concurrently no longer fails the second handler with a duplicate key violation.
  The insert strategy is auto-detected and can be overridden with the new property `jeap.messaging.idempotent-processing.insert-mode`.
- Idempotent message handler: `IdempotentMessageHandlerExecutionSkippedException` now provides `MessageHandlerExceptionInformation`
  with temporality `TEMPORARY` and specific error codes, letting the jEAP error handling service resend skipped messages
  automatically instead of creating a manual task.
- update jeap-server-sent-events from 10.13.2 to 10.14.0
- update jeap-messaging-outbox from 15.13.2 to 15.14.0
- update jeap-reaction-observer from 8.13.2 to 8.14.0
- update jeap-messaging-sequential-inbox from 18.13.2 to 18.14.0
- update jeap-audit from 8.14.1 to 8.15.0

## [36.2.2] - 2026-07-06
### Changed
- update jeap-spring-boot-starters from 23.10.1 to 23.10.2
- Fix deprecated `@Valid` container annotation on `authServers` in `ResourceServerProperties` (Hibernate Validator warning HV000271)
- update jeap-open-api-publisher from 6.11.1 to 6.11.2
- update jeap-spring-boot-security-client-starter from 23.10.1 to 23.10.2
- update jeap-opensearch-searchitem-api from 1.5.1 to 1.5.2
- update jeap-starter from 23.10.1 to 23.10.2
- update jeap-opensearch-client-starter from 1.5.1 to 1.5.2
- update jeap-crypto from 9.11.1 to 9.11.2
- update jeap-spring-boot-vault-starter from 23.10.1 to 23.10.2
- update jeap-spring-boot-jwe-starter from 1.2.1 to 1.2.2
- Docs: add a troubleshooting guide and a consolidated security-considerations page (IV uniqueness,
  CEK lifetime, key-rotation recommendations)
- Docs: add a Vault key-rotation sequence diagram and extend getting-started with a jEAP integration guide
- Docs: link the jeap-jwe-client library via its jEAP docs page
- update jeap-messaging from 15.13.1 to 15.13.2
- update jeap-server-sent-events from 10.13.1 to 10.13.2
- update jeap-reaction-observer from 8.13.1 to 8.13.2
- update jeap-messaging-sequential-inbox from 18.13.1 to 18.13.2
- update jeap-spring-boot-security-starter from 23.10.1 to 23.10.2
- update jeap-messaging-outbox from 15.13.1 to 15.13.2
- update jeap-audit from 8.14.0 to 8.14.1

## [36.2.1] - 2026-07-06
### Changed
- update jeap-spring-boot-jwe-starter from 1.2.0 to 1.2.1
- Register the JWE meters through a Micrometer `MeterBinder` instead of at bean construction, so they
  are bound only after all `MeterFilter`s are applied - eliminates the `PrometheusMeterRegistry`
  startup warning "A MeterFilter is being configured after a Meter has been registered".

## [36.2.0] - 2026-07-01
### Changed
- update jeap-audit from 8.13.1 to 8.14.0
- Bump `create-audit-record-command` from 1.0.1 to 1.0.2, making `AuditObjectDataValue.value` nullable so an audited value may be `null`

## [36.1.1] - 2026-07-01
### Changed
- update jeap-spring-boot-starters from 23.10.0 to 23.10.1
- Add missing `test` scope to test/mock dependencies (`spring-boot-webmvc-test` in swagger starter, `wiremock-standalone` in security starter)
- update jeap-open-api-publisher from 6.11.0 to 6.11.1
- update jeap-spring-boot-security-client-starter from 23.10.0 to 23.10.1
- update jeap-opensearch-client-starter from 1.5.0 to 1.5.1
- update jeap-starter from 23.10.0 to 23.10.1
- update jeap-crypto from 9.11.0 to 9.11.1
- update jeap-spring-boot-vault-starter from 23.10.0 to 23.10.1
- update jeap-opensearch-searchitem-api from 1.5.0 to 1.5.1
- update jeap-messaging from 15.13.0 to 15.13.1
- update jeap-server-sent-events from 10.13.0 to 10.13.1
- update jeap-messaging-outbox from 15.13.0 to 15.13.1
- update jeap-reaction-observer from 8.13.0 to 8.13.1
- update jeap-messaging-sequential-inbox from 18.13.0 to 18.13.1
- update jeap-spring-boot-security-starter from 23.10.0 to 23.10.1
- update jeap-audit from 8.13.0 to 8.13.1

## [36.1.0] - 2026-06-30

### Changed
- Update parent from 8.3.3 to 8.3.4
- update jeap-spring-boot-tls-starter from 19.7.0 to 19.8.0
- update jeap-spring-boot-db-migration-starter from 19.7.0 to 19.8.0
- update jeap-db-schema-publisher from 3.7.0 to 3.8.0
- update jeap-spring-boot-roles-anywhere-starter from 3.8.0 to 3.9.0
- update jeap-spring-boot-config-aws-starter from 19.7.0 to 19.8.0
- update jeap-spring-boot-jwe-starter from 1.1.0 to 1.2.0
- update jeap-spring-boot-starters from 23.9.0 to 23.10.0
- update jeap-open-api-publisher from 6.10.0 to 6.11.0
- update jeap-spring-boot-security-client-starter from 23.9.0 to 23.10.0
- update jeap-crypto from 9.10.0 to 9.11.0
- update jeap-spring-boot-vault-starter from 23.9.0 to 23.10.0
- update jeap-messaging from 15.12.1 to 15.13.0
- update jeap-messaging-outbox from 15.12.1 to 15.13.0
- update jeap-server-sent-events from 10.12.1 to 10.13.0
- update jeap-starter from 23.9.0 to 23.10.0
- update jeap-reaction-observer from 8.12.1 to 8.13.0
- update jeap-messaging-sequential-inbox from 18.12.1 to 18.13.0
- update jeap-spring-boot-security-starter from 23.9.0 to 23.10.0
- update jeap-audit from 8.12.1 to 8.13.0
- update jeap-opensearch-index-type from 1.4.0 to 1.5.0
- update jeap-opensearch-index-type-registry-maven-plugin from 1.4.0 to 1.5.0
- update jeap-opensearch-searchitem-api from 1.4.0 to 1.5.0
- update jeap-opensearch-client-starter from 1.4.0 to 1.5.0

## [36.0.0] - 2026-06-30
### Changed
- update jeap-spring-boot-jwe-starter from 0.2.0 to 1.1.0
- Observability: Micrometer metrics for decryption success/failure and latency, response encryption,
  Vault key-refresh status, active/current key versions, and a governance gauge
  (`jeap.jwe.encryption.active`) to verify end-to-end encryption is active. Activates automatically
  when a `MeterRegistry` is present (optional dependency, no-op otherwise).
- Use the Amazon Corretto Crypto Provider (ACCP) to accelerate the JWE RSA-OAEP and AES-GCM
  operations, with a transparent fallback to the JDK provider when the native library is unavailable
  (same approach as jeap-crypto-core).

## [35.11.1] - 2026-06-25
### Changed
- update jeap-messaging from 15.12.0 to 15.12.1
- Shorten common lib snapshot versions in the avro maven plugin: the snapshot version is now the timestamp-based version followed by `-SNAPSHOT` (`<timestamp-version>-SNAPSHOT`) instead of embedding the branch name
- Stop generating the additional classifier artifact for common (`*-messaging-common`) types in the avro maven plugin,
  as they only ever exist in a single version and are consumed without a classifier
- update jeap-server-sent-events from 10.12.0 to 10.12.1
- update jeap-messaging-outbox from 15.12.0 to 15.12.1
- update jeap-reaction-observer from 8.12.0 to 8.12.1
- update jeap-messaging-sequential-inbox from 18.12.0 to 18.12.1
- update jeap-audit from 8.12.0 to 8.12.1

## [35.11.0] - 2026-06-23

### Changed
- Update parent from 8.3.2 to 8.3.3 (align value of spring-boot.version with spring boot version)

## [35.10.0] - 2026-06-22

### Changed
- Update parent from 8.3.1 to 8.3.2
- update jeap-spring-boot-tls-starter from 19.5.0 to 19.6.0
- update jeap-spring-boot-db-migration-starter from 19.5.0 to 19.6.0
- update jeap-opensearch-index-type from 1.2.0 to 1.3.0
- update jeap-db-schema-publisher from 3.5.0 to 3.6.0
- update jeap-spring-boot-roles-anywhere-starter from 3.6.0 to 3.7.0
- update jeap-spring-boot-config-aws-starter from 19.5.0 to 19.6.0
- update jeap-spring-boot-jwe-starter from 0.0.3 to 0.1.0
- update jeap-opensearch-index-type-registry-maven-plugin from 1.2.0 to 1.3.0
- update jeap-spring-boot-starters from 23.7.0 to 23.8.0
- update jeap-open-api-publisher from 6.8.0 to 6.9.0
- update jeap-spring-boot-security-client-starter from 23.7.0 to 23.8.0
- update jeap-opensearch-searchitem-api from 1.2.0 to 1.3.0
- update jeap-starter from 23.7.0 to 23.8.0
- update jeap-crypto from 9.8.0 to 9.9.0
- update jeap-spring-boot-vault-starter from 23.7.0 to 23.8.0
- update jeap-messaging from 15.10.0 to 15.11.0
- update jeap-reaction-observer from 8.10.0 to 8.11.0
- update jeap-opensearch-client-starter from 1.2.0 to 1.3.0
- update jeap-server-sent-events from 10.10.0 to 10.11.0
- update jeap-messaging-outbox from 15.10.0 to 15.11.0
- update jeap-messaging-sequential-inbox from 18.10.0 to 18.11.0
- update jeap-spring-boot-security-starter from 23.7.0 to 23.8.0
- update jeap-audit from 8.10.0 to 8.11.0

## [35.9.0] - 2026-06-18

### Changed
- Update parent from 8.3.0 to 8.3.1
- update jeap-spring-boot-roles-anywhere-starter from 3.5.0 to 3.6.0
- update jeap-spring-boot-config-aws-starter from 19.4.0 to 19.5.0
- update jeap-db-schema-publisher from 3.4.0 to 3.5.0
- update jeap-spring-boot-starters from 23.6.0 to 23.7.0
- update jeap-opensearch-index-type from 1.1.0 to 1.2.0
- update jeap-open-api-publisher from 6.7.0 to 6.8.0
- update jeap-spring-boot-security-client-starter from 23.6.0 to 23.7.0
- update jeap-crypto from 9.7.0 to 9.8.0
- update jeap-spring-boot-vault-starter from 23.6.0 to 23.7.0
- update jeap-spring-boot-tls-starter from 19.4.0 to 19.5.0
- update jeap-opensearch-index-type-registry-maven-plugin from 1.1.0 to 1.2.0
- update jeap-spring-boot-db-migration-starter from 19.4.0 to 19.5.0
- update jeap-opensearch-searchitem-api from 1.1.0 to 1.2.0
- update jeap-starter from 23.6.0 to 23.7.0
- update jeap-opensearch-client-starter from 1.1.0 to 1.2.0
- update jeap-messaging from 15.8.0 to 15.10.0
  - refactor the upload artifact in the avro maven plugin to ignore errors if the artifact is already present in the repository
- update jeap-spring-boot-security-starter from 23.6.0 to 23.7.0
- update jeap-messaging-outbox from 15.8.0 to 15.10.0
- update jeap-server-sent-events from 10.8.0 to 10.10.0
- update jeap-messaging-sequential-inbox from 18.8.0 to 18.10.0
- update jeap-reaction-observer from 8.8.0 to 8.10.0
- update jeap-audit from 8.8.0 to 8.10.0
- update jeap-spring-boot-jwe-starter from 0.0.1 to 0.0.3

## [35.8.0] - 2026-06-17

### Changed
- update jeap-spring-boot-starters from 23.5.2 to 23.6.0
- update jeap-spring-boot-db-migration-starter from 19.3.0 to 19.4.0
- update jeap-spring-boot-tls-starter from 19.3.1 to 19.4.0
- update jeap-spring-boot-security-client-starter from 23.5.2 to 23.6.0
- update jeap-open-api-publisher from 6.6.0 to 6.7.0
- update jeap-spring-boot-vault-starter from 23.5.2 to 23.6.0
- update jeap-crypto from 9.6.0 to 9.7.0
- update jeap-opensearch-index-type-registry-maven-plugin from 1.0.0 to 1.1.0
- update jeap-opensearch-searchitem-api from 1.0.0 to 1.1.0
- update jeap-opensearch-client-starter from 1.0.0 to 1.1.0
- update jeap-messaging from 15.7.0 to 15.8.0
- update jeap-server-sent-events from 10.7.0 to 10.8.0
- update jeap-messaging-outbox from 15.7.1 to 15.8.0
- update jeap-spring-boot-security-starter from 23.5.2 to 23.6.0
- update jeap-messaging-sequential-inbox from 18.7.0 to 18.8.0
- update jeap-reaction-observer from 8.7.0 to 8.8.0
- update jeap-audit from 8.7.1 to 8.8.0

## [35.7.3] - 2026-06-16
### Changed
- update jeap-db-schema-publisher from 3.3.0 to 3.3.1
- Sonar issues
- Deprecated spring boot starter

## [35.7.2] - 2026-06-16
### Changed
- update jeap-open-api-publisher from 6.5.0 to 6.5.1
- Sonar issues
- Deprecated spring boot starter
- update jeap-messaging-sequential-inbox from 18.6.0 to 18.6.1

## [35.7.1] - 2026-06-16
### Changed
- update jeap-spring-boot-tls-starter from 19.3.0 to 19.3.1
- Updated deprected spring-boot-starter-web to spring-boot-starter-webmvc.
- Replaced deprecated `org.springframework.boot.env.EnvironmentPostProcessor` with `org.springframework.boot.EnvironmentPostProcessor` and updated `META-INF/spring.factories` accordingly.
- Removed duplicated `server.ssl.bundle` string usage and reused constant `SSL_BUNDLE_PROPERTY_NAME`.
- Refactored integration test assertion lambda to contain only a single potentially throwing invocation.
- Replaced deprecated Apache HttpClient classes in integration tests (`SSLConnectionSocketFactory`, `PlainConnectionSocketFactory`, `BasicHttpClientConnectionManager`) with non-deprecated TLS/connection manager APIs.
- Added a private constructor to `PemKeyCertPairFactory` to hide the implicit public constructor (utility class rule `java:S1118`).
- Test code quality cleanup for Sonar: removed unused imports/field, resolved local variable shadowing, and replaced `StringBuilder` emptiness checks with `isEmpty()`.
- Updated deprecated spring-boot-starter-web to spring-boot-starter-webmvc.
- update jeap-server-sent-events from 10.6.0 to 10.6.1

## [35.7.0] - 2026-06-16

- add jeap-opensearch-index-type 1.0.0
- add jeap-opensearch-searchitem-api 1.0.0
- add jeap-opensearch-client-starter 1.0.0
- add jeap-opensearch-index-type-registry-maven-plugin 1.0.0
- add jeap-spring-boot-jwe-starter 0.0.1

## [35.6.0] - 2026-06-12

### Changed
- Update parent from 8.1.0 to 8.2.0
  - update spring boot 4.0.6 → 4.0.7 (patch)
  - update jacoco-maven-plugin 0.8.14 → 0.8.15 (patch)
  - update aws.sdk 2.46.0 → 2.46.9 (patch)
  - update protobuf-java 4.35.0 → 4.35.1 (patch)
  - manage logstash version in parent to omit different versions in child modules
- update jeap-spring-boot-tls-starter from 19.2.0 to 19.3.0
- update jeap-db-schema-publisher from 3.2.0 to 3.3.0
- update jeap-spring-boot-db-migration-starter from 19.2.0 to 19.3.0
- update jeap-spring-boot-config-aws-starter from 19.2.0 to 19.3.0
- Remove logstash version because it is managed by the internal parent now
- update jeap-spring-boot-starters from 23.4.0 to 23.5.0
- update jeap-spring-boot-roles-anywhere-starter from 3.3.0 to 3.4.0
- update jeap-open-api-publisher from 6.4.0 to 6.5.0
- update jeap-spring-boot-security-client-starter from 23.4.0 to 23.5.0
- update jeap-crypto from 9.4.0 to 9.5.0
- update jeap-spring-boot-vault-starter from 23.4.0 to 23.5.0
- Update logstash to 9.0 (managed from internal parent)
- update jeap-messaging from 15.5.0 to 15.6.0
- update jeap-server-sent-events from 10.5.0 to 10.6.0
- update jeap-starter from 23.4.0 to 23.5.0
- update jeap-reaction-observer from 8.5.0 to 8.6.0
- update jeap-messaging-sequential-inbox from 18.5.0 to 18.6.0
- update jeap-spring-boot-security-starter from 23.4.0 to 23.5.0
- update jeap-messaging-outbox from 15.5.0 to 15.6.0
- update jeap-audit from 8.6.0 to 8.7.0

## [35.5.0] - 2026-06-11
### Changed
- update jeap-spring-boot-starters from 23.3.0 to 23.4.0
- `jeap-spring-boot-web-config-starter`: the ShallowEtag filter no longer swallows the body of `forward:`-ed
- update jeap-spring-boot-security-client-starter from 23.3.0 to 23.4.0
- update jeap-open-api-publisher from 6.3.0 to 6.4.0
- update jeap-spring-boot-vault-starter from 23.3.0 to 23.4.0
- update jeap-crypto from 9.3.0 to 9.4.0
- update jeap-messaging from 15.4.0 to 15.5.0
- update jeap-messaging-outbox from 15.4.0 to 15.5.0
- update jeap-spring-boot-security-starter from 23.3.0 to 23.4.0
- update jeap-messaging-sequential-inbox from 18.4.0 to 18.5.0
- update jeap-reaction-observer from 8.4.0 to 8.5.0
- update jeap-starter from 23.3.0 to 23.4.0
- update jeap-audit from 8.5.0 to 8.6.0
- update jeap-server-sent-events from 10.4.0 to 10.5.0

## [35.4.0] - 2026-06-09
### Changed
- update jeap-spring-boot-starters from 23.2.0 to 23.3.0
- Update logstash-logback-encoder from 8.1 to 9.0 (migrates to Jackson 3)
- Update aws-advanced-jdbc-wrapper version to 4.0.1
- update jeap-spring-boot-security-client-starter from 23.2.0 to 23.3.0
- update jeap-open-api-publisher from 6.2.0 to 6.3.0
- update jeap-spring-boot-vault-starter from 23.2.0 to 23.3.0
- update jeap-crypto from 9.2.0 to 9.3.0
- update jeap-messaging from 15.3.0 to 15.4.0
- update jeap-starter from 23.2.0 to 23.3.0
- update jeap-server-sent-events from 10.3.0 to 10.4.0
- update jeap-messaging-outbox from 15.3.0 to 15.4.0
- update jeap-reaction-observer from 8.3.0 to 8.4.0
- update jeap-audit from 8.4.0 to 8.5.0
- update jeap-spring-boot-security-starter from 23.2.0 to 23.3.0
- update jeap-messaging-sequential-inbox from 18.3.0 to 18.4.0

## [35.3.0] - 2026-06-04

### Changed
- Update parent from 8.0.2 to 8.1.0
- update jeap-spring-boot-roles-anywhere-starter from 3.2.0 to 3.3.0
- update jeap-spring-boot-tls-starter from 19.1.0 to 19.2.0
- update jeap-spring-boot-starters from 23.1.0 to 23.2.0
- update jeap-db-schema-publisher from 3.1.0 to 3.2.0
- update jeap-spring-boot-db-migration-starter from 19.1.0 to 19.2.0
- update jeap-spring-boot-config-aws-starter from 19.1.0 to 19.2.0
- update jeap-spring-boot-vault-starter from 23.1.0 to 23.2.0
- update jeap-crypto from 9.1.0 to 9.2.0
- update guava-testlib from 33.5.0-jre to 33.6.0-jre
- update jeap-spring-boot-security-client-starter from 23.1.0 to 23.2.0
- update jeap-open-api-publisher from 6.1.0 to 6.2.0
- update aws-msk-iam-auth from 2.3.5 to 2.3.7
- update avro-serializer from 8.2.0 to 8.2.1
- update jeap-messaging from 15.2.1 to 15.3.0
- update maven-plugin-testing-harness from 3.5.0 to 3.5.1
- update maven.api from 3.9.14 to 3.9.16
- update jeap-spring-boot-security-starter from 23.1.0 to 23.2.0
- update jeap-messaging-sequential-inbox from 18.2.1 to 18.3.0
- update jeap-messaging-outbox from 15.2.1 to 15.3.0
- update jeap-starter from 23.1.0 to 23.2.0
- update jeap-server-sent-events from 10.2.1 to 10.3.0
- update commons-io from 2.21.0 to 2.22.0
- update jeap-audit from 8.3.1 to 8.4.0
- update jeap-reaction-observer from 8.2.1 to 8.3.0
- update jeap-truststore-maven-plugin from 3.0.0 to 3.2.0

## [35.2.1] - 2026-06-03
### Changed
- update jeap-messaging from 15.2.0 to 15.2.1
- Exclude squareup wire dependency from glue schema registry serde: not used, fixes vulnerability scan (CVE-2026-45799)
- update jeap-messaging-outbox from 15.2.0 to 15.2.1
- update jeap-messaging-sequential-inbox from 18.2.0 to 18.2.1
- update jeap-reaction-observer from 8.2.0 to 8.2.1
- update jeap-audit from 8.3.0 to 8.3.1
- update jeap-server-sent-events from 10.2.0 to 10.2.1

## [35.2.0] - 2026-06-01

### Changed
- Update parent from 7.0.0 to 8.0.1
- update jeap-spring-boot-starters from 23.0.0 to 23.1.0
- update jeap-spring-boot-roles-anywhere-starter from 3.1.0 to 3.2.0
- update jeap-spring-boot-tls-starter from 19.0.0 to 19.1.0
- update jeap-spring-boot-db-migration-starter from 19.0.0 to 19.1.0
- update jeap-spring-boot-config-aws-starter from 19.0.0 to 19.1.0
- update jeap-spring-boot-security-client-starter from 23.0.0 to 23.1.0
- update jeap-open-api-publisher from 6.0.0 to 6.1.0
- update jeap-spring-boot-vault-starter from 23.0.0 to 23.1.0
- update jeap-crypto from 9.0.0 to 9.1.0
- update jeap-messaging from 15.1.0 to 15.2.0
- update jeap-messaging-outbox from 15.1.0 to 15.2.0
- update jeap-db-schema-publisher from 3.0.0 to 3.1.0
- update jeap-reaction-observer from 8.1.0 to 8.2.0
- update jeap-spring-boot-security-starter from 23.0.0 to 23.1.0
- update jeap-messaging-sequential-inbox from 18.1.0 to 18.2.0
- update jeap-starter from 23.0.0 to 23.1.0
- update jeap-server-sent-events from 10.1.0 to 10.2.0
- update jeap-audit from 8.2.0 to 8.3.0

## [35.1.0] - 2026-05-28
### Changed
- update jeap-audit from 8.0.0 to 8.2.0
- Support multiple topics in the audit outbox sender configuration
  - Use `jeap.audit.transactional-outbox.topics` to instantiate multiple senders for different topics
- Correction: Official release with spring boot 4
- update jeap-spring-boot-roles-anywhere-starter from 3.0.0 to 3.1.0
- update jeap-messaging from 15.0.0 to 15.1.0
- update jeap-server-sent-events from 10.0.0 to 10.1.0
- update jeap-messaging-outbox from 15.0.0 to 15.1.0
- update jeap-messaging-sequential-inbox from 18.0.0 to 18.1.0
- update jeap-reaction-observer from 8.0.0 to 8.1.0

## [35.0.0] - 2026-05-27

### Changed
- **Breaking change:** Official release with spring boot 4
- **Breaking change:** Changed the jEAP Secrets Manager location prefix from `aws-secretsmanager:` to `jeap-aws-secretsmanager:`.
  - This avoids conflicts with Spring Cloud AWS Secrets Manager, which owns the `aws-secretsmanager:` prefix.
  - Teams using jEAP Secrets Manager imports must replace `aws-secretsmanager:` with `jeap-aws-secretsmanager:` in `spring.config.import`.
  - Example: `spring.config.import=aws-secretsmanager:/my/secret` -> `spring.config.import=jeap-aws-secretsmanager:/my/secret`.
  - If your application also uses Spring Cloud AWS Secrets Manager, keep using `aws-secretsmanager:` only for Spring Cloud AWS-managed imports.
- **Breaking change:** messaging-outbox, schema migration required in downstream services
  - New column `sampled boolean` on `deferred_message`. Needed so the sampling decision captured from the origin trace
    is preserved across the outbox relay cycle.
  - Downstream services must ship a Flyway migration of the form:
    ```sql
    ALTER TABLE deferred_message ADD COLUMN sampled boolean;
    ```
    See `jeap-messaging-outbox-test/src/test/resources/db/migration/common/V2__add-sampled-to-deferred-message.sql`
    for the reference delta used by this library's own integration tests. Rows written by previous versions carry
    `NULL` and are treated as sampled on relay (legacy-compatible default).
- **Breaking change:** messaging-sequential-inbox, schema migration required in downstream services
  - New column `sampled boolean` on `sequenced_message`. Needed so the sampling decision captured from the origin
    trace is preserved when a buffered message is released through `BufferedMessageService`.
  - Downstream services must ship a Flyway migration of the form:
    ```sql
    ALTER TABLE sequenced_message ADD COLUMN sampled boolean;
    ```
    See `jeap-messaging-sequential-inbox-test/src/test/resources/db/migration/V5__add-sampled-to-sequenced-message.sql`
    for the reference delta used by this library's own integration tests. Rows written by previous versions carry
    `NULL` and are treated as sampled on replay (legacy-compatible default).
- Custom subclass of `ShallowEtagFilter` called `SseAwareEtagHeaderFilter`
  It ignores requests with Accept: text/event-stream as the `ShallowEtagFilter` was waiting for the response to complete
  which never happens as it is a stream.
- Set `SseAwareEtagHeaderFilter` as default bean for the ShallowEtagFilter.
- Added opt-in `UnhandledExceptionLoggingFilter` in `jeap-spring-boot-logging-starter` that logs exceptions
  escaping Spring's MVC handling while the trace context (`traceId`, `spanId`) is still present.
  Enable via `jeap.logging.rest.unhandled-exception-logging.enabled=true`.
- Switched tracing backend from Brave/Zipkin to OpenTelemetry (Micrometer Tracing OTel bridge + OTLP span exporter) in
  `jeap-spring-boot-monitoring-starter` and `jeap-spring-boot-logging-starter`. Metrics (Micrometer + Prometheus) and
  logs (SLF4J + Logback) are unchanged.
- Configured migration-friendly propagation defaults: `management.tracing.propagation.produce=W3C,B3` and `consume=W3C,B3,B3_MULTI`.

## [33.3.0] - 2026-04-16

### Changed
- Update parent from 6.0.2 to 6.0.3
- update jeap-spring-boot-db-migration-starter from 17.62.0 to 17.63.0
- update jeap-spring-boot-tls-starter from 17.62.0 to 17.63.0
- update jeap-db-schema-publisher from 1.26.0 to 1.27.0
- update jeap-spring-boot-config-aws-starter from 17.62.0 to 17.63.0
- update jeap-spring-boot-starters from 21.2.0 to 21.3.0
- update jeap-spring-boot-roles-anywhere-starter from 1.26.0 to 1.27.0
- update jeap-spring-boot-security-client-starter from 21.2.0 to 21.3.0
- update jeap-open-api-publisher from 4.2.0 to 4.3.0
- update jeap-spring-boot-vault-starter from 21.2.0 to 21.3.0
- update jeap-crypto from 7.2.0 to 7.3.0
- update jeap-messaging from 13.3.0 to 13.4.0
- update jeap-starter from 21.2.0 to 21.3.0
- update jeap-server-sent-events from 8.3.0 to 8.4.0
- update jeap-reaction-observer from 6.3.0 to 6.4.0
- update jeap-messaging-outbox from 13.3.0 to 13.4.0
- update jeap-spring-boot-security-starter from 21.2.0 to 21.3.0
- update jeap-messaging-sequential-inbox from 16.3.0 to 16.4.0
- update jeap-audit from 6.3.0 to 6.4.0

## [33.2.0] - 2026-04-13

### Changed
- Update parent from 6.0.0 to 6.0.2
- Update parent from 6.0.1 to 6.0.2
- update jeap-spring-boot-roles-anywhere-starter from 1.24.0 to 1.26.0
- update jeap-spring-boot-db-migration-starter from 17.61.1 to 17.62.0
- update jeap-spring-boot-config-aws-starter from 17.60.0 to 17.62.0
- update jeap-db-schema-publisher from 1.25.1 to 1.26.0
- update jeap-spring-boot-starters from 21.1.0 to 21.2.0
- update jeap-spring-boot-security-client-starter from 21.1.0 to 21.2.0
- update jeap-open-api-publisher from 4.1.0 to 4.2.0
- update jeap-spring-boot-vault-starter from 21.1.0 to 21.2.0
- update jeap-crypto from 7.1.0 to 7.2.0
- update jeap-messaging from 13.2.1 to 13.3.0
- update jeap-starter from 21.1.0 to 21.2.0
- update jeap-server-sent-events from 8.2.1 to 8.3.0
- update jeap-spring-boot-tls-starter from 17.61.0 to 17.62.0
- update jeap-messaging-outbox from 13.2.1 to 13.3.0
- update jeap-spring-boot-security-starter from 21.1.0 to 21.2.0
- update jeap-messaging-sequential-inbox from 16.2.1 to 16.3.0
- update jeap-audit from 6.2.1 to 6.3.0
- update jeap-reaction-observer from 6.2.1 to 6.3.0

## [33.1.1] - 2026-04-09
### Changed
- update jeap-messaging from 13.2.0 to 13.2.1
- Signature is not verified if requireSignature is set to false. 
- update jeap-server-sent-events from 8.2.0 to 8.2.1
- update jeap-reaction-observer from 6.2.0 to 6.2.1
- update jeap-messaging-outbox from 13.2.0 to 13.2.1
- update jeap-messaging-sequential-inbox from 16.2.0 to 16.2.1
- update jeap-audit from 6.2.0 to 6.2.1

## [33.1.0] - 2026-04-08
### Changed
- update jeap-messaging from 13.1.0 to 13.2.0
- Multi-cluster Kafka broker health indicator (`jeapKafka`) exposed via Spring Boot Actuator.
- Configured `spring.kafka.listener.auth-exception-retry-interval=10s` by default so listener containers
  retry auth failures instead of stopping, allowing recovery without a restart.
- update jeap-server-sent-events from 8.1.0 to 8.2.0
- update jeap-reaction-observer from 6.1.0 to 6.2.0
- update jeap-messaging-sequential-inbox from 16.1.1 to 16.2.0
- update jeap-messaging-outbox from 13.1.0 to 13.2.0
- update jeap-audit from 6.1.0 to 6.2.0

## [33.0.0] - 2026-04-02

### Changed
- Update parent from 5.20.0 to 6.0.0 (java 25)
- update jeap-spring-boot-tls-starter from 17.60.0 to 17.61.0
- update jeap-spring-boot-roles-anywhere-starter from 1.23.0 to 1.24.0
- update jeap-db-schema-publisher from 1.24.0 to 1.25.0
- update jeap-spring-boot-config-aws-starter from 17.59.0 to 17.60.0
- update jeap-spring-boot-starters from 21.0.0 to 21.1.0
- update jeap-messaging from 13.0.0 to 13.0.1
- update jeap-spring-boot-db-migration-starter from 17.60.0 to 17.61.0
- update jeap-spring-boot-vault-starter from 21.0.0 to 21.1.0
- update jeap-crypto from 7.0.0 to 7.1.0
- update jeap-spring-boot-security-client-starter from 21.0.0 to 21.1.0
- update jeap-open-api-publisher from 4.0.0 to 4.1.0
- update jeap-messaging from 13.0.1 to 13.1.0
- update jeap-starter from 21.0.0 to 21.1.0
- update jeap-messaging from 13.0.0 to 13.1.0
- update jeap-server-sent-events from 8.0.1 to 8.1.0
- update jeap-reaction-observer from 6.0.0 to 6.1.0
- update jeap-spring-boot-security-starter from 21.0.0 to 21.1.0
- update jeap-messaging-sequential-inbox from 16.0.0 to 16.1.0
- update jeap-messaging-outbox from 13.0.0 to 13.1.0
- update jeap-audit from 6.0.0 to 6.1.0
- Update postgres images to version 17.
- update jeap-db-schema-publisher from 1.25.0 to 1.25.1
- update jeap-spring-boot-db-migration-starter from 17.61.0 to 17.61.1
- update jeap-messaging-sequential-inbox from 16.1.0 to 16.1.1

## [32.0.1] - 2026-03-31
### Changed
- update jeap-server-sent-events from 8.0.0 to 8.0.1
- Added exception handling and more logging for SSE heartbeat

## [32.0.0] - 2026-03-30
### Changed
- update jeap-spring-boot-starters from 20.5.0 to 21.0.0
  - **Breaking:** Renamed operation-only methods in `SemanticRoleRepository` for clarity. Methods that query by operation
  only (without resource/tenant) now have distinct names to avoid confusion with the role-based overloads.
  - Added input validation to `SemanticRoleRepository` that detects misuse 
- update jeap-open-api-publisher from 3.5.0 to 4.0.0
- update jeap-spring-boot-security-client-starter from 20.5.0 to 21.0.0
- update jeap-crypto from 6.5.0 to 7.0.0
- update jeap-spring-boot-vault-starter from 20.5.0 to 21.0.0
- update jeap-messaging from 12.5.0 to 13.0.0
- update jeap-messaging-outbox from 12.5.0 to 13.0.0
- update jeap-reaction-observer from 5.5.0 to 6.0.0
- update jeap-messaging-sequential-inbox from 15.5.0 to 16.0.0
- update jeap-spring-boot-security-starter from 20.5.0 to 21.0.0
- update jeap-audit from 5.5.0 to 6.0.0
- update jeap-server-sent-events from 7.5.0 to 8.0.0

## [31.5.0] - 2026-03-26

### Changed
- Update parent from 5.19.4 to 5.20.0
- update jeap-spring-boot-tls-starter from 17.59.0 to 17.60.0
- update jeap-db-schema-publisher from 1.23.0 to 1.24.0
- update jeap-spring-boot-config-aws-starter from 17.58.0 to 17.59.0
- update jeap-spring-boot-db-migration-starter from 17.59.0 to 17.60.0
- update jeap-spring-boot-starters from 20.4.0 to 20.5.0
- update jeap-spring-boot-security-client-starter from 20.4.0 to 20.5.0
- update jeap-open-api-publisher from 3.4.0 to 3.5.0
- update jeap-spring-boot-vault-starter from 20.4.0 to 20.5.0
- update jeap-crypto from 6.4.0 to 6.5.0
- update jeap-spring-boot-roles-anywhere-starter from 1.22.0 to 1.23.0
- update jeap-messaging from 12.4.0 to 12.5.0
- update jeap-starter from 20.4.0 to 20.5.0
- update jeap-server-sent-events from 7.4.0 to 7.5.0
- update jeap-messaging-outbox from 12.4.0 to 12.5.0
- update jeap-reaction-observer from 5.4.0 to 5.5.0
- update jeap-spring-boot-security-starter from 20.4.0 to 20.5.0
- update jeap-messaging-sequential-inbox from 15.4.0 to 15.5.0
- update jeap-audit from 5.4.0 to 5.5.0

## [31.4.0] - 2026-03-23

### Changed
- Update parent from 5.19.3 to 5.19.4
  - Update to Spring Boot 3.5.12
- update jeap-spring-boot-tls-starter from 17.58.0 to 17.59.0
- update jeap-spring-boot-config-aws-starter from 17.57.0 to 17.58.0
- update jeap-spring-boot-db-migration-starter from 17.58.0 to 17.59.0
- update jeap-db-schema-publisher from 1.22.0 to 1.23.0
- update jeap-spring-boot-starters from 20.3.0 to 20.4.0
- update jeap-spring-boot-roles-anywhere-starter from 1.21.0 to 1.22.0
- update jeap-open-api-publisher from 3.3.0 to 3.4.0
- update jeap-crypto from 6.3.0 to 6.4.0
- update jeap-messaging from 12.3.0 to 12.4.0
- update jeap-server-sent-events from 7.3.0 to 7.4.0
- update jeap-reaction-observer from 5.3.0 to 5.4.0
- update jeap-messaging-sequential-inbox from 15.3.0 to 15.4.0
- update jeap-messaging-outbox from 12.3.0 to 12.4.0
- update jeap-audit from 5.3.0 to 5.4.0

## [31.3.0] - 2026-03-18
### Changed
- update jeap-spring-boot-starters from 20.2.0 to 20.3.0
- Added an eIAM claim set converter that can adapt eIAM-issued access tokens for jeap security.
- update jeap-spring-boot-security-client-starter from 20.2.0 to 20.3.0
- update jeap-open-api-publisher from 3.1.0 to 3.3.0
- update jeap-spring-boot-vault-starter from 20.2.0 to 20.3.0
- update jeap-crypto from 6.1.0 to 6.3.0
- update jeap-crypto from 6.2.0 to 6.3.0
- update jeap-messaging from 12.1.0 to 12.3.0
- update jeap-messaging from 12.2.0 to 12.3.0
- update jeap-starter from 20.2.0 to 20.3.0
- update jeap-server-sent-events from 7.1.0 to 7.3.0
- update jeap-reaction-observer from 5.1.0 to 5.3.0
- update jeap-spring-boot-security-starter from 20.2.0 to 20.3.0
- update jeap-messaging-sequential-inbox from 15.1.0 to 15.3.0
- update jeap-messaging-outbox from 12.1.0 to 12.3.0
- update jeap-audit from 5.1.0 to 5.3.0
- update jeap-messaging-outbox from 12.2.0 to 12.3.0

## [31.2.0] - 2026-03-17

### Changed
- Update jeap-spring-boot-starters from 20.1.0 to 20.2.0

## [31.1.0] - 2026-03-12

### Changed
- Update parent from 5.19.2 to 5.19.3
- update jeap-spring-boot-roles-anywhere-starter from 1.20.0 to 1.21.0
- update jeap-spring-boot-db-migration-starter from 17.57.0 to 17.58.0
- update jeap-spring-boot-config-aws-starter from 17.56.0 to 17.57.0
- update jeap-db-schema-publisher from 1.21.0 to 1.22.0
- update jeap-spring-boot-starters from 20.0.0 to 20.1.0
- update jeap-open-api-publisher from 3.0.0 to 3.1.0
- update jeap-spring-boot-tls-starter from 17.57.0 to 17.58.0
- update jeap-crypto from 6.0.0 to 6.1.0
- update jeap-messaging from 12.0.0 to 12.1.0
- update jeap-starter from 20.0.0 to 20.1.0
- update jeap-server-sent-events from 7.0.0 to 7.1.0
- update jeap-messaging-outbox from 12.0.0 to 12.1.0
- update jeap-messaging-sequential-inbox from 15.0.0 to 15.1.0
- update jeap-reaction-observer from 5.0.0 to 5.1.0
- update jeap-audit from 5.0.0 to 5.1.0

## [31.0.0] - 2026-03-11
### Changed
-  Breaking Change
  - **Removed**
    - Support for reactive/webflux
    - Support removed from monitoring, tracing, swagger, security web-config starters
    - Support for reactive messaging
- update jeap-spring-boot-tls-starter from 17.56.0 to 17.57.0
- update jeap-spring-boot-starters from 19.16.0 to 20.0.0
- update jeap-open-api-publisher from 2.16.0 to 3.0.0
- update jeap-crypto from 5.16.0 to 6.0.0
- update jeap-messaging from 11.18.0 to 12.0.0
- update jeap-starter from 19.16.0 to 20.0.0
- update jeap-server-sent-events from 6.19.0 to 7.0.0
- update jeap-spring-boot-security-starter from 19.16.0 to 20.0.0
- update jeap-messaging-sequential-inbox from 14.19.0 to 15.0.0
- update jeap-reaction-observer from 4.19.0 to 5.0.0
- update jeap-messaging-outbox from 11.20.0 to 12.0.0
- update jeap-audit from 4.24.0 to 5.0.0

## [30.20.0] - 2026-03-10

### Changed
- Spring Boot 3.5.11

## [30.19.0] - 2026-03-04
### Changed
- update jeap-spring-boot-db-migration-starter from 17.55.0 to 17.56.0
- log error if migration fails
- Fixed some Sonar issues

## [30.18.0] - 2026-03-02

### Changed
- Update parent from 5.18.0 to 5.19.0
- update jeap-spring-boot-tls-starter from 17.54.0 to 17.55.0
- update jeap-spring-boot-db-migration-starter from 17.54.0 to 17.55.0
- update jeap-db-schema-publisher from 1.19.0 to 1.20.0
- update jeap-spring-boot-config-aws-starter from 17.54.0 to 17.55.0
- update jeap-spring-boot-roles-anywhere-starter from 1.18.0 to 1.19.0
- update jeap-spring-boot-starters from 19.14.0 to 19.15.0
- update jeap-spring-boot-security-client-starter from 19.14.0 to 19.15.0
- update jeap-open-api-publisher from 2.14.0 to 2.15.0
- update jeap-spring-boot-vault-starter from 19.14.0 to 19.15.0
- update jeap-crypto from 5.14.0 to 5.15.0
- update jeap-messaging from 11.16.0 to 11.17.0
- update jeap-starter from 19.14.0 to 19.15.0
- update jeap-server-sent-events from 6.16.0 to 6.18.0
- update jeap-reaction-observer from 4.17.0 to 4.18.0
- update jeap-spring-boot-security-starter from 19.14.0 to 19.15.0
- update jeap-messaging-sequential-inbox from 14.17.0 to 14.18.0
- update jeap-messaging-outbox from 11.18.0 to 11.19.0
- update jeap-audit from 4.22.0 to 4.23.0

## [30.17.0] - 2026-02-25

### Changed
- Update parent from 5.17.1 to 5.18.0
- update jeap-spring-boot-tls-starter from 17.53.0 to 17.54.0
- update jeap-spring-boot-config-aws-starter from 17.53.0 to 17.54.0
- update jeap-spring-boot-db-migration-starter from 17.53.0 to 17.54.0
- update jeap-db-schema-publisher from 1.18.0 to 1.19.0
- update jeap-spring-boot-starters from 19.13.0 to 19.14.0
- update jeap-spring-boot-roles-anywhere-starter from 1.17.0 to 1.18.0
- Improved template path resolution in the annotation processor for robust, cross-platform path handling and avoids issues with illegal characters in file paths.
- update jeap-messaging from 11.15.0 to 11.15.1
- update jeap-spring-boot-security-client-starter from 19.13.0 to 19.14.0
- update jeap-open-api-publisher from 2.13.0 to 2.14.0
- update jeap-starter from 19.13.0 to 19.14.0
- update jeap-server-sent-events from 6.15.0 to 6.16.0
- update jeap-reaction-observer from 4.15.0 to 4.16.0
- update jeap-spring-boot-security-starter from 19.13.0 to 19.14.0
- update jeap-messaging-sequential-inbox from 14.15.0 to 14.16.0
- update jeap-spring-boot-vault-starter from 19.13.0 to 19.14.0
- update jeap-crypto from 5.13.0 to 5.14.0
- update jeap-messaging from 11.15.1 to 11.16.0
- update jeap-messaging-outbox from 11.16.0 to 11.18.0
- update jeap-reaction-observer from 4.16.0 to 4.17.0
- update jeap-messaging-sequential-inbox from 14.16.0 to 14.17.0
- update jeap-audit from 4.21.0 to 4.22.0

## [30.16.0] - 2026-02-13
### Changed
- update jeap-messaging-outbox from 11.15.0 to 11.16.0
- refactoring of the housekeeping: delete messages in batches using paging
- update jeap-audit from 4.20.0 to 4.21.0

## [30.15.0] - 2026-01-27

### Changed
- Update parent from 5.17.0 to 5.17.1
- Spring Boot 5.9.10
- Pin assertj-core to 3.27.7 due to CVE-2026-24400

## [30.14.0] - 2026-01-26
### Changed
- update jeap-messaging from 11.13.0 to 11.14.0
- added ErrorHandlingTargetFilter to filter out messages not intended for the consuming service (Header: jeap_eh_target_service)
- update jeap-server-sent-events from 6.13.0 to 6.14.0
- update jeap-reaction-observer from 4.13.0 to 4.14.0
- update jeap-messaging-outbox from 11.13.0 to 11.14.0
- update jeap-messaging-sequential-inbox from 14.13.0 to 14.14.0
- use ErrorHandlingTargetFilter for sequential inbox
- update jeap-audit from 4.18.0 to 4.19.0

## [30.13.0] - 2026-01-23
### Changed
- update jeap-messaging from 11.12.0 to 11.13.0
- remove v from tag version in comparison of jeap-messaging-avro-maven-plugin GitClient
- update jeap-server-sent-events from 6.12.0 to 6.13.0
- update jeap-reaction-observer from 4.12.0 to 4.13.0
- update jeap-messaging-sequential-inbox from 14.12.0 to 14.13.0
- update jeap-messaging-outbox from 11.12.0 to 11.13.0
- update jeap-audit from 4.17.0 to 4.18.0

## [30.12.0] - 2026-01-21
### Changed
- update jeap-spring-boot-starters from 19.11.0 to 19.12.0
  - Removed X-XSS-Protection header as recommended in https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-XSS-Protection

## [30.11.0] - 2026-01-20
### Changed
- Default server.forward-headers-strategy to NATIVE (jeap-spring-boot-starters 19.11.0)

## [30.10.0] - 2026-01-16
### Changed
- update jeap-spring-boot-starters from 19.9.0 to 19.10.0
  - Added support for exposing additional metrics about application health contributors.
- update jeap-spring-boot-security-client-starter from 19.9.0 to 19.10.0
- update jeap-open-api-publisher from 2.9.0 to 2.10.0
- update jeap-spring-boot-vault-starter from 19.9.0 to 19.10.0
- update jeap-crypto from 5.9.0 to 5.10.0
  - AvroMessageBuilder now validates the presence of the `variant` field in the message type before setting it, throwing an exception if it is undefined.
- update jeap-messaging from 11.8.1 to 11.9.0
- update jeap-starter from 19.9.0 to 19.10.0
- update jeap-server-sent-events from 6.8.0 to 6.9.0
- update jeap-messaging-outbox from 11.8.0 to 11.9.0
- update jeap-spring-boot-security-starter from 19.9.0 to 19.10.0
- update jeap-messaging-sequential-inbox from 14.8.0 to 14.9.0
- update jeap-messaging from 11.9.0 to 11.10.0
- update jeap-server-sent-events from 6.9.0 to 6.10.0
- update jeap-messaging-outbox from 11.9.0 to 11.10.0
- update jeap-reaction-observer from 4.8.0 to 4.10.0
- update jeap-messaging-sequential-inbox from 14.9.0 to 14.10.0
- update jeap-audit from 4.14.0 to 4.15.0

## [30.9.0] - 2026-01-16
### Changed
- update jeap-audit from 4.13.0 to 4.14.0
- Refactoring and improving method names in CreateAuditRecordCommandTransactionOutboxSender

## [30.8.0] - 2026-01-14

### Changed
- Update parent from 5.16.8 to 5.17.0
  - Updated maven-source-plugin from 3.3.1 to 3.4.0
  - Updated maven-enforcer-plugin from 3.6.1 to 3.6.2
  - Updated shedlock from 6.10.0 to 7.5.0
  - Updated jacoco-maven-plugin from 0.8.13 to 0.8.14
  - Updated exec-maven-plugin from 3.6.0 to 3.6.3
  - Updated aws.sdk from 2.34.6 to 2.41.5
  - Updated bcpkix-jdk18on fom 1.82 to 1.83
  - Updated bcprov-jdk18on fom 1.82 to 1.83
  - Updated org.codehaus.mojo-license-maven-plugin from 2.7.0 to 2.7.1
  - Updated yawk-lz4-java from 1.10.1 to 1.10.2
- updated springdoc-openapi from 2.8.13 to 2.8.15
- update jeap-spring-boot-starters from 19.8.0 to 19.9.0
- updated wiremock from 3.13.1 to 3.13.2
- Updated SignerConstant package
- update jeap-spring-boot-roles-anywhere-starter from 1.15.0 to 1.16.0
- update jeap-spring-boot-security-client-starter from 19.8.0 to 19.9.0
- update jeap-open-api-publisher from 2.8.0 to 2.9.0
- update springdoc-openapi from 2.8.13 to 2.8.15
- update jeap-spring-boot-vault-starter from 19.8.0 to 19.9.0
- update jeap-crypto from 5.8.0 to 5.9.0
- update testcontainers from 1.21.3 to 1.21.4
- update jeap-db-schema-publisher from 1.16.0 to 1.17.0
- update jeap-spring-boot-config-aws-starter from 17.51.0 to 17.52.0
- update jeap-spring-boot-tls-starter from 17.51.0 to 17.52.0
- update jeap-spring-boot-db-migration-starter from 17.51.0 to 17.52.0
- ignore Sonar warnings in tests (MojoRule and AbstractMojoTestCase is deprecated) for the moment, java:S1874
- update jeap-messaging from 11.7.0 to 11.8.1
- update jeap-messaging-outbox from 11.7.0 to 11.8.0
- update jeap-reaction-observer from 4.7.0 to 4.8.0
- update commons-io from 2.20.0 to 2.21.0
- update jeap-messaging-sequential-inbox from 14.7.0 to 14.8.0
- update jeap-spring-boot-security-starter from 19.8.0 to 19.9.0
- update jeap-server-sent-events from 6.7.0 to 6.8.0
- update jeap-audit from 4.12.0 to 4.13.0

## [30.7.0] - 2026-01-07

### Changed
- Update parent from 5.16.7 to 5.16.8
- Pin at.org.bitbucket.b_c jose4j version to 0.9.6 to address CVE-2024-29371
- update jeap-spring-boot-roles-anywhere-starter from 1.14.0 to 1.15.0
- update jeap-spring-boot-config-aws-starter from 17.50.0 to 17.51.0
- update jeap-spring-boot-db-migration-starter from 17.50.0 to 17.51.0
- update jeap-db-schema-publisher from 1.15.0 to 1.16.0
- update jeap-spring-boot-tls-starter from 17.50.0 to 17.51.0
- update jeap-spring-boot-starters from 19.7.0 to 19.8.0
- update jeap-spring-boot-security-client-starter from 19.7.0 to 19.8.0
- update jeap-open-api-publisher from 2.7.0 to 2.8.0
- update jeap-spring-boot-vault-starter from 19.7.0 to 19.8.0
- update jeap-crypto from 5.7.0 to 5.8.0
- update jeap-messaging from 11.6.0 to 11.7.0
- update jeap-starter from 19.7.0 to 19.8.0
- update jeap-server-sent-events from 6.6.0 to 6.7.0
- update jeap-spring-boot-security-starter from 19.7.0 to 19.8.0
- update jeap-messaging-sequential-inbox from 14.6.0 to 14.7.0
- update jeap-reaction-observer from 4.6.0 to 4.7.0
- update jeap-messaging-outbox from 11.6.0 to 11.7.0
- update jeap-audit from 4.11.0 to 4.12.0

## [30.6.0] - 2025-12-22

### Changed
- Update parent from 5.16.6 to 5.16.7
  - Update pact jvm version from 4.6.17 to 4.6.19 to address CVE-2025-66516

## [30.5.0] - 2025-12-19

### Changed
- Update parent from 5.16.5 to 5.16.6
- Upgraded spring boot from 3.5.8 to 3.5.9
- Pin at.org.bitbucket.b_c jose4j version to 0.9.5 to address CVE-2024-29371
- update jeap-db-schema-publisher from 1.13.0 to 1.14.0
- update jeap-spring-boot-tls-starter from 17.48.0 to 17.49.0
- update jeap-spring-boot-config-aws-starter from 17.48.0 to 17.49.0
- update jeap-spring-boot-db-migration-starter from 17.48.0 to 17.49.0
- update jeap-spring-boot-starters from 19.5.0 to 19.6.0
- update jeap-spring-boot-security-client-starter from 19.5.0 to 19.6.0
- update jeap-open-api-publisher from 2.5.1 to 2.6.0
- update jeap-spring-boot-vault-starter from 19.5.0 to 19.6.0
- update jeap-crypto from 5.5.0 to 5.6.0
- update jeap-spring-boot-roles-anywhere-starter from 1.12.0 to 1.13.0
- update jeap-messaging from 11.4.0 to 11.5.0
- update jeap-server-sent-events from 6.4.0 to 6.5.0
- update jeap-reaction-observer from 4.4.0 to 4.5.0
- update jeap-messaging-sequential-inbox from 14.4.0 to 14.5.0
- update jeap-messaging-outbox from 11.4.0 to 11.5.0
- update jeap-audit from 4.9.0 to 4.10.0

## [30.4.1] - 2025-12-17
### Changed
- update jeap-open-api-publisher from 2.5.0 to 2.5.1
- read the base server uri from the common configuration

## [30.4.0] - 2025-12-17

### Changed
- Update parent from 5.16.4 to 5.16.5
- update jeap-spring-boot-roles-anywhere-starter from 1.11.0 to 1.12.0
- update jeap-spring-boot-config-aws-starter from 17.47.0 to 17.48.0
- update jeap-spring-boot-db-migration-starter from 17.47.0 to 17.48.0
- update jeap-db-schema-publisher from 1.12.0 to 1.13.0
- update jeap-spring-boot-tls-starter from 17.47.0 to 17.48.0
- update jeap-spring-boot-starters from 19.4.1 to 19.5.0
- update jeap-open-api-publisher from 2.4.1 to 2.5.0
- update jeap-spring-boot-vault-starter from 19.4.1 to 19.5.0
- update jeap-crypto from 5.4.1 to 5.5.0
- update jeap-messaging from 11.3.1 to 11.4.0
- update jeap-messaging-outbox from 11.3.1 to 11.4.0
- update jeap-spring-boot-security-starter from 19.4.1 to 19.5.0
- update jeap-messaging-sequential-inbox from 14.3.1 to 14.4.0
- update jeap-reaction-observer from 4.3.1 to 4.4.0
- update jeap-server-sent-events from 6.3.1 to 6.4.0
- update jeap-audit from 4.8.1 to 4.9.0

## [30.3.1] - 2025-12-16
### Changed
- update jeap-spring-boot-starters from 19.4.0 to 19.4.1
- Fix logback warnings due to deprecated features being used in the configuration
- update jeap-spring-boot-security-client-starter from 19.4.0 to 19.4.1
- update jeap-open-api-publisher from 2.4.0 to 2.4.1
- update jeap-spring-boot-vault-starter from 19.4.0 to 19.4.1
- update jeap-crypto from 5.4.0 to 5.4.1
- update jeap-messaging from 11.3.0 to 11.3.1
- update jeap-starter from 19.4.0 to 19.4.1
- update jeap-server-sent-events from 6.3.0 to 6.3.1
- update jeap-spring-boot-security-starter from 19.4.0 to 19.4.1
- update jeap-messaging-sequential-inbox from 14.3.0 to 14.3.1
- update jeap-reaction-observer from 4.3.0 to 4.3.1
- update jeap-messaging-outbox from 11.3.0 to 11.3.1
- update jeap-audit from 4.8.0 to 4.8.1

## [30.3.0] - 2025-12-15

### Changed
- Update parent from 5.16.3 to 5.16.4
- update jeap-spring-boot-tls-starter from 17.46.0 to 17.47.0
- update jeap-spring-boot-db-migration-starter from 17.46.0 to 17.47.0
- update jeap-spring-boot-config-aws-starter from 17.46.0 to 17.47.0
- update jeap-db-schema-publisher from 1.11.0 to 1.12.0
- update jeap-spring-boot-starters from 19.3.0 to 19.4.0
- update jeap-open-api-publisher from 2.3.0 to 2.4.0
- update jeap-spring-boot-roles-anywhere-starter from 1.10.0 to 1.11.0
- update jeap-crypto from 5.3.0 to 5.4.0
- update jeap-messaging from 11.2.0 to 11.3.0
- update jeap-messaging-outbox from 11.2.0 to 11.3.0
- update jeap-reaction-observer from 4.2.0 to 4.3.0
- update jeap-starter from 19.3.0 to 19.4.0
- update jeap-audit from 4.7.0 to 4.8.0
- update jeap-messaging-sequential-inbox from 14.2.0 to 14.3.0
- update jeap-server-sent-events from 6.2.0 to 6.3.0

## [30.2.0] - 2025-12-08

### Changed
- Update parent from 5.16.1 to 5.16.3
- update jeap-spring-boot-tls-starter from 17.44.0 to 17.46.0
- update jeap-spring-boot-db-migration-starter from 17.44.0 to 17.46.0
- update jeap-spring-boot-roles-anywhere-starter from 1.8.0 to 1.10.0
- update jeap-audit from 4.2.0 to 4.5.0
- update jeap-spring-boot-starters from 19.1.0 to 19.3.0
- update jeap-open-api-publisher from 2.1.0 to 2.3.0
- update jeap-starter from 19.2.0 to 19.3.0
- update jeap-audit from 4.5.0 to 4.6.0
- update jeap-spring-boot-vault-starter from 19.2.0 to 19.3.0
- update jeap-crypto from 5.1.0 to 5.3.0
- update jeap-messaging from 11.1.0 to 11.2.0
- update jeap-messaging-outbox from 11.1.0 to 11.2.0
- update jeap-server-sent-events from 6.1.0 to 6.2.0
- update jeap-audit from 4.6.0 to 4.7.0
- update jeap-reaction-observer from 4.1.0 to 4.2.0
- update jeap-messaging-sequential-inbox from 14.1.0 to 14.2.0
- update jeap-db-schema-publisher from 1.9.0 to 1.11.0
- update jeap-spring-boot-config-aws-starter from 17.44.0 to 17.46.0

## [30.1.0] - 2025-12-04
### Changed
- Update parent from 5.16.0 to 5.16.1
- update jeap-spring-boot-starters from 19.0.0 to 19.1.0
- update jeap-spring-boot-roles-anywhere-starter from 1.7.0 to 1.8.0
- update jeap-spring-boot-db-migration-starter from 17.43.0 to 17.44.0
- update jeap-spring-boot-security-client-starter from 19.0.0 to 19.1.0
- update jeap-open-api-publisher from 2.0.0 to 2.1.0
- update jeap-audit from 4.0.0 to 4.2.0
- update jeap-spring-boot-vault-starter from 19.0.0 to 19.1.0
- update jeap-crypto from 5.0.0 to 5.1.0
- update jeap-db-schema-publisher from 1.8.0 to 1.9.0
- update jeap-messaging from 11.0.0 to 11.1.0
- update jeap-spring-boot-tls-starter from 17.43.0 to 17.44.0
- update jeap-spring-boot-config-aws-starter from 17.43.0 to 17.44.0
- update jeap-server-sent-events from 6.0.0 to 6.1.0
- update jeap-reaction-observer from 4.0.0 to 4.1.0
- update jeap-spring-boot-security-starter from 19.0.0 to 19.1.0
- update jeap-messaging-sequential-inbox from 14.0.0 to 14.1.0
- update jeap-messaging-outbox from 11.0.0 to 11.1.0

## [30.0.1] - 2025-12-04
### Changed
- Update jeap-internal-spring-boot-parent from 5.16.0 to 5.16.1
    - pin version of lz4-java to 1.8.1 to address CVE

## [30.0.0] - 2025-12-03
### Changed
-  Breaking Change
    - **Removed**
        - jeap-spring-boot-cloud-autoconfig-starter
        - jeap-spring-boot-config-starter
        - other cloudfoundry specifics in starters
- update jeap-spring-boot-starters from 18.5.0 to 19.0.0
- update jeap-spring-boot-security-client-starter from 18.5.0 to 19.0.0
- update jeap-open-api-publisher from 1.4.0 to 2.0.0
- update jeap-starter from 18.5.0 to 19.0.0
- update jeap-spring-boot-security-starter from 18.5.0 to 19.0.0
- update jeap-spring-boot-vault-starter from 18.5.0 to 19.0.0
- update jeap-crypto from 4.5.0 to 5.0.0
- update jeap-messaging from 10.3.0 to 11.0.0
- update jeap-audit from 2.6.0 to 4.0.0
- update jeap-server-sent-events from 4.4.0 to 6.0.0
- update jeap-messaging-outbox from 10.3.0 to 11.0.0
- update jeap-messaging-sequential-inbox from 12.3.0 to 14.0.0
- update jeap-reaction-observer from 3.3.0 to 4.0.0

## [29.4.0] - 2025-12-02
### Changed
- update jib maven plugin to a version with java 25 capability, from 3.4.6 to 3.5.1

## [29.3.0] - 2025-12-01
### Changed
- update jeap-messaging from 10.2.0 to 10.3.0
- Use fully qualified name of avro schema record when determining Glue schema names
- update jeap-server-sent-events from 4.3.0 to 4.4.0
- update jeap-audit from 2.5.0 to 2.6.0
- update jeap-messaging-outbox from 10.2.0 to 10.3.0
- update jeap-messaging-sequential-inbox from 12.2.0 to 12.3.0
- update jeap-reaction-observer from 3.2.0 to 3.3.0

## [29.2.0] - 2025-11-28

### Changed
- Update parent from 5.15.1 to 5.16.0
  - Spring Boot 3.5.8
  - proc:full for Java 25 builds
- update jeap-spring-boot-config-aws-starter from 17.42.0 to 17.42.1
- update jeap-spring-boot-roles-anywhere-starter from 1.6.0 to 1.7.0
- update jeap-spring-boot-tls-starter from 17.42.0 to 17.43.0
- update jeap-spring-boot-db-migration-starter from 17.42.0 to 17.43.0
- update jeap-spring-boot-starters from 18.4.0 to 18.5.0
- update jeap-spring-boot-config-aws-starter from 17.42.1 to 17.43.0
  - Make the jeap secrets manager integration override the configuration location resolver and config data loader from
    Spring Cloud AWS Secrets Manager. This ensures the jeap secrets manager integration can be used together with
    Spring Cloud AWS projects.
- update jeap-starter from 18.4.0 to 18.5.0
- update jeap-audit from 2.2.1 to 2.4.0
- update jeap-spring-boot-vault-starter from 18.4.0 to 18.5.0
- update jeap-crypto from 4.4.0 to 4.5.0
- update jeap-db-schema-publisher from 1.7.0 to 1.8.0  
- update jeap-messaging from 10.1.0 to 10.2.0
- update jeap-audit from 2.4.0 to 2.5.0 
- update jeap-messaging-outbox from 10.1.0 to 10.2.0
- update jeap-server-sent-events from 4.2.0 to 4.3.0
- update jeap-reaction-observer from 3.1.0 to 3.2.0
- update jeap-spring-boot-security-starter from 18.4.0 to 18.5.0
- update jeap-messaging-sequential-inbox from 12.1.0 to 12.2.0
  - Add new metrics for deleted sequence instances by housekeeping scheduler
  - Add new metrics for expiring and expired sequence instances
  - Add new index to improve performance of metrics queries. Check the sequential inbox changelog for the SQL statement for adding the index to existing databases.

## [29.1.1] - 2025-11-26
### Changed
- update jeap-audit from 2.2.0 to 2.2.1
- CreateAuditRecordCommandBuilderFactory now can also be used without the jeap-security-starter on the classpath.
- CreateAuditRecordCommandBuilderFactory now accepts Messages int the general Message interface instead of just AvroDomainEvent.


## [29.1.0] - 2025-11-26
### Changed
- add new managed dependency jeap-messaging-sequential-inbox-rest-api

## [29.0.0] - 2025-11-26
### Changed
- update jeap-messaging-sequential-inbox from 11.1.0 to 12.0.0
- Add new pending action to sequence instance and sequenced message in order to support devOps operations
- This version of the inbox library is breaking because new fields are needed in the database schema. See the file
[./jeap-messaging-sequential-inbox-test/src/test/resources/db/migration/V3__add-pending-action.sql]
for a DDL script that performs the schema upgrade from version 11 to version 12.0.0.


## [28.3.0] - 2025-11-14
### Changed
- Update aws-advanced-jdbc-wrapper from 2.5.4 to 2.6.6
- update jeap-spring-boot-starters from 18.3.0 to 18.4.0
- update jeap-spring-boot-security-client-starter from 18.2.0 to 18.4.0
- update jeap-open-api-publisher from 1.2.0 to 1.3.0
- update jeap-starter from 18.2.0 to 18.4.0
- update jeap-audit from 2.0.0 to 2.1.0
- update jeap-starter from 18.3.0 to 18.4.0
- update jeap-server-sent-events from 4.0.1 to 4.1.0
- update jeap-spring-boot-vault-starter from 18.3.0 to 18.4.0
- update jeap-crypto from 4.3.0 to 4.4.0
- update jeap-messaging from 10.0.1 to 10.1.0
- update jeap-audit from 2.1.0 to 2.2.0
- update jeap-server-sent-events from 4.1.0 to 4.2.0
- update jeap-messaging-sequential-inbox from 11.0.1 to 11.1.0
- update jeap-reaction-observer from 3.0.1 to 3.1.0
- update jeap-messaging-outbox from 10.0.1 to 10.1.0

## [28.2.1] - 2025-11-14
### Changed
- update jeap-messaging from 10.0.0 to 10.0.1
- Fix parsing of boolean decryption properties in JeapGlueAvroDeserializer
- update jeap-server-sent-events from 4.0.0 to 4.0.1
- update jeap-messaging-sequential-inbox from 11.0.0 to 11.0.1
- update jeap-reaction-observer from 3.0.0 to 3.0.1
- update jeap-messaging from 9.3.1 to 10.0.1
- update jeap-audit from 1.0.0 to 2.0.0

## [28.2.0] - 2025-11-13

### Changed
- Add jeap-audit
- Initial audit starter
- update jeap-audit from 0.0.0 to 1.0.0
- Remove legacy encryption in serializers
  for confluent schema registry configuration directly if necessary.
- Support Nifi-compatible decryption of messages in the Glue deserializer
- update jeap-messaging from 9.4.0 to 10.0.0
- Remove CustomKafkaAvroSerializerConfig as it no longer contains any custom properties. Use KafkaAvroSerializerConfig
  for confluent schema registry configuration directly if necessary.
- update jeap-server-sent-events from 3.4.0 to 4.0.0
  for confluent schema registry configuration directly if necessary.
- update jeap-messaging-sequential-inbox from 10.1.0 to 11.0.0
  for confluent schema registry configuration directly if necessary.
- update jeap-reaction-observer from 2.4.0 to 3.0.0

## [28.1.0] - 2025-11-12

### Changed
- Update parent from 5.15.0 to 5.15.1
- update jeap-spring-boot-config-aws-starter from 17.41.0 to 17.42.0
- update jeap-db-schema-publisher from 1.6.0 to 1.7.0
- update jeap-spring-boot-tls-starter from 17.41.0 to 17.42.0
- update jeap-spring-boot-db-migration-starter from 17.41.0 to 17.42.0
- update jeap-spring-boot-roles-anywhere-starter from 1.5.0 to 1.6.0
- update jeap-spring-boot-starters from 18.2.0 to 18.3.0
- update jeap-spring-boot-vault-starter from 18.2.0 to 18.3.0
- update jeap-crypto from 4.2.0 to 4.3.0
- update jeap-messaging from 9.3.1 to 9.4.0
- update jeap-starter from 18.2.0 to 18.3.0
- update jeap-server-sent-events from 3.3.1 to 3.4.0
- update jeap-messaging-outbox from 9.3.1 to 9.4.0
- update jeap-reaction-observer from 2.3.1 to 2.4.0
- update jeap-messaging-sequential-inbox from 10.0.0 to 10.1.0

## [28.0.0] - 2025-11-10
### Changed
- update jeap-messaging-sequential-inbox from 9.3.1 to 10.0.0
- Buffered sequenced messages are no longer immediately deleted when their retain-until date is reached. Instead, they
  are marked for removal and retained for an additional interval (`jeap.messaging.sequential-inbox.housekeeping.delay`).
  This delay allows DevOps engineers time to resolve sequencing issues. After the interval, the inbox housekeeping
  process forwards the messages to the error handling service and then deletes them from the inbox. This version of
  the inbox library is breaking because of a needed new field on the `inbox_sequence_instance` table. See the file
  [./jeap-messaging-sequential-inbox-test/src/test/resources/db/migration/common/V2__add-remove-after-to-sequence.sql]
  for a DDL script that performs the schema upgrade from version 9 to version 10.0.0. In addition, you have to explicitly
  set the new property `jeap.messaging.sequential-inbox.housekeeping.delay` as it has no default value.


## [27.4.1] - 2025-10-30
### Changed
- update jeap-messaging from 9.3.0 to 9.3.1
- Fixed NullpointerException when signatureMetricsService not set 
- update jeap-server-sent-events from 3.3.0 to 3.3.1
- update jeap-messaging-sequential-inbox from 9.3.0 to 9.3.1
- update jeap-messaging-outbox from 9.3.0 to 9.3.1
- update jeap-reaction-observer from 2.3.0 to 2.3.1

## [27.4.0] - 2025-10-02

### Changed
- Update parent from 5.14.0 to 5.15.0
- update jeap-spring-boot-roles-anywhere-starter from 1.4.0 to 1.5.0
- updated springdoc-openapi from 2.8.9 to 2.8.13
- update jeap-spring-boot-starters from 18.1.0 to 18.2.0
- updated java-cfenv from 3.4.0 to 3.5.0
- update jeap-crypto from 4.1.0 to 4.2.0
- update jeap-spring-boot-vault-starter from 18.1.0 to 18.2.0
- update maven.api from 3.9.10 to 3.9.11
- update protobuf-java from 4.31.1 to 4.32.1
- update jeap-messaging from 9.2.0 to 9.3.0
- update schema-registry-serde from 1.1.24 to 1.1.25
- update jeap-messaging-sequential-inbox from 9.2.0 to 9.3.0
- update jeap-server-sent-events from 3.2.0 to 3.3.0
- update commons-io from 2.19.0 to 2.20.0
- update jeap-reaction-observer from 2.2.0 to 2.3.0
- update jeap-spring-boot-tls-starter from 17.40.0 to 17.41.0
- update jeap-messaging-outbox from 9.2.0 to 9.3.0
- update jeap-spring-boot-db-migration-starter from 17.40.0 to 17.41.0
- update jeap-spring-boot-config-aws-starter from 17.40.0 to 17.41.0
- update starter from 18.0.0 to 18.2.0
- update jeap-open-api-publisher from 1.1.0 to 1.2.0
- update jeap-db-schema-publisher from 1.5.0 to 1.6.0

## [27.3.0] - 2025-09-26
### Changed
- update jeap-messaging from 9.1.1 to 9.2.0
- allow non jEAP messages, when property jeap.messaging.authentication.subscriber.allowNonJeapMessages=true is set
- update jeap-server-sent-events from 3.1.1 to 3.2.0
- update jeap-messaging-outbox from 9.1.1 to 9.2.0
- update jeap-reaction-observer from 2.1.1 to 2.2.0
- update jeap-messaging-sequential-inbox from 9.1.1 to 9.2.0

## [27.2.1] - 2025-09-26
### Changed
- update jeap-messaging from 9.1.0 to 9.1.1
- Instantiating the signature verifier when require-signature set to false
- Check signature if certificate is available, and headers are set
- No exception is thrown when signatureRequired is set to false and certificate is not available on the consumer side
- update jeap-messaging-outbox from 9.1.0 to 9.1.1
- update jeap-reaction-observer from 2.1.0 to 2.1.1
- update jeap-server-sent-events from 3.1.0 to 3.1.1
- update jeap-messaging-sequential-inbox from 9.1.0 to 9.1.1

## [27.2.0] - 2025-09-19

### Changed
- Update parent from 5.13.0 to 5.14.0
- update jeap-db-schema-publisher from 1.4.0 to 1.5.0
- update jeap-open-api-publisher-starter from 1.0.0 to 1.1.0
- update jeap-spring-boot-db-migration-starter from 17.39.0 to 17.40.0
- update jeap-spring-boot-tls-starter from 17.39.0 to 17.40.0
- update jeap-spring-boot-config-aws-starter from 17.39.0 to 17.40.0
- update jeap-spring-boot-starters from 18.0.0 to 18.1.0
- update jeap-spring-boot-vault-starter from 18.0.0 to 18.1.0
- update jeap-crypto from 4.0.0 to 4.1.0
- update jeap-spring-boot-roles-anywhere-starter from 1.3.0 to 1.4.0
- update jeap-messaging from 9.0.2 to 9.1.0
- update jeap-starter from 18.0.0 to 18.1.0
- update jeap-server-sent-events from 3.0.2 to 3.1.0
- update jeap-messaging-outbox from 9.0.2 to 9.1.0
- update jeap-messaging-sequential-inbox from 9.0.3 to 9.1.0
- update jeap-reaction-observer from 2.0.2 to 2.1.0

## [27.1.1] - 2025-09-11
### Changed
- update jeap-messaging from 9.0.1 to 9.0.2
- Send headers to error service sender also in the case of failed deserialization
- update jeap-server-sent-events from 3.0.1 to 3.0.2
- update jeap-messaging-outbox from 9.0.1 to 9.0.2
- update jeap-reaction-observer from 2.0.1 to 2.0.2
- update jeap-messaging-sequential-inbox from 9.0.2 to 9.0.3

## [27.1.0] - 2025-09-10
### Added
- Add jeap-open-api-publisher 1.0.0

## [27.0.1] - 2025-09-03
### Changed
- update jeap-messaging from 9.0.0 to 9.0.1
- Ignoring the bootstrap.properties and bootstrap.yaml files when looking for an application name in the
  message contract annotation processor, as such configurations are no longer supported by jEAP.
- update jeap-server-sent-events from 3.0.0 to 3.0.1
  message contract annotation processor, as such configurations are no longer supported by jEAP.
- update jeap-messaging-outbox from 9.0.0 to 9.0.1
  message contract annotation processor, as such configurations are no longer supported by jEAP.
- update jeap-reaction-observer from 2.0.0 to 2.0.1
  message contract annotation processor, as such configurations are no longer supported by jEAP.
- fix some issues to make sonar happy
- update jeap-messaging-sequential-inbox from 9.0.0 to 9.0.2

## [27.0.0] - 2025-09-02
### Changed
- update jeap-spring-boot-starters from 17.43.0 to 18.0.0
- Support for the Spring Cloud bootstrap context mechanism has been removed. Use the spring.config.import mechanism
  instead for your (external) microservice configuration. 
- update jeap-starter from 17.43.0 to 18.0.0
- update jeap-server-sent-events from 1.8.0 to 2.0.0
  instead for your (external) microservice configuration. 
- update jeap-spring-boot-vault-starter from 17.43.0 to 18.0.0
- update jeap-crypto from 3.28.0 to 4.0.0
  instead for your (external) microservice configuration. 
  instead for your (external) microservice configuration. 
- update jeap-messaging from 8.57.1 to 9.0.0
  instead for your (external) microservice configuration. 
- update jeap-server-sent-events from 2.0.0 to 3.0.0
  instead for your (external) microservice configuration. 
- update jeap-messaging-outbox from 8.56.0 to 9.0.0
  instead for your (external) microservice configuration. 
- update jeap-reaction-observer from 1.19.0 to 2.0.0
  instead for your (external) microservice configuration. 
- update jeap-messaging-sequential-inbox from 8.56.0 to 9.0.0

## [26.76.0] - 2025-09-01
### Changed
- update jeap-spring-boot-starters from 17.42.0 to 17.43.0
- The OAuth 2.0 client-related code has been extracted into its own starter, which is imported by the
  jeap-spring-boot-security-starter to maintain backward compatibility.
- update jeap-starter from 17.42.0 to 17.43.0
- update jeap-server-sent-events from 1.6.1 to 1.7.0
  jeap-spring-boot-security-starter to maintain backward compatibility.
- update jeap-spring-boot-vault-starter from 17.42.0 to 17.43.0
- update jeap-crypto from 3.27.0 to 3.28.0
  jeap-spring-boot-security-starter to maintain backward compatibility.
- The GenericRecordDataDeserializer is now only available without signature check, which is now also removed from props
- update jeap-messaging from 8.56.1 to 8.57.1
- update jeap-messaging-outbox from 8.55.1 to 8.56.0
- update jeap-server-sent-events from 1.7.0 to 1.8.0
- update jeap-reaction-observer from 1.18.1 to 1.19.0
- update jeap-messaging-sequential-inbox from 8.55.1 to 8.56.0

## [26.75.1] - 2025-08-29
### Changed
- update jeap-messaging from 8.56.0 to 8.56.1
- The GenericRecordDataDeserializer is now only available without signature check
- Better logging when signature verification fails
- update jeap-server-sent-events from 1.6.0 to 1.6.1
- update jeap-messaging-sequential-inbox from 8.55.0 to 8.55.1
- update jeap-messaging-outbox from 8.55.0 to 8.55.1
- update jeap-reaction-observer from 1.18.0 to 1.18.1

## [26.75.0] - 2025-08-27
### Changed
- update jeap-reaction-observer from 1.17.0 to 1.18.0
- Read variant from incoming messages and include it as part of the FQN of event/command observations
 


## [26.74.0] - 2025-08-26

### Changed
- Updated jeap internal spring boot parent from 5.12.1 to 5.13.0 (Spring Boot 3.5.5)
- updated jeap-spring-boot-starters from 17.41.0 to 17.42.0
- updated jeap-messaging from 8.55.0 to 8.56.0
- updated jeap-messaging-outbox from 8.53.0 to 8.55.0
- updated jeap-messaging-sequential-inbox from 8.53.0 to 8.55.0
- updated jeap-crypto from 3.26.0 to 3.27.0
- updated jeap-spring-boot-roles-anywhere-starter from 1.2.0 to 1.3.0
- updated jeap-spring-boot-db-migration-starter from 17.38.0 to 17.39.0
- updated jeap-spring-boot-config-aws-starter from 17.38.0 to 17.39.0
- updated jeap-db-schema-publisher from 1.3.0 to 1.4.0
- updated jeap-spring-boot-vault-starter from 17.41.0 to 17.42.0
- updated jeap-server-sent-events from 1.5.0 to 1.6.0
- updated jeap-reaction-observer from 1.15.0 to 1.17.0
- updated jeap-spring-boot-tls-starter from 17.38.0 to 17.39.0

## [26.73.0] - 2025-08-14

### Changed
- Update parent from 5.12.0 to 5.12.1
- update jeap-spring-boot-tls-starter from 17.37.0 to 17.38.0
- update jeap-spring-boot-config-aws-starter from 17.37.0 to 17.38.0
- update jeap-spring-boot-db-migration-starter from 17.37.0 to 17.38.0
- update jeap-db-schema-publisher from 1.2.0 to 1.3.0
- update jeap-spring-boot-starters from 17.40.1 to 17.41.0
- update jeap-spring-boot-vault-starter from 17.40.1 to 17.41.0
- update jeap-crypto from 3.25.1 to 3.26.0
- update jeap-spring-boot-roles-anywhere-starter from 1.1.1 to 1.2.0
- update jeap-messaging from 8.53.1 to 8.54.0
- update jeap-server-sent-events from 1.4.2 to 1.5.0
- update jeap-reaction-observer from 1.14.1 to 1.15.0
- update jeap-messaging-outbox from 8.52.1 to 8.53.0
- update jeap-messaging-sequential-inbox from 8.52.1 to 8.53.0

## [26.72.1] - 2025-08-08
### Changed
- update jeap-spring-boot-starters from 17.40.0 to 17.40.1
- Make feature-policy header configurable in jeap-spring-boot-web-config-starter
- update jeap-starter from 17.40.0 to 17.40.1
- update jeap-server-sent-events from 1.4.0 to 1.4.1
- update jeap-spring-boot-vault-starter from 17.40.0 to 17.40.1
- update jeap-crypto from 3.25.0 to 3.25.1
- update jeap-messaging from 8.53.0 to 8.53.1
- update jeap-messaging-outbox from 8.52.0 to 8.52.1
- update jeap-server-sent-events from 1.4.1 to 1.4.2
- update jeap-messaging-sequential-inbox from 8.52.0 to 8.52.1
- update jeap-reaction-observer from 1.14.0 to 1.14.1

## [26.72.0] - 2025-08-05

### Changed
- Update parent from 5.11.0 to 5.12.0
- Updated Spring Boot from 3.5.3 to 3.5.4
- Updated maven-enforcer-plugin from 3.6.0 to 3.6.1
- Updated shedlock from 6.9.0 to 6.9.2
- Updated exec-maven-plugin from 3.5.0 to 3.5.1
- Updated aws.sdk from 2.31.76 to 2.32.14
- update jeap-spring-boot-tls-starter from 17.36.0 to 17.37.0
- update jeap-spring-boot-db-migration-starter from 17.36.0 to 17.37.0
- update jeap-spring-boot-config-aws-starter from 17.36.0 to 17.37.0
- updated springdoc-openapi from 2.8.6 to 2.8.9
- updated wiremock from 3.12.1 to 3.13.1
- update jeap-spring-boot-starters from 17.39.3 to 17.40.0
- updated logstash from 8.0 to 8.1
- update jeap-spring-boot-vault-starter from 17.39.3 to 17.40.0
- update jeap-crypto from 3.24.3 to 3.25.0
- update jeap-spring-boot-roles-anywhere-starter from 1.0.0 to 1.1.1
- update commons-compress from 1.27.1 to 1.28.0
- update jeap-messaging from 8.52.0 to 8.53.0
- update jeap-messaging-outbox from 8.51.0 to 8.52.0
- update jeap-starter from 17.39.3 to 17.40.0
- update jeap-server-sent-events from 1.3.2 to 1.4.0
- update jeap-messaging-sequential-inbox from 8.51.0 to 8.52.0
- update jeap-reaction-observer from 1.13.0 to 1.14.0
- update jeap-db-schema-publisher from 1.1.0 to 1.2.0

## [26.71.1] - 2025-07-30
### Changed
- update jeap-server-sent-events from 1.3.0 to 1.3.2

## [26.71.0] - 2025-07-25
### Changed
- update jeap-db-schema-publisher from 1.0.0 to 1.1.0
- Improve logging/tracing of DB schema upload process


## [26.70.0] - 2025-07-24
### Changed
- update jeap-messaging from 8.51.3 to 8.52.0
- Added jeap-spring-boot-roles-anywhere-starter support for aws msk
- update jeap-server-sent-events from 1.2.5 to 1.3.0
- update jeap-messaging-outbox from 8.50.3 to 8.51.0
- update jeap-reaction-observer from 1.12.3 to 1.13.0
- update jeap-messaging-sequential-inbox from 8.50.4 to 8.51.0

## [26.69.0] - 2025-07-24
### Added
- Added jeap-spring-boot-roles-anywhere-starter 1.0.0

## [26.68.2] - 2025-07-17
### Changed
- update jeap-messaging-sequential-inbox from 8.50.3 to 8.50.4
  - Bugfix: Pass original message headers to error handling service when buffered message processing fails

## [26.68.1] - 2025-07-09
### Changed
- update jeap-spring-boot-starters from 17.39.1 to 17.39.3
- ServletRequestSecurityTracer now properly handles non-REST requests (e.g., SOAP) by falling back to the request URI when the REST HandlerMapping pattern is not available.
- switch from deprecated org.springframework.boot.autoconfigure.security.oauth2.client.servlet.OAuth2ClientAutoConfiguration to org.springframework.boot.autoconfigure.security.oauth2.client.OAuth2ClientAutoConfiguration
- update jeap-spring-boot-vault-starter from 17.39.1 to 17.39.3
- update jeap-crypto from 3.24.1 to 3.24.3
- update jeap-server-sent-events from 1.2.2 to 1.2.5
- update jeap-messaging from 8.51.1 to 8.51.3
- update jeap-messaging-outbox from 8.50.1 to 8.50.3
- update jeap-messaging-sequential-inbox from 8.50.1 to 8.50.3
- update jeap-reaction-observer from 1.12.1 to 1.12.3

## [26.68.0] - 2025-07-07
### Added
-  Add jeap-db-schema-publisher 1.0.0

### Changed
- update jeap-spring-boot-starters from 17.39.0 to 17.39.1
- Make sure JeapPostgreSQLAWSDataSourceAutoConfig is evaluated before Spring's DataSourceAutoConfiguration
- update jeap-server-sent-events from 1.2.0 to 1.2.1
- update jeap-spring-boot-vault-starter from 17.39.0 to 17.39.1
- update jeap-crypto from 3.24.0 to 3.24.1
  DataSource bean conflicts.
- update jeap-messaging from 8.51.0 to 8.51.1
- Make sure JeapPostgreSQLAWSDataSourceAutoConfig is evaluated before Spring's DataSourceAutoConfiguration to avoid
  DataSource bean conflicts.
- update jeap-server-sent-events from 1.2.1 to 1.2.2
  DataSource bean conflicts.
- update jeap-messaging-outbox from 8.50.0 to 8.50.1
  DataSource bean conflicts.
- update jeap-messaging-sequential-inbox from 8.50.0 to 8.50.1
  DataSource bean conflicts.
- update jeap-reaction-observer from 1.12.0 to 1.12.1

## [26.67.0] - 2025-07-04

### Changed
- Update parent from 5.10.2 to 5.11.0
- update jeap-spring-boot-tls-starter from 17.35.0 to 17.36.0
- update jeap-spring-boot-config-aws-starter from 17.35.0 to 17.36.0
- update jeap-spring-boot-db-migration-starter from 17.35.0 to 17.36.0
- update jeap-spring-boot-starters from 17.38.0 to 17.39.0
- update jeap-spring-boot-vault-starter from 17.38.0 to 17.39.0
- update guava-testlib from 31.1-jre to 33.4.8-jre
- update jeap-crypto from 3.23.0 to 3.24.0
- update testcontainers from 1.21.0 to 1.21.3
- update protobuf-java from 4.30.2 to 4.31.1
- update maven.api from 3.9.9 to 3.9.10
- update org.eclipse.jgit from 7.2.0.202503040940-r to 7.3.0.202506031305-r
- update jeap-messaging from 8.49.1 to 8.51.0
- update schema-registry-serde from 1.1.23 to 1.1.24
- update avro-serializer from 7.9.0 to 7.9.2
- update jeap-messaging-sequential-inbox from 8.49.1 to 8.50.0
- update jeap-reaction-observer from 1.11.1 to 1.12.0
- update jeap-starter from 17.38.0 to 17.39.0
- update jeap-server-sent-events from 1.1.1 to 1.2.0
- Removed tomcat-embed-core as managed dependency
- update jeap-messaging-outbox from 8.49.1 to 8.50.0
- update jib-maven-plugin from 3.4.5 to 3.4.6

## [26.66.1] - 2025-06-30
### Changed
- update jeap-messaging from 8.49.0 to 8.49.1
- The logging in the MessageTypeRegistryVerifierMojo now respects the Maven logging configuration.
- update jeap-server-sent-events from 1.1.0 to 1.1.1
- update jeap-messaging-outbox from 8.49.0 to 8.49.1
- update jeap-reaction-observer from 1.11.0 to 1.11.1
- update jeap-messaging-sequential-inbox from 8.49.0 to 8.49.1

## [26.66.0] - 2025-06-30
### Changed
- update jeap-messaging from 8.47.1 to 8.49.0
- Support for privileged producer in message signature validation (for mirrormaker)
- update jeap-messaging-outbox from 8.48.2 to 8.49.0
- update jeap-reaction-observer from 1.10.1 to 1.11.0
- update jeap-messaging-sequential-inbox from 8.48.1 to 8.49.0
- update jeap-server-sent-events from 1.0.0 to 1.1.0

## [26.65.0] - 2025-06-25
### Changed
- add jeap-server-sent-events version 1.0.0

## [26.64.2] - 2025-06-24
### Changed
- update jeap-truststore-maven-plugin from 1.15.0 to 1.15.1
- Set the target directory in the clone command

## [26.64.1] - 2025-06-23
### Changed
- update jeap-messaging-outbox from 8.48.1 to 8.48.2
- Made SpringDataJpaDeferredMessageRepository public to fix a BeanCreationException during application startup.
  Spring Data JPA requires repository interfaces to be public when loaded via @EnableJpaRepositories from a different package or module.
- Note: Do not use, the jeap-truststore-maven-plugin in this version does not create the files correctly

## [26.64.0] - 2025-06-23
### Changed
- update jeap-truststore-maven-plugin from 1.9.0 to 1.15.0
- Note: Do not use, the jeap-truststore-maven-plugin in this version does not create the files correctly

## [26.63.1] - 2025-06-19
### Changed
- update jeap-messaging from 8.47.0 to 8.47.1
- Fix bug in message signing verifier, where certificate common and service name were twisted 
- update jeap-messaging.version from 8.47.0 to 8.47.1
- update jeap-reaction-observer from 1.10.0 to 1.10.1
- update jeap-messaging-outbox from 8.48.0 to 8.48.1
- Fix bug in message signing verifier, where certificate common and service name were twisted
- update jeap-messaging-sequential-inbox from 8.48.0 to 8.48.1

## [26.63.0] - 2025-06-18

### Changed
- Update parent from 5.10.1 to 5.10.2
- update jeap-spring-boot-tls-starter from 17.34.0 to 17.35.0
- update jeap-spring-boot-db-migration-starter from 17.34.0 to 17.35.0
- update jeap-spring-boot-config-aws-starter from 17.34.0 to 17.35.0
- update jeap-spring-boot-starters from 17.37.0 to 17.38.0
- update jeap-crypto from 3.22.1 to 3.23.0
- update jeap-messaging from 8.46.0 to 8.47.0
- update jeap-messaging-outbox from 8.47.0 to 8.48.0
- update jeap-messaging-sequential-inbox from 8.47.0 to 8.48.0
- update jeap-reaction-observer from 1.9.0 to 1.10.0

## [26.62.0] - 2025-06-18
### Changed
- update jeap-messaging from 8.45.0 to 8.46.0
- Overwrite commons-io version (2.11.0) from spring-kafka-test 3.3.6 with 2.19.0 (CVE-2024-47554)
- Overwrite commons-beanutils version (1.9.4) from spring-kafka-test 3.3.6 with 1.11.0 (CVE-2025-48734)
- update jeap-messaging.version from 8.45.0 to 8.46.0
- update jeap-messaging-sequential-inbox from 8.46.0 to 8.47.0
- update jeap-reaction-observer from 1.8.0 to 1.9.0
- update jeap-messaging-outbox from 8.46.0 to 8.47.0

## [26.61.0] - 2025-06-17

### Changed
- Update parent from 5.10.0 to 5.10.1
- update jeap-spring-boot-tls-starter from 17.33.0 to 17.34.0
- update jeap-messaging-sequential-inbox from 8.44.0 to 8.45.0
- update jeap-spring-boot-config-aws-starter from 17.33.0 to 17.34.0
- update jeap-spring-boot-starters from 17.36.0 to 17.37.0
- Update because to upload (central-publish) didn't work properly
- update jeap-crypto from 3.21.0 to 3.22.1
- update jeap-spring-boot-db-migration-starter from 17.33.0 to 17.34.0
- update jeap-messaging from 8.44.0 to 8.45.0
- update jeap-messaging-outbox from 8.44.0 to 8.46.0
- update jeap-messaging-sequential-inbox from 8.44.0 to 8.46.0
- update jeap-reaction-observer from 1.7.1 to 1.8.0

## [26.60.0] - 2025-06-16
### Changed
- update jeap-messaging-sequential-inbox from 8.43.0 to 8.44.0
  


## [26.59.0] - 2025-06-16
### Changed
- update jeap-messaging-outbox from 8.43.0 to 8.44.0
  


## [26.58.0] - 2025-06-13

### Changed
- Update parent from 5.9.0 to 5.10.0
- update jeap-spring-boot-tls-starter from 17.32.0 to 17.33.0
- update jeap-spring-boot-db-migration-starter from 17.32.0 to 17.33.0
- update jeap-spring-boot-config-aws-starter from 17.32.0 to 17.33.0
- update jeap-spring-boot-starters from 17.35.0 to 17.36.0
- update jeap-spring-boot-vault-starter.version from 17.35.0 to 17.36.0
- update jeap-crypto from 3.20.0 to 3.21.0
- update jeap-messaging from 8.42.0 to 8.44.0
- update jeap-crypto.version from 3.20.0 to 3.21.0
- update jeap-messaging.version from 8.43.0 to 8.44.0
- update jeap-messaging-sequential-inbox from 8.42.0 to 8.43.0
- update jeap-messaging-outbox from 8.42.0 to 8.43.0
- update jeap-reaction-observer from 1.5.0 to 1.7.1
  - Limit the amount of recorded reactions to a certain amount for resilience reasons
  - Avoid recording duplicate actions

## [26.57.0] - 2025-06-12
### Changed
- update jeap-reaction-observer from 1.3.0 to 1.4.0
- Reactions now group multiple actions occuring during a single trigger together.
- security-starter-test: removed spring-security-rsa dependency as its functionality is now included in spring-security
- update jeap-spring-boot-starters from 17.34.0 to 17.35.0
- update jeap-spring-boot-vault-starter.version from 17.34.0 to 17.35.0
- update jeap-crypto from 3.19.0 to 3.20.0
- update jeap-crypto.version from 3.19.0 to 3.20.0
- update jeap-messaging from 8.41.0 to 8.42.0
- update jeap-messaging.version from 8.41.0 to 8.42.0
- update jeap-reaction-observer from 1.4.0 to 1.5.0

## [26.56.0] - 2025-06-10
### Changed
- update jeap-messaging from 8.40.0 to 8.41.0
- The main branch name used by the MessageTypeRegistryVerifier plugin is now configurable. Defaults to 'master'.
- update jeap-messaging.version from 8.40.0 to 8.41.0
- update jeap-reaction-observer from 1.2.0 to 1.3.0

## [26.55.0] - 2025-06-04

### Changed
- Update parent from 5.8.1 to 5.9.0
- update jeap-messaging from 8.38.1 to 8.39.0
- SequentialInbox: Prevent parallel execution of housekeeping methods using SchedulerLock. Ensure the shedlock table exists if ShedLock is not already configured.
- update jeap-spring-boot-tls-starter from 17.31.0 to 17.32.0
- Project Name now required for uploads to Maven Central
- update jeap-spring-boot-starters from 17.32.0 to 17.34.0
- update jeap-crypto from 3.17.0 to 3.18.0
- Project Name now required for uploads to Maven Central
- update jeap-crypto from 3.18.0 to 3.19.0
- update jeap-spring-boot-vault-starter.version from 17.32.0 to 17.34.0
- update jeap-messaging from 8.39.0 to 8.40.0
- update jeap-crypto.version from 3.17.0 to 3.18.0
- Project Name now required for uploads to Maven Central
- update jeap-crypto.version from 3.18.0 to 3.19.0
- update jeap-spring-boot-vault-starter.version from 17.32.0 to 17.34.0
- update jeap-reaction-observer from 1.0.0 to 1.2.0
- update jeap-messaging.version from 8.39.0 to 8.40.0
- update jeap-crypto.version from 3.17.0 to 3.18.0
- Project Name now required for uploads to Maven Central
- update jeap-crypto.version from 3.18.0 to 3.19.0
- update jeap-spring-boot-vault-starter.version from 17.32.0 to 17.34.0
- update jeap-spring-boot-config-aws-starter from 17.31.0 to 17.32.0
- update jeap-spring-boot-db-migration-starter from 17.31.0 to 17.32.0

## [26.54.0] - 2025-05-26
### Added
- Add version management for jeap-reaction-observer-starter starting with version 1.0.0

## [26.53.0] - 2025-05-26
### Changed
- Update parent from 5.8.0 to 5.8.1
- update jeap-crypto from 3.16.0 to 3.17.0
- update jeap-messaging from 8.37.0 to 8.38.1
- update jeap-spring-boot-db-migration-starter from 17.30.0 to 17.31.0
- update jeap-spring-boot-tls-starter from 17.30.0 to 17.31.0
- update jeap-spring-boot-starters from 17.31.0 to 17.32.0
- update jeap-spring-boot-config-aws-starter from null object or invalid expression to 17.31.0

## [26.52.0] - 2025-05-26
### Changed
- update jeap-spring-boot-starters from 17.30.0 to 17.31.0
- Added a configuration option to the resource server configuration to disable the token introspection on the authorization server level.

## [26.51.0] - 2025-05-20
### Changed
- moved jeap-spring-boot-db-migration-starter, jeap-spring-boot-config-aws-starter and jeap-spring-boot-tls-starter to their own repositories
- update jeap-spring-boot-starters from 17.29.2 to 17.30.0

## [26.50.1] - 2025-05-16
### Changed
- update jeap-spring-boot-starters from 17.29.1 to 17.29.2
- Fixed resource server responding with 500 instead of 401 when the Bearer token had a parsing exception.

## [26.50.0] - 2025-05-14
### Changed
- update jeap-messaging from 8.36.0 to 8.37.0
- Add topic name to JeapKafkaMessageCallback methods

## [26.49.0] - 2025-05-09
### Changed
- update jeap-crypto from 3.15.0 to 3.16.0
- Support getting encrypted S3 objects by version ID in the crypto S3 template

## [26.48.1] - 2025-05-06
### Changed
- update jeap-spring-boot-starters from 17.29.0 to 17.29.1
- Avoid password re-encoding for actuator/prometheus endpoints. The previous behaviour would lead to failures on startup
  when a long plaintext was used as password for the prometheus/actuator endpoint due to the logic of the
  DelegatingPasswordEncoder in combination with https://github.com/spring-projects/spring-security/issues/16951

## [26.48.0] - 2025-05-01
### Changed
- update jeap-spring-boot-starters from 17.28.0 to 17.29.0
  - Added support for introspection of tokens in the resource server
- update jeap-messaging from 8.35.0 to 8.36.0
  - Invoke JeapKafkaMessageCallback methods when using transactions outbox / sequential inbox

## [26.47.0] - 2025-04-30
### Changed
- update jeap-messaging from 8.33.0 to 8.35.0
- update jeap-spring-boot-starters from 17.27.0 to 17.28.0
- update jeap-internal-spring-boot-parent from 5.7.0 to 5.8.0 (spring boot 3.4.5)
- update jeap-crypto from 3.14.0 to 3.15.0
- update jeap-truststore-maven-plugin from 1.8.0 to 1.9.0

## [26.46.0] - 2025-04-25
### Changed
- update jeap-messaging from 8.32.0 to 8.33.0
- Add JeapKafkaMessageCallback for clients interested in notifications on message send and consume 

## [26.45.0] - 2025-04-24
### Changed
- update jeap-messaging from 8.31.2 to 8.32.0
- Add contract exemptions for ReactionIdentifiedEvent and ReactionsObservedEvent
- Remove deprecated / unnecessary contract exemptions for process context service events

## [26.44.0] - 2025-04-23
### Changed
- update jeap-spring-boot-starters from 17.26.2 to 17.27.0
- Added configuration parameters for the introspection endpoints in the resource server properties

## [26.43.2] - 2025-04-15
### Changed
- update jeap-spring-boot-starters from 17.26.0 to 17.26.2
- Added a read and connect timeout (configurable) on the requests that fetch the JSON Web Key Set (JWKS) from an authorization server.

## [26.43.1] - 2025-04-03
### Changed
- update jeap-messaging from 8.31.1 to 8.31.2
- More logging information for signature subscriber certificates

## [26.43.0] - 2025-04-03
### Changed
- update jeap-spring-boot-starters from 17.25.0 to 17.26.0
- Set `management.observations.annotations.enabled=true` by default to enable annotations
  such as `@Timed` by default

## [26.42.1] - 2025-04-02
### Changed
- update jeap-messaging from 8.31.0 to 8.31.1
- Avoid logging constraint violation exception when two sequence instances are created at the same time


## [26.42.0] - 2025-04-01
### Changed
- Update parent from 5.6.1 to 5.7.0
- Update jeap-spring-boot-starters from 17.24.1 to 17.25.0
- Update springdoc-openapi from 2.7.0 to 2.8.6
- Update logstash from 7.2 to 8.0
- Update wiremock from 2.35.0 to 3.12.1, also change groupId from com.github.tomakehurst to org.wiremock
- Update java-cfenv-boot from 2.4.2 to 3.4.0
- Update jeap-crypto from 3.13.0 to 3.14.0
- Update testcontainers from 1.19.8 to 1.20.6
- Update jeap-messaging from 8.30.3 to 8.31.0
- Update jeap-crypto from 3.13.0 to 3.14.0
- Update avro-serializer from 7.7.2 to 7.9.0
- Update aws-msk-iam-auth from 2.3.0 to 2.3.1
- Update protobuf-java from 4.29.0 to 4.30.2
- Update org.eclipse.jgit.version from 7.1.0.202411261347-r to 7.2.0.202503040940-r
- Update maven-invoker from 3.2.0 to 3.3.0
- Update jib-maven-plugin from 3.4.4 to 3.4.5

## [26.41.3] - 2025-03-28
### Changed
- update jeap-messaging from 8.30.2 to 8.30.3
- Message Contract Annotation Processor: Avoid creating duplicate contracts for the same message type / topic combination
  when generating contracts from templates. 

## [26.41.2] - 2025-03-26
### Changed
- update jeap-messaging from 8.30.1 to 8.30.2
- Sequential Inbox: Fix naming of metrics and remove histogram config for the handle-message metric

## [26.41.1] - 2025-03-26
### Changed
- update jeap-messaging from 8.30.0 to 8.30.1
- Removed unique constraint definition in entity SequenceInstance

## [26.41.0] - 2025-03-21
### Changed
- update jeap-messaging from 8.29.0 to 8.30.0
- The sequential inbox configuration now supports defining subtypes
  - This allows to define a sequence for different subtypes of the same avro message type

## [26.40.1] - 2025-03-20
### Changed
- update jeap-spring-boot-starters from 17.24.0 to 17.24.1
- Fixed problems with S3 client on RHOS, by setting AwsS3V4Signer

## [26.40.0] - 2025-03-19
### Changed
- update jeap-messaging from 8.28.0 to 8.29.0
- Improved: The `Pessimistic Lock` around the inbox for a context no longer blocks Kafka partitions containing records that could already be processed.
- Processing or buffering these records can now occur before the `Pessimistic Lock`.

## [26.39.0] - 2025-03-19
### Changed
- update jeap-spring-boot-starters from 17.23.0 to 17.24.0
- The "health" metric is updated asycnchronously to avoid evaluting the health indicators for every metric update
  - jeap.health.metric.update-rate-seconds is set to 120 by default. Set to -1 to disable the health metric.


## [26.38.0] - 2025-03-18
### Changed
- update jeap-messaging from 8.27.2 to 8.28.0

## [26.37.2] - 2025-03-14
### Changed
- update jeap-messaging from 8.27.1 to 8.27.2

## [26.37.1] - 2025-03-14
### Changed
- update jeap-messaging from 8.27.0 to 8.27.1

## [26.37.0] - 2025-03-14
### Changed
- update jeap-messaging from 8.26.0 to 8.27.0

## [26.36.0] - 2025-03-11
### Changed
- update jeap-spring-boot-starters from 17.22.0 to 17.23.0

## [26.35.0] - 2025-03-10
### Changed
- update jeap-spring-boot-starters from 17.21.0 to 17.22.0

## [26.34.0] - 2025-03-07
### Changed
- update jeap-crypto from 3.12.0 to 3.13.0
- update jeap-messaging from 8.25.0 to 8.26.0
  - Minor bugfixes in message signing
- Removed conflicting versions of the Amazon Corretto Crypto Provider (ACCP) that could lead to the ACCP being disabled

## [26.33.0] - 2025-03-06
### Changed
- update jeap-messaging from 8.24.0 to 8.25.0

## [26.32.0] - 2025-03-06
### Changed
- Update parent from 5.5.5 to 5.6.0
- update jeap-spring-boot-starters from 17.20.0 to 17.21.0
- update jeap-messaging from 8.23.0 to 8.24.0
- update jeap-crypto from 3.11.0 to 3.12.0
- update jeap-truststore-maven-plugin from 1.6.0 to 1.8.0

## [26.31.0] - 2025-03-05
### Changed
- update jeap-messaging from 8.22.0 to 8.23.0

## [26.30.0] - 2025-03-05
### Changed
- update jeap-crypto from 3.10.1 to 3.11.0
- update jeap-spring-boot-starters from 17.18.0 to 17.19.0
- Update parent from 5.5.4 to 5.5.5

## [26.29.0] - 2025-03-05
### Changed
- update jeap-messaging from 8.21.0 to 8.22.0
- Add sequential inbox: provides a way to consume messages in a defined sequential order

## [26.28.0] - 2025-03-04
### Changed
- update jeap-messaging from 8.20.0 to 8.21.0
- Add support for the validation of signed kafka record values and keys.
- Update parent from 5.5.3 to 5.5.4

## [26.27.0] - 2025-02-28
### Changed
- update jeap-spring-boot-starters from 17.17.0 to 17.18.0
- Add new rest endpoint 'current-user' to retrieve the information associated with the authenticated user from the current access token

## [26.26.0] - 2025-02-18
### Changed
- update jeap-messaging from 8.18.0 to 8.20.0
- Preserve Signature headers for EHS (Error Handling Service).

## [26.25.0] - 2025-02-14
### Changed
- update jeap-messaging from 8.17.0 to 8.18.0
- Add support for signing kafka record values and keys.


## [26.24.2] - 2025-02-13
### Changed
- update jeap-spring-boot-internal-parent to 5.5.4 (updated maven-gpg-plugin version)

## [26.24.1] - 2025-02-13
### Changed
- update jeap-crypto from 3.10.0 to 3.10.1
- Improve platform support (ex. aarch64) by providing Corretto Crypto Provider implementations for all available platforms
- Make Corretto Crypto Provider optional at runtime

## [26.24.0] - 2025-02-12
### Changed
- update jeap-messaging from 8.16.0 to 8.17.0
- Add support for custom messagetype pom templates in the jeap-messaging-avro-maven-plugin
- Add configuration option for maven profile when publishing messagetypes on the trunk 
- Pass proxy properties to invoked maven instance when publishing messagetypes


## [26.23.1] - 2025-02-12
### Changed
- Upgraded the jeap-internal-spring-boot-parent to version 5.5.3

## [26.23.0] - 2025-02-07
### Changed
- publish to maven central
- spring boot patch upgrade to 3.4.2

## [26.22.4] - 2025-02-05
### Changed
- update jeap-messaging from 8.13.2 to 8.14.0
- Added possibility to find unused imports in IDL (Avro) files.

## [26.22.4] - 2025-01-21
### Changed
- update jeap-spring-boot-starters from 17.15.0 to 17.15.1
- Update spring-security-rsa from 1.0.9.RELEASE to 1.1.5

## [26.22.3] - 2025-01-10
### Changed
- update jeap-messaging from 8.13.1 to 8.13.2
- Added method to ensure a consumer contract just by the message type name in the ContractValidator interface.


## [26.22.3] - 2025-01-10

### Changed

- update jeap-messaging from 8.13.1 to 8.13.2

## [26.22.2] - 2025-01-07

### Changed

- update jeap-messaging from 8.13.0 to 8.13.1

## [26.22.1] - 2025-01-06

### Changed

- update jeap-messaging from 8.12.0 to 8.13.0

## [26.22.0] - 2024-12-31

### Changed

- Update parent from 5.4.0 to 5.4.1
- update jeap-messaging from 8.11.0 to 8.12.0
- update jeap-crypto from 3.7.0 to 3.8.0
- update jeap-spring-boot-starters from 17.14.0 to 17.15.0

## [26.21.1] - 2024-12-19

### Changed

- update jeap-truststore-maven-plugin to 1.3.2

## [26.21.0] - 2024-12-19

### Changed

- upgrade to spring boot 3.4.0
- update jeap-messaging from 8.10.1 to 8.11.0
- update jeap-crypto from 3.6.1 to 3.7.0
- update jeap-spring-boot-starters from 17.12.1 to 17.13.0
- credential scan (trufflehog)

## [26.20.0] - 2024-12-12

### Changed

- update jeap-messaging from 8.9.0 to 8.10.0
- update jeap-spring-boot-starters from 17.11.0 to 17.12.0
- update jeap-crypto from 3.5.0 to 3.6.0
- Configure trivy scan for all branches

## [26.19.0] - 2024-12-09

### Changed

- Prepare repository for Open Source distribution

## [26.18.0] - 2024-12-06
### Changed
- Update jeap-spring-boot-starters from 17.10.1 to 17.11.0
- Update parent from 5.2.5 to 5.3.0 
- Update jeap-messaging from 8.8.2 to 8.9.0
- Update jeap-crypto from 3.4.0 to 3.5.0
- Prepare repository for Open Source distribution

## [26.17.2] - 2024-12-05
### Changed
- Added automated check of third party library licenses to build pipeline
- Updated THIRD-PARTY-LICENSES.md

## [26.17.1] - 2024-12-03
### Changed
- update jeap-spring-boot-starters from 17.10.0 to 17.10.1
- update jeap-messaging from 8.8.1 to 8.8.2
- Fixed a bug in jeap-spring-boot-tx starter that didn't update the current thread state when getting a transaction fails
- Improved Kafka embedded tests to be more stable

## [26.17.0] - 2024-11-21
### Changed
- update jeap-spring-boot-starters from 17.9.2 to 17.10.0
- Enhanced RestRequestLogger to include protocol information (HTTP Version) in log entries
- update jeap-messaging from 8.8.0 to 8.8.1
- Restricted the sizes on the composite primary key fields in the idempotent_processing table to comply with
  requirements of the AWS Database Migration Service.

## [26.16.2] - 2024-11-18
### Changed
- update jeap-spring-boot-starters from 17.9.1 to 17.9.2
- Fixing a wrong value for header 'Strict-Transport-Security'


## [26.16.1] - 2024-11-15
### Changed
- update all dependencies to latest versions which include license definitions in the pom.xml

## [26.16.0] - 2024-11-14
### Changed
- update jeap-spring-boot-starters from 17.8.0 to 17.9.1
- In AWS RDS Starter is now the usage of the AWS Advanced JDBC wrapper enabled by default
- Prepare repository for Open Source distribution

## [26.15.1] - 2024-11-13
### Changed
- Added urls / developers / license to pom.xml

## [26.15.0] - 2024-11-12
### Changed
- update jeap-messaging from 8.6.0 to 8.7.0
- Added a stack trace hash to the message processing failed event.

## [26.14.0] - 2024-11-12
### Changed
- update jeap-messaging from 8.5.0 to 8.6.0
  - License definition & license plugins
  - Moved avro compiler and validator classes into separate modules to avoid dependencies on the maven plugin to re-use
    the classes in other modules / services
- update jeap-internal-spring-boot-parent from 5.2.1 to 5.2.2 (use default phase for running the license plugin)

## [26.13.0] - 2024-11-11
### Changed
- update jeap-messaging from 8.4.0 to 8.5.0
- Update dependencies
  - org.codehaus.mojo:build-helper-maven-plugin from 3.0.0 to 3.6.0
  - org.apache.maven.shared:maven-invoker from 3.2.0 to 3.3.0
  - org.apache.commons:commons-text from 1.9 to 1.12
  - org.apache.maven.plugin-tools:maven-plugin-annotations from 3.6.0 to 3.15.1
  - org.junit-pioneer:junit-pioneer from 2.0.1 to 2.3.0
  - com.google.jimfs:jimfs from 1.2 to 1.3.0
  - net.logstash.logback:logstash-logback-encoder from 5.2 to 5.3
  - org.awaitility:awaitility from 4.2.0 to 4.2.2
  - com.github.java-json-tools:json-schema-validator from 2.2.12 to 2.2.14
  - org.skyscreamer:jsonassert from 1.5.0 to 1.5.3
  - jeap-crypto from 3.1.0 to 3.3.0
  - maven.api from 3.6.2 to 3.9.9
  - aws-msk-iam-auth from 2.1.1 to 2.2.0
  - schema-registry-serde from 1.1.20 to 1.1.21
  - org.eclipse.jgit from 6.0.0.202111291000-r to 6.10.0.202406032230-r
  - org.apache.commons:commons-compress from 1.26.1 to 1.27.1
  - removed com.github.tomakehurst

## [26.12.0] - 2024-11-08
### Changed
- update jeap-crypto from 3.2.1 to 3.3.0
- Update parent from 5.2.0 to 5.2.1

## [26.11.0] - 2024-11-08
### Changed
- update jeap-spring-boot-starters from 17.6.1 to 17.8.0
  - New metric jeap_rest_endpoint_without_jwt to list all requests without jwt authentication

## [26.10.0] - 2024-11-08
### Changed
- update jeap-messaging from 8.3.0 to 8.4.0
- Update parent from 5.1.1 to 5.2.1

## [26.9.0] - 2024-11-07
### Changed
- Update parent from 5.2.0 to 5.2.1

## [26.8.2] - 2024-11-07
### Changed
- update jeap-spring-boot-starters from 17.6.0 to 17.6.1
- remove FlywayConfigurationCustomizer bean in order to enable other callback beans

## [26.8.1] - 2024-11-07
### Changed
- moved maven-license-plugin to profile that is not active by default to avoid inheritance by default

## [26.8.0] - 2024-11-06
### Changed
- update jeap-spring-boot-starters from 17.5.3 to 17.6.0
- The JeapOAuth2RestClient/WebclientBuilderFactory methods now check the provided client registration ids and throw an
  IllegalArgumentException if there is no client configured for the given id. This helps to identify configuration errors
  already during application startup.

## [26.7.1] - 2024-11-06
### Changed
- update jeap-spring-boot-starters from 17.5.2 to 17.5.3 (added org.postgresql dependency to jeap-spring-boot-db-migration-starter)

## [26.7.0] - 2024-11-05
### Changed
- update internal parent to 5.2.0 (management of license plugins)
- increase patch version of starters, crypto and truststore plugin (added license information)
- increase patch version of jib-maven-plugin
- removed config validator plugin (deprecated, CF-specific)

## [26.6.1] - 2024-11-04
### Changed
- update jeap-spring-boot-starters from 17.5.0 to 17.5.1
- Fixed wrong property value

## [26.6.0] - 2024-11-04
### Changed
- update jeap-spring-boot-starters from 17.4.0 to 17.5.0
- Improved Postgres AWS RDS starter to optionally use the AWS Advanced JDBC Driver

## [26.5.0] - 2024-10-31

### Changed

- update jeap-internal-spring-boot-parent from 5.1.0 to 5.1.1
- update jeap-spring-boot-starters from to 17.3.0 to 17.4.0
- update jeap-messaging from 8.2.1 to 8.3.0
- update jeap-crypto from 3.1.0 to 3.2.0

## [26.4.1] - 2024-10-24
### Changed
- update jeap-messaging from 8.2.0 to 8.2.1
  - The transactional outbox's message relay process now relays messages persisted for a no longer configured cluster to
  the default cluster while respecting a default producer cluster override in such cases if configured.

## [26.4.0] - 2024-10-17
### Changed
- update jeap-messaging from 8.1.1 to 8.2.0
- Update avro to 1.12.0, avro-serializer to 7.7.1 (fixes CVE-2024-47561)

## [26.3.1] - 2024-09-23

### Changed
- update jeap-messaging from 8.1.0 to 8.1.1

## [26.3.0] - 2024-09-20

### Changed
- update jeap-internal-spring-boot-parent from 5.0.0 to 5.1.0
- update jeap-spring-boot-starters from to 17.2.4 to 17.3.0
- update jeap-messaging from 8.0.0 to 8.1.0
- update jeap-crypto from 3.0.0 to 3.1.0

## [26.2.3] - 2024-09-18
### Changed
- update jeap-spring-boot-starters from 17.2.3 to 17.2.4
- Setting "try it out" to true for Swagger UI

## [26.2.2] - 2024-09-17
### Changed
- update jeap-spring-boot-starters from 17.2.2 to 17.2.3
- Fix missing '$' in database name property for read replicas

## [26.2.1] - 2024-09-13
### Changed
- update jeap-spring-boot-starters from 17.2.1 to 17.2.2
  - Fix bean post processor eagerly initializing monitoring beans before the application context is fully initialized

## [26.2.0] - 2024-09-12
### Changed
- update jeap-spring-boot-starters from 17.1.0 to 17.2.1
  - DB transaction metric counts read replica transactions separately from read-write transactions
  - AWS RDS read replica routing is now activated explicitly using an annotation (@TransactionalReadReplica)

## [26.1.0] - 2024-09-10
### Changed
- update jeap-spring-boot-starters from 17.0.0 to 17.1.0
  - removed configurable plaintext metrics format only because it is no longer necessary

## [26.0.0] - 2024-09-06
### Changed
- update jeap-internal-spring-boot-parent from 4.11.1 to 5.0.0 (java 21)
- update jeap-spring-boot-starters from 16.4.0 to 17.0.0 (java 21)
- update jeap-messaging from 7.22.0 to 8.0.0 (java 21)
- update jeap-crypto from 2.14.0 to 3.0.0 (java 21)

## [25.7.0] - 2024-09-04
### Changed
- update jeap-spring-boot-starters from 16.3.0 to 16.4.0
  - postgresql-aws: add new metric to count read-only and read-write transactions 
  - postgresql-aws: configure default hikari settings
  - postgresql-aws: set replica db-name to database-name

## [25.6.0] - 2024-08-29
### Changed
- update jeap-messaging from 7.21.0 to 7.22.0
  - Add a transactionId to contract-maven-plugin to identify uploads of the same transaction

## [25.5.0] - 2024-08-29
### Changed
- update jeap-messaging from 7.20.0 to 7.21.0
  - Added an optional user field to the jEAP message interface and the avro definitions.
  - Added logging of the user id for incoming and outgoing messages.

## [25.4.0] - 2024-08-22
### Changed
- update jeap-spring-boot-starters from 16.2.0 to 16.3.0
  - Fix dependency version metrics for image-based jEAP apps

## [25.3.2] - 2024-08-21
### Changed
- update jeap-spring-boot-internal-parent to 4.11.1 (add version entries to jar manifest) 

## [25.3.1] - 2024-08-14
### Changed
- update jeap-spring-boot-starters from 16.1.2 to 16.1.3
- The start up migrate mode is enabled per default, if the Plattform is not Kubernetes for jeap-spring-boot-db-migration-starter. 

## [25.3.0] - 2024-08-07
### Changed
- update jeap-spring-boot-internal-parent from 4.10.0 to 4.11.0
  - always use maven project version (after applying versioning strategy for branch) as pacticipant version 
  - spring boot 3.3.1 -> 3.3.2

## [25.2.2] - 2024-08-06
### Changed
- update jeap-spring-boot-starters from 16.1.1 to 16.1.2
- jeap-spring-boot-vault-starter should be disabled, if the application is the init migration job.

## [25.2.1] - 2024-07-31
### Changed
- update jeap-spring-boot-starters from 16.1.0 to 16.1.1
- jeap-spring-boot-vault-starter: Extend RHOS/Kubernetes authentication for the use of vault core

## [25.2.0] - 2024-07-29
### Changed
- update jeap-spring-boot-starters from 16.0.0 to 16.1.0
- jeap-spring-boot-vault-starter: Extend RHOS/Kubernetes authentication for Vault

### Added
- jeap-spring-boot-vault-starter: Platform Dependent Config Loggers 

## [25.1.0] - 2024-07-18
### Changed
- update jeap-crypto from 2.12.0 to 2.13.0
- Update jeap-messaging to 7.19.0.

## [25.0.0] - 2024-06-25
### Changed
- Update jeap-spring-boot-starters to 16.0.0
- Added jeap spring boot object storage starter.
- Update jeap-messaging to 7.18.0.

## [24.5.0] - 2024-07-15
### Changed
- update jeap-internal-parent from 4.9.0 to 4.10.0 (Upgrade to Spring boot 3.3.1)
- updated jeap-spring-boot starters from 15.2.0 to 15.3.0

## [24.4.1] - 2024-07-15
### Changed
- update jeap-spring-boot-starters from 15.2.0 to 15.2.1
- Shut down the init container immediately after the migration without loading any further context. Prevents connection to other systems.

## [24.4.0] - 2024-07-03
### Changed
- update jeap-internal-parent from 4.8.3 to 4.9.0 (set deployAtEnd=true by default for the maven deploy plugin)

## [24.3.1] - 2024-07-03
### Changed
- update jeap-messaging from 7.16.0 to 7.16.1
- little correction in the handling of truststore parameters

## [24.3.0] - 2024-07-03
### Changed
- update jeap-messaging from 7.15.0 to 7.16.0
- Support for mutual authentication (ssl), this is needed on RHOS

## [24.2.0] - 2024-07-01
### Changed
- update jeap-messaging from 7.14.0 to 7.15.0
  - Transactional outbox: change the default retention duration of sent items from 7 to 2 days
  - Transactional outbox: add new metric outbox_messages_ready_to_be_sent

## [24.1.0] - 2024-06-28
### Changed
- update jeap-spring-boot-starters from 15.1.0 to 15.2.0
  - Update springdoc to 2.5.0

## [24.0.1] - 2024-06-25
### Fixed
- Fixed jeap database migration starter.

## [24.0.0] - 2024-06-25
### Changed
- update jeap-spring-boot-starters from 15.0.0 to 15.1.0
- Add support for rhos log format.
- Added jeap database migration starter.

## [23.23.0] - 2024-06-24
### Changed
- update jeap-messaging from 7.13.0 to 7.14.0
- Avro-Maven-Plugin: the property enableDecimalLogicalType of avro compiler is configurable

## [23.22.1] - 2024-06-12
### Changed
- update jeap-spring-boot-starters from 14.15.0 to 14.15.1
	- Ignore exceptions due to HikariConfig modification attempts, usually triggered by AppConfig config updates.

## [23.22.0] - 2024-06-06
### Changed
- update jeap-spring-boot-starters from 14.14.0 to 14.15.0
	- Configurable plaintext metrics format only that the actual prometheus instance on RHOS is able to understand it

## [23.21.0] - 2024-06-05
### Changed
- update jeap-spring-boot-starters from 14.13.0 to 14.14.0
	- Simplification of jeap postgresql aws starter properties
	- Now the replica database must be explicitly activated with 'jeap.datasource.replica.enabled=true'

## [23.20.0] - 2024-05-17
### Changed
- update jeap-spring-boot-starters from 14.12.0 to 14.13.0
	- Add common-platform to the default list of configurations read in AWS AppConfig

## [23.19.0] - 2024-05-16
### Changed
- update jeap-messaging from 7.12.1 to 7.13.0
  - Changed the @TestKafkaListener to use its own consumer group id by default: ${spring.application.name:testapp}-test.

## [23.18.0] - 2024-05-14
### Changed
- update jeap-spring-boot-starters from 14.11.0 to 14.12.0
  - Log aws appConfig startup exceptions to system out (no logger is available before the startup)

## [23.17.0] - 2024-05-06
### Changed
- Spring Boot 3.2.5 upgrade
- update jeap-spring-boot-starters from 14.10.0 to 14.11.0
- update jeap-messaging from 7.11.0 to 7.12.1
- update jeap-crypto from 2.10.0 to 2.11.0

## [23.16.0] - 2024-04-26
### Changed
- update jeap-messaging from 7.10.0 to 7.11.0
  - registry-maven-plugin: for the jeap system, the system prefix in message names is not mandatory

## [23.15.0] - 2024-04-16
### Changed
- update jeap-spring-boot-starters from 14.9.0 to 14.10.0
  - Logging Starter: Add taskDefinitionVersion for AWS-Cloudwatch logs

## [23.14.0] - 2024-04-04
### Changed
- update jeap-messaging from 7.9.2 to 7.10.0
  - Added property jeap.messaging.kafka.cluster.producer.default-producer-cluster-override
    to mark a kafka cluster as the default cluster to produce messages to.

## [23.13.0] - 2024-04-02
### Changed
- manage jib-maven-plugin with version 3.4.1

## [23.12.1] - 2024-03-28
### Changed
- update jeap-messaging from 7.9.1 to 7.9.2
- Fixed a problem that would avoid starting applications when no BraveAutoConfiguration was found in classpath

## [23.12.0] - 2024-03-28
### Changed
- Spring Boot 3.2.4 upgrade
- update jeap-spring-boot-starters from 14.7.0 to 14.9.0
  - Enable traceId propagation for reactor by default
  - Remove sleuth old configuration (spring boot 2)
- update jeap-crypto from 2.9.2 to 2.10.0
- update jeap-messaging from 7.8.0 to 7.9.1

## [23.11.1] - 2024-03-26
### Changed
- update jeap-messaging from 7.8.0 to 7.8.1
  - Under some circumstances tracing for Kafka listener wasn't working

## [23.11.0] - 2024-03-25
### Changed
- update jeap-messaging from 7.7.1 to 7.8.0
  - MessageProcessingFailedEvent: the stackTrace in payload is truncated if it is larger than the maximum length defined

## [23.10.5] - 2024-03-21
### Changed
- update jeap-messaging from 7.7.0 to 7.7.1
  - Throwing more specific exceptions in the idempotent message handler.

## [23.10.4] - 2024-03-11
### Changed
- update jeap-crypto from 2.9.1 to 2.9.2
  - Only require escrow key for AWS KMS at startup when keys are configured
  - Add exclusion for apache HTTP client to s3 module

## [23.10.3] - 2024-03-11
### Changed
- Upgraded jeap internal parent to 4.8.1 (fixing pact consumer tests for clients using connection caching)

## [23.10.2] - 2024-03-07
### Changed
- Added version management for the jeap-spring-boot-featureflag-starter
- Added version management for the jeap-crypto-aws-kms-starter

## [23.10.1] - 2024-03-06
### Changed
- update jeap-crypto from 2.9.0 to 2.9.1
  - Add metrics for key usage

## [23.10.0] - 2024-03-05
### Changed
- Upgraded jeap internal parent to 4.8.0 (spring boot 3.2.3)
- Upgraded jeap messaging to 7.7.0 (internal parent 4.8.0, legacy message encryption upgraded from bcprov-jdk15on to bcprov-jdk18on )
- Upgraded jeap starters to 14.7.0 (internal parent 4.8.0)
- Upgraded jeap crypto to 2.9.0 (internal parent 4.8.0)

## [23.9.2] - 2024-02-29
### Changed
- update jeap-messaging from 7.6.0 to 7.6.1
  - Added more integration tests for self-message case

## [23.9.1] - 2024-02-28
### Changed
- remove version management for jeap-process-archive-reader as the library is now based on the jeap parent

## [23.9.0] - 2024-02-28
### Changed
- update jeap-messaging from 7.5.0 to 7.6.0
  - Message deserializers (AWS Glue) are now instantiated for each message listener
- Target type in deserializers can be overridden

## [23.8.0] - 2024-02-27
### Changed
- update jeap-messaging from 7.4.0 to 7.5.0
  - jEAP messaging Avro Maven plugin now generates additional artifacts with classifiers to enable message evolution for
  messages sent to same service

## [23.7.0] - 2024-02-27
### Changed
- update jeap-crypto from 2.7.0 to 2.8.0
  - Add escrow key support for AWS KMS

## [23.6.1] - 2024-02-26
### Changed
- update jeap-spring-boot-starters from 14.6.0 to 14.6.1
  - Fixed JeapOAuth2IntegrationTestClientConfiguration also requiring webflux for RestClient only test configurations.

## [23.6.0] - 2024-02-21
### Changed
- update jeap-messaging from 7.3.0 to 7.4.0
  - Make jEAP messaging infrastructure beans / interceptors work more seamlessly with non-jEAP avro messages

## [23.5.0] - 2024-02-19
### Changed
- update jeap-messaging from 7.2.0 to 7.3.0
  - The compatibility mode in the message type descriptor is defined and validated for each message type version

## [23.4.0] - 2024-02-16
### Changed
- updated jeap-internal-spring-boot-parent from 4.6.1 to 4.7.0 (Added Maven Enforcer Plugin)

## [23.3.0] - 2024-02-15
### Changed
- update jeap-messaging from 7.1.0 to 7.2.0
  - Message deserializers are now instantiated for each message listener
- Target type in deserializers can be overridden

## [23.2.0] - 2024-02-15
### Changed
- update jeap-messaging from 7.0.1 to 7.1.0
  - Update encryption / decryption to be able to handle multiple key management system technologies
- update jeap-crypto from 2.4.0 to 2.7.0
  - Add AWS KMS starter

## [23.1.2] - 2024-02-09
### Changed
- update jeap-messaging from 7.0.0 to 7.0.1
  - Fix git tags comparison in avro-maven-plugin for the message-type-registry


## [23.1.1] - 2024-02-07
### Changed
- updated jeap-internal-spring-boot-parent from 4.6.0 to 4.6.1 (pact jvm upgrade to 4.6.6)
- added missing dependency version management for jeap-spring-boot-tls-starter

## [23.1.0] - 2024-02-06
### Changed
- update jeap-spring-boot-starters from 14.5.0 to 14.6.0
  - Add FrontendRouteRedirectExceptionHandler for server-side SPA routing

## [23.0.0] - 2024-02-02
### Changed
- update jeap-messaging from 6.5.0 to 7.0.0 (removed support for messaging v1)

## [22.8.0] - 2024-02-01
### Changed
- update jeap-spring-boot-starters from 14.4.0 to 14.5.0
- Adding a new starter jeap-spring-boot-tls-starter that will automatically enable TLS on the Spring Boot embedded
  webserver using a self-signed certificate created on the fly at start-up.

## [22.7.0] - 2024-02-01
### Changed
- upgraded to jeap-internal-spring-boot-parent version 4.6.0 (managing bouncy castle dependency version)

## [22.6.0] - 2024-02-01
### Changed
- add new dependency jeap-process-archive-reader 1.0.0

## [22.5.0] - 2024-01-25
### Changed
- update jeap-spring-boot-starters from 14.3.0 to 14.4.0 (spring boot 3.2.2)
- update jeap-messaging from 6.4.0 to 6.5.0 (spring boot 3.2.2)
- update jeap-crypto from 2.3.0 to 2.4.0 (spring boot 3.2.2)

## [22.4.0] - 2024-01-25
### Changed
- update jeap-internal-spring-boot-parent from 4.4.1 to 4.5.0
  - Upgraded spring boot from 3.2.1 to 3.2.2

## [22.3.0] - 2024-01-23
### Changed
- update jeap-spring-boot-starters from 14.2.3 to 14.3.0
  - Split configuration of postgresql-aws-starter to enable transaction checking independently of environment
- Postgresql-aws-starter DataSource configuration is disabled by default and must be manually enabled via jeap.postgresql.aws.enabled=true

## [22.2.3] - 2024-01-23
### Changed
- update jeap-internal-spring-boot-parent from 4.4.0 to 4.4.1
- update jeap-spring-boot-starters from 14.2.2 to 14.2.3
  - add OAuth2RestClientConfiguration to DisableJeapOAuth2ClientConfiguration

## [22.2.2] - 2024-01-22
### Changed
- update jeap-spring-boot-starters from 14.2.1 to 14.2.2
  - define new property jeap.config.client.fail-fast in order to configure the spring property spring.cloud.config.fail-fast

## [22.2.1] - 2024-01-22
### Changed
- update jeap-spring-boot-starters from 14.2.0 to 14.2.1
  - Fixed NPE on calls to /api-docs/Actuator

## [22.2.0] - 2024-01-18
### Changed
- update jeap-spring-boot-starters from 14.1.0 to 14.2.0
  - Support for the OAuth2 client credentials flow using the RestClient
  - Add APPLICATION_NAME_HEADER (JEAP-APPLICATION-NAME) as default header in RestClientBuilder

## [22.1.0] - 2024-01-16
### Changed
- update jeap-internal-spring-boot-parent from 4.3.2 to 4.4.0
- update jeap-spring-boot-starters from 14.0.0 to 14.1.0
- update jeap-messaging from 6.3.2 to 6.4.0
- update jeap-crypto from 2.2.0 to 2.3.0

## [22.0.0] - 2024-01-08
### Changed
- update jeap-spring-boot-starters from 13.11.0 to 14.0.0 (no bootstrap)
- update jeap-messaging from 6.3.1 to 6.3.2
- update jeap-crypto from 2.1.0 to 2.2.0 (no bootstrap)

## [21.3.3] - 2024-01-05
### Changed
- update jeap-messaging from 6.3.1 to 6.3.2
  - Exclude swagger annotations dependency from confluent schema registry client due to conflicts

## [21.3.2] - 2024-01-04
### Changed
- update jeap-internal-spring-boot-parent from 4.3.1 to 4.3.2 (maven-compiler-plugin)

## [21.3.1] - 2023-12-28
### Changed
- update jeap-messaging from 6.3.0 to 6.3.1
  - Make KafkaProperties safe to use when refreshing properties
- Allow mixing legacy and multi-cluster kakfa properties for migration use cases

## [21.3.0] - 2023-12-22
### Changed
- update jeap-messaging from 6.2.1 to 6.3.0
  - Upgrade avro to 1.11.3, avro-serializer to 7.5.1


## [21.2.2] - 2023-12-20
### Changed
- update jeap-internal-spring-boot-parent from 4.3.0 to 4.3.1 (ready for java 21)

## [21.2.1] - 2023-12-15
### Changed
- update jeap-messaging from 6.2.0 to 6.2.1
  - Embedded kafka properties take precedence if embedded kafka is active


## [21.2.0] - 2023-12-14
### Changed
- update jeap-spring-boot-starters from 13.10.6 to 13.11.0 (spring boot 3.2)
- update jeap-messaging from 6.1.0 to 6.2.0 (spring boot 3.2)
- update jeap-internal-spring-boot-parent from 4.2.0 to 4.3.0 (spring boot 3.2)
- update jeap-crypto from 2.0.1 to 2.1.0 (spring boot 3.2)

## [21.1.0] - 2023-12-13
### Changed
- update jeap-messaging from 6.0.6 to 6.1.0
  - Added basic support for reactive Kafka (multi-cluster)

## [21.0.8] - 2023-12-12
### Changed
- update jeap-trustore-maven-plugin from 1.0.0 to 1.0.2
    - Adds support for offline mode

## [21.0.7] - 2023-12-12
### Changed
- update jeap-spring-boot-starters from 13.10.5 to 13.10.6
  - Setting https as protocol for Swagger Server Base URL when not in localhost. This is primarily used on architectures
  where the microservice is behind a load balancer or reverse proxy enforcing https

## [21.0.6] - 2023-12-11
### Changed
- update jeap-crypto from 2.0.0 to 2.0.1
  - Fixed: JeapCryptoStringConverter supports encryption/decryption of empty string

## [21.0.5] - 2023-12-08
### Changed
- update jeap-messaging from 6.0.5 to 6.0.6
  - Set kafka admin instance for cluster on KafkaTemplate
- update jeap-spring-boot-starters from 13.10.4 to 13.10.5
  - Add DefaultCredentialsProvider bean to JeapAWSAppConfigAutoConfig to avoid applying the default AWS credentials
    provider autoconfiguration from io.awspring.cloud, which requires a region to be set under certain conditions.


## [21.0.4] - 2023-12-08
### Changed

- update jeap-spring-boot-starters from 13.10.2 to 13.10.4
  - Use forward slash in app config locations to avoid the need for escaping backslashes
  - Avoid early instantiation warning due to PlatformTransactionManagerBeanPostProcessor not being a static bean
    definition
  - Add missing apache HTTP client exclusion for the postgres starter
- update jeap-messaging from 6.0.4 to 6.0.5
  - Make SSL properties for Kafka connection optional for AWS as they are not required
  - Fix commons-logging dependency conflict with spring-jcl

## [21.0.3] - 2023-12-01
### Changed
- update jeap-messaging from 6.0.2 to 6.0.3
  - Enable observation also for non-default cluster kafka templates

## [21.0.2] - 2023-11-30
### Changed
- update jeap-messaging from 6.0.1 to 6.0.2
  - Add genericDataRecordDeserializer to KafkaAvroSerdeProvider

## [21.0.1] - 2023-11-29
### Changed
- update jeap-spring-boot-starters from 13.10.1 to 13.10.2
  - Setting default region to eu-central-2 (Zürich) in PostgreSQL AWS Starter

## [21.0.0] - 2023-11-22
### Changed
- update jeap-messaging from 5.1.2 to 6.0.1
  - Support configuring more than one kafka cluster connection
- Replace EmbeddedKafkaProperties with automated Embedded Kafka detection
- Add column "cluster_name" to jEAP messaging outbox. Use this script to update your schema:
  `ALTER TABLE deferred_message ADD COLUMN cluster_name varchar;`
  
## [20.10.2] - 2023-11-17
### Changed
- update jeap-messaging from 5.1.1 to 5.1.2
  - Consider multiple classpath locations when looking for message contracts

## [20.10.1] - 2023-10-27
### Changed
- update jeap-spring-boot-starters from 13.10.0 to 13.10.1
  - Remove old pinned version of nimbus-jose-jwt

## [20.10.0] - 2023-10-23
### Changed
- update jeap-spring-boot-starters from 13.9.1 to 13.10.0
  - Endpoints under /<consumertype>-api are not cached anymore to follow API segregation rules

## [20.9.1] - 2023-10-19
### Changed
- update jeap-spring-boot-starters from 13.9.0 to 13.9.1
  - jeap-spring-boot-postgresql-aws-starter now uses the set password if given. This improves local development and testing.

## [20.9.0] - 2023-10-18
### Changed
- update jeap-spring-boot-starters from 13.8.0 to 13.9.0
  - jeap-spring-boot-postgresql-aws-starter now checks whether read-write transactions are nested in top level read-only transactions in all environments, including local. 


## [20.8.0] - 2023-10-11
### Changed
- update jeap-spring-boot-starters from 13.3.1 to 13.8.0
  - Added automatic spring context refresh with configuration changes from AWS AppConfig.
  - Extracted the feature flag support from the config-starter project into a new featureflag-starter project.
  - Fixed app config refresh not working when bootstrap context used and no specific app config profiles configured.
  - Switched to a different configuration structure in AWS AppConfig by now modelling microservice configurations as applications instead of as profiles like before.
  - Disabled caching for endpoints under /ui-api
  - Add spring-cloud-aws-starter-secrets-manager dependency in jeap-spring-boot-config-aws-starter

## [20.7.0] - 2023-10-09
### Changed
- update jeap-internal-spring-boot-parent from 4.1.0 to 4.2.0
  - Added dependency management for Spring Cloud AWS

## [20.6.1] - 2023-09-26
### Changed
- update jeap-spring-boot-starters from 13.3.0 to 13.3.1
  - Fixed instantiation of dependent beans TrustStoreMetricsInitializer and TrustStoreService

## [20.6.0] - 2023-09-19
### Changed
- update jeap-internal-spring-boot-parent from 4.0.1 to 4.1.0
  - Removed pact branch tagging and WiP pact verification.

## [20.5.0] - 2023-09-15
### Changed
- update jeap-spring-boot-starters from 13.2.1 to 13.3.0
  - Added AWS AppConfig as PropertySource

## [20.4.0] - 2023-09-14
### Changed
- update jeap-spring-boot-starters from 13.2.0 to 13.2.1
  - Fixed CVE-2023-34035 related problem in jeap-spring-boot-security-starter-test: Factory method 'actuatorSecurityFilterChain'
  threw exception with message: This method cannot decide whether these patterns are Spring MVC patterns or not.

## [20.3.0] - 2023-09-13
### Changed
- update jeap-spring-boot-starters from 13.1.3 to 13.2.0
  - Added support for read-only replicas in jeap-spring-boot-postgresql-aws-starter


## [20.2.3] - 2023-09-08
### Changed
- update jeap-messaging from 5.1.0 to 5.1.1
  - Import EmbeddedKafkaProperties in KafkaIntegrationTestBase as it is always required for embedded kafka tests
- update jeap-internal-spring-boot-parent from 4.0.0 to 4.0.1
  - Marks the profile bump-patch-version as inherited

## [20.2.2] - 2023-09-07
### Changed
- update jeap-spring-boot-starters from 13.1.2 to 13.1.3
  - Fixed overly permissive actuator security configuration for the actuator role

## [20.2.1] - 2023-09-05
### Changed
- define new dependency jeap-spring-boot-config-aws-starter

## [20.2.0] - 2023-09-05
### Changed
- update jeap-spring-boot-starters from 13.1.1 to 13.1.2
  - Added: New AWS AppConfig integration


## [20.1.0] - 2023-09-01

### Changed

- update jeap-spring-boot-starters from 13.0.2 to 13.1.1
  - Add support for cloudwatch log format, internal refactoring of the logback configuration


## [20.0.3] - 2023-08-29

### Changed

- update jeap-spring-boot-starters from 13.0.1 to 13.0.2
  - Fixed: Factory method 'actuatorSecurityFilterChain' threw exception with message: This method cannot decide whether
    these patterns are Spring MVC patterns or not.


## [20.0.2] - 2023-08-24

### Changed

- update jeap-messaging from 5.0.0 to 5.1.0 (maven plugin change only - no direct impact on applications)
  - Avro Compiler Maven Plugin: Detect changes to message types also when schema is not changed
  - Avro Registry Maven Plugin: Detect dangling schema files


## [20.0.1] - 2023-08-22

### Changed

- update jeap-spring-boot-starters from 13.0.0 to 13.0.1
  - Fixed: Log statements contained full log configuration context instead of only spring boot app name


## [20.0.0] - 2023-08-16

### Changed

- Updates spring boot to 3.1.2
  - update jeap-internal-spring-boot-parent to 4.0.0
  - update jeap-spring-boot-starters to 13.0.0
  - update jeap-messaging to 5.0.0
  - update jeap-crypto to 2.0.0

## [19.17.0] - 2023-08-09

### Changed

- update jeap-internal-spring-boot-parent to 3.6.0
  - Updates spring boot from 2.7.12 to 2.7.14

## [19.16.1] - 2023-08-07

### Changed

- update jeap-messaging from 4.14.5 to 4.14.6
  - Fix overly strict consumer contract validation: Ignore consumed version

## [19.16.0] - 2023-07-19

### Changed

- update jeap-spring-boot-starters from 12.7.1 to 12.7.3
  - Fix: jeap_spring_app metric is now active by default
  - Automatic upgrade of jeap-spring-boot-parent when released 

- update jeap-messaging from 4.14.4 to 4.14.5
  -  Added trigger for automatic upgrade of jeap-spring-boot-parent

- update jeap-crypto from 1.4.0 to 1.4.1
  -  Added trigger for automatic upgrade of jeap-spring-boot-parent

## [19.15.1] - 2023-07-13

### Changed

- Upgrade to jeap-messaging to 4.14.4
  - Improve validation: Message type must be contained in schema

## [19.15.0] - 2023-07-11

### Changed

- Upgrade to jeap-crypto 1.4.0
  - Migration to AWS S3 Client v2

## [19.14.2] - 2023-07-06

### Changed

- Upgrade to jeap-messaging 4.14.3
  - Improved logging and properties handling for AWS Glue

## [19.14.1] - 2023-06-30

### Changed

- Upgrade to jeap-messaging 4.14.2
  - Make region setting for AWS MSK optional
  - Fix security mechanism value not set as string

## [19.14.0] - 2023-06-28

### Changed

- Upgrade to jeap-messaging 4.14.0
- Note: When using the transactional outbox, you MUST ADD these columns to the `deferred_message` table:
  * ```ALTER TABLE deferred_message ADD column trace_id_string varchar;```
  * ```ALTER TABLE deferred_message ADD column trace_id_high bigint;```

## [19.13.0] - 2023-06-23

### Changed

- Upgrade to internal parent 3.5.0
  - Add dependency management for AWS SDK
- Upgrade to jeap-messaging 4.13.1
  - Add support for AWS Glue Schema Registry and MSK
- Upgrade to jeap-spring-boot-starters 12.7.1
  - Tracing improvements / preparation for migration to w3c propagation format
- Upgrade to jeap-crypto 1.3.1
  - Provides direct support for S3 and JPA
  - Dependency updates

## [19.12.2] - 2023-06-07

### Changed

- update jeap-internal-spring-boot-parent from 3.4.1 to 3.4.2
  - Upgrade spring boot from 2.7.11 to 2.7.12
  - Fixes https://github.com/spring-projects/spring-boot/issues/35163 (health probes not available on CF)

## [19.12.1] - 2023-05-30

### Changed

- update jeap-messaging from 4.11.0 to 4.11.1

## [19.12.0] - 2023-05-12

### Changed

- update jeap-messaging from 4.8.3 to 4.11.0, update jeap-spring-boot-starters from 12.5.2 to 12.6.1

## [19.11.0] - 2023-04-25

### Changed

- update jeap-spring-boot-starters from 12.5.1 to 12.5.2

## [19.10.1] - 2023-04-20

### Changed

- update jeap-internal-spring-boot-parent from 3.4.0 to 3.4.1 (spring boot upgrade from 2.7.8 to 2.7.11)
- update jeap-messaging from 4.8.2 to 4.8.3
- update jeap-spring-boot-starters from 12.5.0 to 12.5.1
- update jeap-crypto from 1.0.0 to 1.0.1

## [19.10.0] - 2023-04-19

### Changed

- update jeap-spring-boot-starters from 12.4.0 to 12.5.0

## [19.9.0] - 2023-04-13

### Changed

- update jeap-spring-boot-starters from 12.3.2 to 12.4.0 (add support for new token claim 'admin_dir_uid' in security-related starters)

## [19.8.2] - 2023-04-06

### Changed

- update jeap-messaging from 4.8.1 to 4.8.2 (publish sources for message types)

## [19.8.1] - 2023-03-30

### Changed

- update jeap-messaging from 4.8.0 to 4.8.1 (message contract annotation processor improvements)

## [19.8.0] - 2023-03-27

### Changed

- update jeap-messaging from 4.7.1 to 4.8.0
  - MessageReference instances can now contain complex types

## [19.7.1] - 2023-03-23

### Changed

- update jeap-spring-boot-starters from 12.3.1 to 12.3.2

## [19.7.0] - 2023-03-21

### Changed

- update jeap-spring-boot-starters from 12.3.0 to 12.3.1

## [19.6.0] - 2023-03-17

### Changed

- remove obsolete ignoreMissingConfigFiles config property from jeap-config-validator-plugin
- add jeap-crypto-vault-starter 1.0.0 in dependency management list

## [19.5.1] - 2023-03-07

### Changed

- update jeap-messaging from 4.7.0 to 4.7.1
- remove profile activation for the message contract service upload due to side effects with default profiles

## [19.5.0] - 2023-03-07

### Changed

- update jeap-starters from 12.2.0 to 12.3.0

## [19.4.0] - 2023-03-03

### Changed

- update jeap-messaging from 4.6.0 to 4.7.0
  - IdempotentMessageHandler: 
    - ignore major version in IdempotentProcessingIdentity
    - if the microservice already consumes messages containing a version number, this data must be migrated using a SQL
      script with Flyway (table idempotent_processing, column idempotence_id_context)
  - Registry-Maven-Plugin:
    - it is no longer possible to modify existing definitions in the descriptor
    - it is now possible to add a new version of a message defining a key even if the first versions did not define a key

## [19.3.0] - 2023-02-27

### Changed

- update jeap-starters from 12.1.0 to 12.2.0

## [19.2.0] - 2023-02-21

### Changed

- update to Java 17 with jeap-starters 12.1.0 and jeap-messaging 4.6.0 based on jeap-internal-parent 3.4.0.

## [19.1.0] - 2023-02-17

### Changed

- update jeap-messaging from 4.5.3 to 4.5.4

## [19.0.1] - 2023-02-07

### Changed

- update jeap-messaging from 4.5.2 to 4.5.3
  - Reduce info level log volume
  - Support multiple topics in message type descriptor
- update jeap-spring-boot-starters from 12.0.0 to 12.0.2
  - Reduce info level log volume
  - Fixed missing test scope for spring boot test starter

## [19.0.0] - 2023-01-20

### Changed

- update jeap-spring-boot-starters from 11.5.2 to 12.0.0
- Breaking: Update SwaggerOAuthConfiguration with OPENIDCONNECT instead OAUTH2
  - these 2 properties are deleted: `jeap.swagger.oauth.tokenUrl` / `jeap.swagger.oauth.authorizationUrl`
  - If required, use the new property `jeap.swagger.oauth.openIdConnectUrl` to configure swagger

## [18.9.2] - 2023-01-16

### Changed

- update jeap-spring-boot-starters from 11.5.1 to 11.5.2
- update jeap-messaging from 4.5.1 to 4.5.2

## [18.9.1] - 2023-01-12

### Changed

- update jeap-spring-boot-starters from 11.5.0 to 11.5.1

## [18.9.0] - 2022-12-22

### Changed

- update jeap-spring-boot-starters from 11.4.0 to 11.5.0
- update jeap-messaging from 4.5.0 to 4.5.1

## [18.8.0] - 2022-12-14

### Changed

- update jeap-spring-boot-starters from 11.3.2 to 11.4.0

## [18.7.1] - 2022-12-13

### Fixed

- publish-messaging-contracts and spring profiles must be activated simultaneously if the property publishMessagingContracts is set

## [18.7.0] - 2022-12-13

### Changed

- update jeap-messaging from 4.4.2 to 4.5.0

## [18.6.2] - 2022-12-12

### Changed

- update jeap-messaging from 4.4.1 to 4.4.2

## [18.6.1] - 2022-12-08

### Changed

- update jeap-spring-boot-starters from 11.3.1 to 11.3.2
- update jeap-messaging from 4.4.0 to 4.4.1

## [18.6.0] - 2022-12-07

### Changed

- update jeap-spring-boot-starters from 11.2.2 to 11.3.1 (added an option to configure a claim set converter for the authorization server and b2b gateway in the OAuth2 resource server configuration)
- update jeap-messaging from 4.3.3 to 4.4.0 (optimize message type upload to nexus in avro maven plugin)

## [18.5.0] - 2022-11-29

### Changed

- update jeap-messaging from 4.3.0 to 4.3.3, update jeap-spring-boot-starters from 11.2.1 to 11.2.2

## [18.4.0] - 2022-11-16

### Changed

- Upgraded jeap-messaging to 4.3.0 (support for separate bootstrap-servers for Kafka consumers and producers, support for v2 contracts)

## [18.3.1] - 2022-11-15

### Changed

- Upgraded jeap-spring-boot-starters to 11.2.1 (fixes vault configuration property initialization)

## [18.3.0] - 2022-11-11

### Fixed

- jeap-messaging-contract-maven-plugin configuration

### Changed

- Upgraded jeap-spring-boot-starters to 11.2.0:
  - Adding support for the new additional jEAP messaging consumer kafka brokers config option to the jEAP config starter.
  - jeap-spring-boot-web-config-starter: Avoid adding security headers for actuator endpoints

## [18.2.1] - 2022-11-03

### Changed

- update jeap-messaging from 4.1.1 to 4.1.3

## [18.2.0] - 2022-10-25
### Changed
- Upgraded jeap-spring-boot-starters to 11.1.0 (Configure tomcat/spring to use relative redirects by default)

## [18.1.0] - 2022-10-21
### Changed
- Upgraded jeap-messaging to 4.1.1 (added jeap-messaging-contract-maven-plugin, fixed "tracing context is null" exception occurring in unit tests with test transactions)

### Added
- jeap-messaging-contract-maven-plugin configuration

## [18.0.3] - 2022-10-14
### Changed
- Upgraded to jeap-spring-boot-starters 11.0.2 (fix cache configuration for /)

## [18.0.2] - 2022-10-12
### Changed
- Upgraded to jeap-spring-boot-starters 11.0.1 (fix actuator base path configuration not respected by swagger starter)

## [18.0.1] - 2022-10-11
### Changed
- Upgraded to jeap-messaging 4.0.1 (fix the avro-maven-plugin)

## [18.0.0] - 2022-10-04
### Changed
- Upgraded jeap-internal-spring-boot-parent to 3.3.0 (spring boot 2.7)
- Upgraded jeap-spring-boot-starters to 11.0.0 (spring boot 2.7)
- Upgraded to jeap-messaging 4.0 (spring boot 2.7)
- Breaking: spring security configurations migrated to SecurityFilterChain beans instead of deprecated WebSecurityConfigurerAdapter classes.

## [17.3.0] - 2022-09-21
### Changed
- Upgraded jeap-spring-boot-starters to 10.4.0 (adds jeap-spring-boot-web-config-starter)

## [17.2.2] - 2022-09-09
### Changed
- Upgraded jeap-internal-spring-boot-parent to 3.2.0 (adds version bump profiles)

## [17.2.1] - 2022-09-01
### Changed
- Upgraded jeap-spring-boot-starters to 10.3.1 (adds default values for hikari connection pool settings)

## [17.2.0] - 2022-08-22
### Changed
- Upgraded jeap-spring-boot-starters to 10.3.0 (adds jeap-spring-boot-cloud-autoconfig-starter as a replacement for the
                                                deprecated java buildpack spring auto reconfiguration)
 
## [17.1.1] - 2022-08-11
### Changed
- Upgraded jeap-spring-boot-starters to 10.2.1 (config server client vault configuration fix)

## [17.1.0] - 2022-07-12
### Changed
- Add -parameters flag to java compiler default args

## [17.0.0] - 2022-07-11
### Changed
- Upgraded internal parent to 3.0.0 (latest pact jvm, pacticipant branch declaration, new consumer version selector configuration).
  The upgrade of pact jvm will break existing pact tests.

## [16.4.0] - 2022-06-28
### Changed
- Upgraded jeap starters to 10.2.0 (properties from vault as config server authentication credentials in config client)

## [16.3.1] - 2022-06-28
### Changed
- Upgraded jeap-messaging to 3.9.1 (fix for integration tests with kafka)

## [16.3.0] - 2022-06-28
### Changed
- Upgraded internal parent to 2.4.6 (javadoc generation disabled per default)

## [16.2.1] - 2022-06-16
### Changed
- Upgraded internal parent to 2.4.5 (fixing short commit id hash length in pact versions to 12 characters)

## [16.2.0] - 2022-06-02

### Changed

- Upgraded jeap-messaging to 3.9.0
- Note: When using the transactional outbox, you must add this column to the `deferred_message` table:
  ```ALTER TABLE deferred_message ADD column message_type_version varchar;```
- Upgraded jeap-internal-spring-boot-parent to 2.4.4 (avoid duplicate source generation when packaging source jars)

## [16.1.1] - 2022-05-31

### Changed

- Upgraded internal parent to 2.3.4 (spring-cloud-config-server with hyphens in profile name support)

## [16.1.0] - 2022-05-25

### Changed

- Upgraded jeap-messaging to 3.8.0 (kafka mock profile for integration tests)

## [16.0.1] - 2022-05-20

### Changed

- Upgraded jeap-spring-boot-starter to 10.0.1 (exposes any property that starts with info.* by default in actuator info)


## [16.0.0] - 2022-05-19

### Changed

- Upgraded jeap-spring-boot-starter to 10.0.0 (breaking change in SemanticRoleRepository, consult the corresponding changelog)

## [15.11.1] - 2022-05-18

### Changed

- Upgraded jeap-messaging to 3.7.1 (automated versioning of jEAP messages generated from a message type registry)
- Upgraded jeap-spring-boot-starter to 9.9.1 (Config Client fail fast)

## [15.11.0] - 2022-05-16

### Changed

- Upgraded jeap-messaging to 3.7.0 (automated versioning of jEAP messages generated from a message type registry)
- Upgraded jeap-spring-boot-starter to 9.9.0

## [15.10.0] - 2022-04-11

### Changed

- Upgraded jeap-messaging to 3.6.0

## [15.9.5] - 2022-04-04

### Changed

- Upgraded jeap-messaging to 3.5.2 (based on internal parent 2.3.3)
- Upgrades spring boot from 2.6.5 to 2.6.6 (https://tanzu.vmware.com/security/cve-2022-22965)

## [15.9.4] - 2022-04-04

### Changed

- Upgraded jeap-spring-boot-starter to 9.8.2 (based on internal parent 2.3.3)
- Upgrades spring boot from 2.6.5 to 2.6.6 (https://tanzu.vmware.com/security/cve-2022-22965)
- Note: Do not use, the jeap-messaging dependency is based on an older internal parent and overrides the spring version.

## [15.9.3] - 2022-03-31

### Changed

- Upgraded spring boot from 2.6.5 to 2.6.6 (https://tanzu.vmware.com/security/cve-2022-22965)
- Note: Do not use, the jeap-spring-boot-starter dependency is based on an older internal parent and overrides the
  spring version.

## [15.9.2] - 2022-03-30

### Changed

- Upgraded jeap-spring-boot-starter to 9.8.1 (based on internal parent 2.3.2)

## [15.9.1] - 2022-03-30

### Changed

- internal parent 2.3.2 with spring-cloud-function-context 3.2.3 (https://tanzu.vmware.com/security/cve-2022-22963)

## [15.9.0] - 2022-03-29

### Changed

- Upgraded jeap-spring-boot-starter to 9.8.0 (Move sleuth dependency to jeap-spring-boot-logging-starter )
- Upgraded jeap-messaging to 3.5.1 (ProducerMetricsInterceptor / ConsumerMetricsInterceptor)

## [15.8.1] - 2022-03-29

### Changed

- Upgraded spring boot from 2.6.4 to 2.6.5 (internal parent 2.3.0 -> 2.3.1)

## [15.8.0] - 2022-03-28

### Changed

- Upgraded jeap-spring-boot-starters to 9.7.0 (log relay connection stability improvements)

## [15.7.2] - 2022-03-21

### Changed

- Upgraded jeap-spring-boot-starters to 9.6.3 (log name instead of sub claim with UserAccessRequestLoggingFilter)

## [15.7.1] - 2022-03-15

### Changed

- Upgraded jeap-spring-boot-starters to 9.6.1 (suppress vault client cookie header warnings)

## [15.7.0] - 2022-03-9

### Changed

- Upgraded jeap-spring-boot-starters to 9.6.0 / internale parent to 2.3.0 (spring boot 2.6.4 / spring cloud 2021.0.1)

## [15.6.0] - 2022-03-03

### Changed

- Upgraded jeap-spring-boot-starters to 9.5.0 (added UserAccessLoggingRequestFilter)

## [15.5.1] - 2022-02-09

### Fixed

- Fixed naming in jeap-truststore-maven-plugin management.

## [15.5.0] - 2022-02-09

### Added

- Added jeap-truststore-maven-plugin management.

## [15.4.5] - 2022-02-08

### Changed

- Upgraded jeap-spring-boot-starters to 9.4.1 (monitoring dependency cleanup)
- Upgraded spring-boot from 2.6.2 to 2.6.3

## [15.4.4] - 2022-02-03

### Changed

- nothing changed, just removed the proxystuff in mvnw config

## [15.4.3] - 2022-02-02

### Changed

- Upgraded jeap-messaging to 3.4.2 (important bugfix)

## [15.4.2] - 2022-01-28

### Changed

- Upgraded jeap-spring-boot-starters to 9.4.0 (truststore metrics)

## [15.4.1] - 2022-01-20

### Changed

- Upgraded jeap-spring-boot-starters to 9.3.0 (springdoc 1.6.4, compatible with spring boot 2.6)

## [15.4.0] - 2022-01-12

### Changed

- Upgraded jeap-messaging to 3.4.0 (outbox failed messages query and resend)

## [15.3.0] - 2022-01-05

### Changed

- Upgraded jeap-messaging to 3.3.0 (tracing improvements)

## [15.2.0] - 2021-12-22

### Changed

- Upgraded to jeap-spring-boot-starters to 9.2.0 (spring boot 2.6.2 / spring cloud 2021.0.0)
- Upgraded jeap-messaging to 3.2.0 (spring boot 2.6.2, tracing improvements, transactional outbox)

## [15.1.3] - 2021-11-19

### Changed

- Upgraded to jeap-spring-boot-starters version 9.1.2

## [15.1.2] - 2021-11-19

### Changed

- Upgraded to jeap-internal-spring-boot-parent version 2.1.5

## [15.1.1] - 2021-11-12

### Changed

- Upgraded to jeap-spring-boot-starters version 9.1.1
- Upgraded to jeap-internal-spring-boot-parent version 2.1.4

## [15.1.0] - 2021-11-08

### Changed

- Upgraded to jeap-spring-boot-starters version 9.1.0 (logging of authentication failures and access denied cases)
- Upgraded to jeap-internal-spring-boot-parent version 2.1.3 (bringing back spring-boot.version maven property)

## [15.0.3] - 2021-11-02

### Changed

- Upgraded to jeap-spring-boot-starters version 9.0.2 (syslog appender json parsing improvements)

## [15.0.2] - 2021-10-27

### Changed

- Upgraded to jeap-messaging version 3.1.3 which improves tracing header handling for logging & error handling

## [15.0.1] - 2021-10-27

### Changed

- Upgraded to jeap-internal-spring-boot-parent version 2.1.2
- Upgraded to jeap-spring-boot-starters version 9.0.1

## [15.0.0] - 2021-10-26

### Changed

- Upgraded to jeap-spring-boot-starters version 9.0.0 including a breaking change to the Swagger/OpenAPI configuration.

## [14.4.1] - 2021-10-14

### Changed

- Upgraded to jeap-spring-boot-starters version 8.5.1
- Upgraded to jeap-internal-spring-boot-parent version 2.1.1

## [14.4.0] - 2021-10-04
### Changed 
- Upgraded to jeap-spring-boot-starters version 8.5.0 featuring an improved config client kafka configuration. 

## [14.3.1] - 2021-09-28
### Fixed
- Fixed missing trace id in log entries of ConsumerLoggingInterceptor by upgrading to jeap-messaging v3.1.1.

## [14.3.0] - 2021-09-23
### Added
- Feature Togglz via jeap-spring-boot-config-starter v8.4.0

## [14.2.2] - 2021-08-24

### Changed

- Upgraded to jeap-spring-boot-starters 8.2.0, adding profile for activating the rolling file appender

## [14.2.1] - 2021-08-17

### Fixed

- Upgraded to jeap-internal-spring-boot-parent 2.0.3 fixing a misconfiguration of sourcepath for the javadoc plugin.

## [14.2.0] - 2021-07-09

### Changed

- Upgraded to jeap-messaging 3.1.0 (kafka default config adapted to the messaging use case)

## [14.1.2] - 2021-07-07

### Changed

- Upgraded jeap-spring-boot-starters to 8.1.2 (automated logrelay reconnect)

## [14.1.1] - 2021-06-25

### Changed

- Upgraded jeap-spring-boot-starters to 8.1.1 (logrelay error handling improvements)

## [14.1.0] - 2021-06-24

### Changed

- Upgraded jeap-spring-boot-starters to 8.1.0 (logrelay support)

## [14.0.4] - 2021-06-22

### Changed

- Upgraded to jeap-spring-boot-starters 8.0.2 (based on spring boot 2.5.1)
- Upgraded to jeap-messaging 3.0.2 (based on spring boot 2.5.1)

## [14.0.3] - 2021-06-04

### Changed

- Moved nimbus-jose-jwt pin to internal parent

## [14.0.2] - 2021-06-03
### Changed
- Pinned nimbus-jose-jwt to 9.9.3 in dependency management to make sure child modules use this version 

## [14.0.1] - 2021-06-03
### Changed
- Upgraded to jeap-spring-boot-parent 8.0.1 (compatible with keycloak plugin / allowing duplicate "sub" claims) 

## [14.0.0] - 2021-06-01
### Changed
- Upgraded to jeap-internal-spring-boot-parent 2.0.0 (most notably, upgrading to Spring Boot 2.5.0)
- Removed dependency version management for jeap-domainevent 

## [13.8.0] - 2021-05-31
### Changed
- Upgraded to jeap-messaging version 2.3.0 (automatic registration of compatibility types)

## [13.7.2] - 2021-05-06
### Changed
- Upgraded to jeap-spring-boot-starter 7.6.1 (@WithAuthentication now also supports parameterized tests)

## [13.7.1] - 2021-05-05
### Added
- Added dependency management for jeap-spring-boot-vault-starter

## [13.7.0] - 2021-05-05
### Changed
- Upgraded to jeap-spring-boot-starter 7.6.0 (adding Vault and readiness probe)
- Upgraded to jeap-messaging 2.1.4

## [13.6.8] - 2021-03-24
### Changed
- Upgraded to jeap-spring-boot-starter 7.4.1 (reduce default REST logging verbosity)

## [13.6.7] - 2021-03-03
### Changed
- Upgraded to jeap-internal-spring-boot-parent 1.3.4 (fixes git-commit-id plugin configuration for local CDC tests)

## [13.6.6] - 2021-03-03
### Changed
- Upgraded to jeap-spring-boot-starter 7.4.0
- Upgraded to jeap-internal-spring-boot-parent 1.3.3 (reverts git-commit-id style to the default ('flat'))

## [13.6.5] - 2021-02-24
### Changed
- Upgraded to jeap-internal-spring-boot-parent 1.3.2 (fixes slow git-commit-id-plugin executions)

## [13.6.4] - 2021-02-24
### Changed
- Upgraded jeap-messaging to 2.1.2 (minor update, fixes issue with the avro-maven-plugin deleting too many generated files)

## [13.6.3] - 2021-02-23
### Changed
- Upgraded jeap-spring-boot-starter to 7.3.2

## [13.6.2] - 2021-02-22
### Changed
- Upgraded jeap-spring-boot-starter to 7.3.1 (Filter actuator requests by default in REST request/response logging to avoid log spamming)

## [13.6.1] - 2021-02-22
### Changed
- Upgraded jeap-messaging to 2.1.1 (Reduce log level if a component does not contain any contracts)

## [13.6.0] - 2021-02-15
### Changed
- Upgraded jeap-spring-boot-starter to 7.3.0 (REST request tracing metrics / improvements)

## [13.5.0] - 2021-01-26
### Changed
- Upgraded jeap-messaging to 2.1.0 (default kafka property values set for prod, not local development)

## [13.4.0] - 2021-01-22
### Changed
- Upgrade jeap-spring-boot-starter to 7.2.0 (support wildcard for tenant in hasRole check)

## [13.3.1] - 2021-01-21
### Changed
- Upgrade jeap-spring-boot-starter to 7.1.2 (improved dependency version metrics)

## [13.3.0] - 2021-01-21
### Changed
- Upgraded jeap-messaging to 2.0.0

## [13.2.2] - 2021-01-20
### Changed
- Upgraded jeap-starter to 7.1.1.

## [13.2.1] - 2021-01-19
### Changed
- Downgraded jeap-starter to 7.0.0 until dependency metrics issues are fixed

## [13.2.0] - 2021-01-19
### Changed
- Updated jeap-starter to 7.1.0 (exposing dependency versions to monitoring)
- Updated jeap-messaging to 1.2.0 (prometheus metrics for contract settings, bugfixes)

## [13.1.0] - 2020-12-16
### Changed
- Updated the jeap-config-validator-maven-plugin to 1.2.1 (adds support for validating spring config in a config server)

## [13.0.0] - 2020-12-14
### Removed
- Removed MinIO. New projects should no longer use MinIO. Use StorageGRID instead.

## [12.1.0] - 2020-12-03
### Changed
- Added dependencies for jeap-messaging

## [12.0.0] - 2020-11-25
### Changed
- Updated jeap-spring-boot-starters to 7.0.0 (containing a naming change for semantic application roles)

## [11.1.0] - 2020-11-25
### Added
- Generation of javadoc and source artefacts

## [11.0.0] - 2020-11-17
Updated to jeap-spring-boot-starters 6.0.0 with the following changes:
### Added
- Semantic Application Roles
### Changed
- Class JeapAuthenticationToken and other moved from ch.admin.bit.jeap.security.resource.authentication to ch.admin.bit.jeap.security.resource.token

## [10.1.0] - 2020-11-12
### Changed
* Updated jeap-spring-boot-starters to 5.1.1 (upgrading Minio from release 6 to 7, fixed offline token accumulation)

## [10.0.0] - 2020-11-03
### Changed
* Updated jeap-spring-boot-starters to 5.0.0 (move config server starter to separate project)

## [9.4.0] - 2020-10-19
### Changed
* Updated jeap-domainevent to 7.3.0 (Improve error handler)

## [9.3.2] - 2020-09-30
### Changed
* Updated to jeap starters version 4.4.2 containing additional fixes for the monitoring and logging starters.

## [9.3.1] - 2020-09-29
### Changed
* Updated to jeap starters version 4.4.1 containing fixes for the monitoring and logging starters.

## [9.3.0] - 2020-09-22
### Changed
* Updated jeap-domainevent to 7.2.0 (Fixed probelm with PACT)

## [9.2.3] - 2020-09-18
### Changed
* Updated jeap-config-validator-maven-plugin to 1.1.0 (support for skipping validation for certain properties)

## [9.2.2] - 2020-09-17
### Changed
* Updated jeap-domainevent to 7.1.1 (Switch domain event build to new microservice pipeline, no functional changes)

## [9.2.1] - 2020-09-17
### Changed
* Updated jeap-internal-spring-boot-parent to 1.2.1 (Added support jacoco integration test reports)

## [9.2.0] - 2020-09-10
### Changed
* Updated jeap-domainevent to 7.1.0 (Added support for n:1-Events)

## [9.1.0] - 2020-09-09
### Changed
* Updated jeap-spring-boot-starter to 4.4.0 (support for authorized spring actuator endpoints for spring boot admin)

### Changed
* Updated jeap-domainevent to 7.0.0 (removed default value generation for idempotence ID)

## [8.1.0] - 2020-09-02
### Added
* Added jeap-config-validator-maven-plugin to the build, to check for missing prod config properties

## [8.0.0] - 2020-08-25
### Changed
* Updated jeap-internal-spring-boot-parent to version 1.2.0 which adds extended default configurations for consumer driven
  contract testing with PACT and is upgrading to the latest PACT JMV version 4.1.7 which results in breaking changes
  (see the jEAP CDCT docs for details). 
* Updated jeap-domainevent to version 6.1.0-86 which includes a common base class for event handling failed exceptions  

## [7.2.0] - 2020-08-17
### Added
* Updated to jeap-spring-boot-starter 4.3.0 with support for client-credentials in swagger-ui

## [7.1.2] - 2020-08-13
### Changed
* Updated jeap-domainevent to 6.0.1-85

## [7.1.1] - 2020-08-12
### Fixed
* Fixed bugs in auto-update of examples

## [7.1.0] - 2020-08-11
### Added
* Auto-Update of examples

## [7.0.0] - 2020-08-06
### Changed
* Updated to Spring-Boot 2.3
* Updated to Kafka 2.5.0
* Updated to new DomainEvent-Library with Semantic Versioning in Event-Registry

## [6.1.4] - 2020-07-16
### Fixed
* Updated to domainevent-library 5.1.3 with some bugfixes

## [6.1.3] - 2020-07-10
### Fixed
* Updated to domainevent-library 5.1.2 with some bugfixes

## [6.1.2] - 2020-07-09
### Fixed
* Updated to domainevent-library 5.1.1 with some bugfixes

## [6.1.1] - 2020-06-24
### Fixed
* Update to jeap-spring-boot-starters 4.1.2 with dependency optimization for non-web-modules

## [6.1.0] - 2020-06-24
### Added
* Update to jeap-domainevent 5.1.0 with support for domainevent 1.1.0

## [6.0.3] - 2020-06-19
### Fixed
* Fixed bug in jeap-domainevent

## [6.0.1] - 2020-06-16
### Changed
* Moved dependency management definitions for jeap-external dependencies to separate parent,
  for re-use in jEAP libs while avoiding cyclic dependencies

## [6.0.0] - 2020-06-12
### Changed
* Update to jeap-domainevent 5.0.0 with enforcing of event contracts

## [5.3.3] - 2020-06-12
### Fixed
* Updated to jeap-error-handling version 1.6.2-25 which provides a fix for task management synchronisation  

## [5.3.2] - 2020-06-10
### Fixed
* Updated to jeap-starters version 4.0.2 which provides a fix for OAuth2 WebClient instances created for the WebFlux stack and upgrades the patch version of Spring Boot.  

## [5.3.1] - 2020-06-04
### Fixed
* Updated to jeap-starters version 4.0.1 including fix for header name

## [5.3.0] - 2020-06-04
### Added
* REST-Request-Tracing

## [5.2.0] - 2020-06-02
### Changed
* Updated to oauth-mock version 1.1.1 which provides support for setting the ext-id and pams-id.

## [5.1.0] - 2020-05-28
### Changed
* Updated to jeap-error-handling version 1.6.0 which switches from basic auth to OAuth2 to authenticate access to Agir.

## [5.0.1] - 2020-05-28
### Fixed
* Updated to jeap-starters version 3.5.1 which includes a fix that allows OAuth2 WebClient instances for the WebMvc stack to also work outside of an HTTP request.  

## [5.0.0] - 2020-05-19
### Added
* A starter for swagger
### Removed
* Managed dependencies for springdoc-openapi. Those shall not be used directely any more, instead use jeap-spring-boot-swagger-starter
### Changed
* Updated to domainevent library 4.7.0, added imports in the event registry

## [4.12.0] - 2020-05-15
### Changed
* Do not run integration tests if disabled in pipeline

## [4.11.0] - 2020-05-24
### Changed
* Use new EventProcessingFailedEvent instead of errorevent
* Update to domainevent library 4.6.0

## [4.10.3] - 2020-04-20
### Fixed
* Added version numbers in some imports with sepecial scope
* Added Jacco Plugin by default for test coverage

## [4.10.1] - 2020-04-17
### Fixed
Updated to starter version 3.4.1

## [4.10.1] - 2020-04-17
### Fixed
Moved direct spring dependencies to application starter to make parent usable in multi-module projects

## [4.10.0] - 2020-04-16
### Changed
Updated jeap-error-handling to version 1.4.0-19

## [4.9.0] - 2020-04-16
### Added
Updated to domainevent 4.5.0

## [4.8.0] - 2020-04-16
### Added
Possibility to omit spring dependencies

## [4.7.1] - 2020-04-15
### Changed
Fixed bug in jeap-error-handling and auth mock
 
## [4.7.0] - 2020-04-15
### Changed
Upgraded jeap-domainevent version to 4.4.0-71

## [4.6.2] - 2020-04-15
### Fixed
Added missing errorevent dependency

## [4.6.1] - 2020-04-07
### Fixed
Fixed bug in jeap-error-handling

## [4.6.0] - 2020-04-07
### Added
Added dependency versions for oauth-mock and error-service

## [4.5.1] - 2020-03-27
### Changed
Upgraded jeap-domainevent to 4.3.1-70

## [4.5.0] - 2020-03-27
### Changed
Upgraded jeap-spring-boot-starters version to 3.3.0-30

## [4.4.0] - 2020-03-17
### Added
Added spring boot annotation preprocessor and dependencies for shedlock

## [4.3.0] - 2020-03-13
### Added
Upgraded jeap-domainevent to 4.1.2-65

## [4.2.0] - 2020-03-11
### Added
Upgraded spring starters to 3.2.0-29

## [4.1.0] - 2020-03-10
### Added
Dependency Management for SpringDoc
Depenendency and Plugin-Management for Pact

## [4.0.0] - 2020-02-27
### Changed
Upgraded spring-boot-version to 2.2.4.RELEASE
Upgraded Lombok to 1.18.12
Upgraded jeap-domainevent to 4.0.0-61

## [3.1.1] - 2020-02-13
### Changed
Upgraded jeap-spring-boot-starters version to 3.1.1-26

## [3.1.0] - 2020-02-13
### Changed
Upgraded jeap domainevent version to 3.1.0-53
Upgraded jeap-spring-boot-starters version to 3.1.0-25

## [3.0.0] - 2020-02-03
### Changed
Upgraded jeap domainevent version to 3.0.0-50

### Added
Added git-commit-id-plugin to build

### Changed
Upgraded jeap starter version to 3.0.0-22

## [2.0.0 - 2020-01-15]
Moved Parent from starter to its own repository
