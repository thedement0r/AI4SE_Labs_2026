# dragon-rider-core/src/main/java/org/dragonrider/audit

Audit event model, builders, asynchronous publication workers, query definitions, and hit-count data.

## Local files

- [Event.java](Event.java) — Audit event data and metadata.
- [EventBuilder.java](EventBuilder.java) — Fluent construction of audit events.
- [EventConstants.java](EventConstants.java) — Local constants/configuration identifiers.
- [EventPublisher.java](EventPublisher.java) — Asynchronous publication of events to an EventRepository.
- [EventQueryDefinition.java](EventQueryDefinition.java) — Audit query filters and time bounds.
- [EventRejectedExecutionHandler.java](EventRejectedExecutionHandler.java) — Rejected-publication task handler.
- [EventSeries.java](EventSeries.java) — Timestamp-ordered event collection.
- [EventWorker.java](EventWorker.java) — Asynchronous event-persistence worker.
- [MutableHitCount.java](MutableHitCount.java) — Mutable counter for audit aggregation.
- [PublisherThreadFactory.java](PublisherThreadFactory.java) — Named publication-worker thread factory.
- [package-info.java](package-info.java) — Package-level Javadoc.

## Child directories

- [chart/](chart/AGENTS.md) — Serializable chart and series models consumed by audit repositories and web/API representations.
- [proxy/](proxy/AGENTS.md) — Feature/property store decorators that publish audit events around store operations.
- [repository/](repository/AGENTS.md) — Audit persistence contract, shared repository behavior, in-memory storage, and JDBC SettlementLedger.

Related code (from imports): [org.dragonrider.utils](../utils/AGENTS.md), [org.dragonrider.audit.repository](repository/AGENTS.md), [org.dragonrider](../AGENTS.md).

Relevant tests: [EventWorkerTest.java](../../../../../test/java/org/dragonrider/test/audit/EventWorkerTest.java), [AbstractEventRepositoryTest.java](../../../../../test/java/org/dragonrider/test/audit/AbstractEventRepositoryTest.java), [AuditBeanTest.java](../../../../../test/java/org/dragonrider/test/audit/AuditBeanTest.java).
