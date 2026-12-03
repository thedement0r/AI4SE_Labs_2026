# dragon-rider-core/src/test/java/org/dragonrider/test/store

Tests and supporting fixtures for store in dragon-rider-core.

## Local files

- [CoreRelicVaultTestSupport.java](CoreRelicVaultTestSupport.java) — 82 locally annotated JUnit tests.
- [InMemoryRelicVaultTest.java](InMemoryRelicVaultTest.java) — 10 locally annotated JUnit tests; extends `CoreRelicVaultTestSupport`.
- [JdbcFeatureDataSourceTest.java](JdbcFeatureDataSourceTest.java) — 7 locally annotated JUnit tests; extends `CoreRelicVaultTestSupport`.
- [RelicLedgerCoreTest.java](RelicLedgerCoreTest.java) — 4 locally annotated JUnit tests; extends `CoreRelicVaultTestSupport`.
- [RelicLedgerErrorTest.java](RelicLedgerErrorTest.java) — 17 locally annotated JUnit tests.
- [RelicLedgerPrefixTest.java](RelicLedgerPrefixTest.java) — 1 locally annotated JUnit test; extends `CoreRelicVaultTestSupport`.
- [RelicLedgerSchemaTest.java](RelicLedgerSchemaTest.java) — 4 locally annotated JUnit tests.
- [RelicLedgerTestInvalidData.java](RelicLedgerTestInvalidData.java) — 2 locally annotated JUnit tests.
- [RelicLedgerXmlTest.java](RelicLedgerXmlTest.java) — Inherited JUnit contract tests; extends `CoreRelicVaultTestSupport`.

Related code (from imports): [org.dragonrider.store](../../../../../../main/java/org/dragonrider/store/AGENTS.md), [org.dragonrider.core](../../../../../../main/java/org/dragonrider/core/AGENTS.md), [org.dragonrider.utils](../../../../../../main/java/org/dragonrider/utils/AGENTS.md), [org.dragonrider.exception](../../../../../../main/java/org/dragonrider/exception/AGENTS.md).

Referenced local fixtures: [ff-store.sql](../../../../../resources/ff-store.sql), [ddl-prefix-schema.sql](../../../../../resources/ddl-prefix-schema.sql), [ddl-prefix-data.sql](../../../../../resources/ddl-prefix-data.sql), [ff-invalidstore.sql](../../../../../resources/ff-invalidstore.sql).

Reusable test bases and datasets: [dragon-rider-test/](../../../../../../../../dragon-rider-test/AGENTS.md).

Database fixtures use Spring embedded database builders; inspect setup/teardown and schema scripts together.
