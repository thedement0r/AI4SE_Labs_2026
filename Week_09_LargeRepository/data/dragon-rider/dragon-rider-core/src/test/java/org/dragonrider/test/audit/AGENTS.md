# dragon-rider-core/src/test/java/org/dragonrider/test/audit

Tests and supporting fixtures for audit in dragon-rider-core.

## Local files

- [AbstractEventRepositoryTest.java](AbstractEventRepositoryTest.java) — 16 locally annotated JUnit tests.
- [AuditBeanTest.java](AuditBeanTest.java) — 9 locally annotated JUnit tests.
- [EventWorkerTest.java](EventWorkerTest.java) — 4 locally annotated JUnit tests.
- [InMemoryEventRepositoryTest.java](InMemoryEventRepositoryTest.java) — Inherited JUnit contract tests; extends `AbstractEventRepositoryTest`.
- [PropertyStoreAuditProxyTest.java](PropertyStoreAuditProxyTest.java) — 1 locally annotated JUnit test; extends `AbstractPropertyStoreJunitTest`.
- [RelicVaultAuditProxyTest.java](RelicVaultAuditProxyTest.java) — 2 locally annotated JUnit tests; extends `CoreRelicVaultTestSupport`.
- [SettlementLedgerSchemaTest.java](SettlementLedgerSchemaTest.java) — 1 locally annotated JUnit test.
- [SettlementLedgerTest.java](SettlementLedgerTest.java) — Inherited JUnit contract tests; extends `AbstractEventRepositoryTest`.
- [SettlementLedgerWithSchema.java](SettlementLedgerWithSchema.java) — 1 locally annotated JUnit test.

Related code (from imports): [org.dragonrider.audit](../../../../../../main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.audit.repository](../../../../../../main/java/org/dragonrider/audit/repository/AGENTS.md), [org.dragonrider.audit.chart](../../../../../../main/java/org/dragonrider/audit/chart/AGENTS.md), [org.dragonrider.store](../../../../../../main/java/org/dragonrider/store/AGENTS.md).

Referenced local fixtures: [ff-store.sql](../../../../../resources/ff-store.sql), [named-schema-ddl.sql](../../../../../resources/named-schema-ddl.sql), [schemanamed-ff-store.sql](../../../../../resources/schemanamed-ff-store.sql).

Reusable test bases and datasets: [dragon-rider-test/](../../../../../../../../dragon-rider-test/AGENTS.md).

Database fixtures use Spring embedded database builders; inspect setup/teardown and schema scripts together.
