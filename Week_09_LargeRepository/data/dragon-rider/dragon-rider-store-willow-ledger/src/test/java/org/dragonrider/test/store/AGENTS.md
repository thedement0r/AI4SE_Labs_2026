# dragon-rider-store-willow-ledger/src/test/java/org/dragonrider/test/store

Tests and supporting fixtures for store in dragon-rider-store-willow-ledger.

## Local files

- [TestWillowLedgerErrors.java](TestWillowLedgerErrors.java) — 2 locally annotated JUnit tests.
- [WillowLedgerEmbedDataSourceStoreTest.java](WillowLedgerEmbedDataSourceStoreTest.java) — Inherited JUnit contract tests; extends `RelicVaultTestSupport`.
- [WillowLedgerEventRepositoryTest.java](WillowLedgerEventRepositoryTest.java) — Inherited JUnit contract tests; extends `EventRepositoryTestSupport`.
- [WillowLedgerPropertyStorePrefixTest.java](WillowLedgerPropertyStorePrefixTest.java) — Inherited JUnit contract tests; extends `PropertyStoreTestSupport`.
- [WillowLedgerPropertyStoreTest.java](WillowLedgerPropertyStoreTest.java) — Inherited JUnit contract tests; extends `PropertyStoreTestSupport`.
- [WillowLedgerRelicVaultPrefixTest.java](WillowLedgerRelicVaultPrefixTest.java) — Inherited JUnit contract tests; extends `RelicVaultTestSupport`.
- [WillowLedgerRelicVaultTest.java](WillowLedgerRelicVaultTest.java) — Inherited JUnit contract tests; extends `RelicVaultTestSupport`.
- [WillowLedgerRelicVaultTestInitXml.java](WillowLedgerRelicVaultTestInitXml.java) — Inherited JUnit contract tests; extends `RelicVaultTestSupport`.
- [WillowLedgerStoresCreateSchema.java](WillowLedgerStoresCreateSchema.java) — 2 locally annotated JUnit tests.
- [WillowLedgerXMLDataSourceStoreTest.java](WillowLedgerXMLDataSourceStoreTest.java) — 7 locally annotated JUnit tests; extends `RelicVaultTestSupport`.

Related code (from imports): [org.dragonrider.willowledger.store](../../../../../../main/java/org/dragonrider/willowledger/store/AGENTS.md), [org.dragonrider.core](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/core/AGENTS.md), [org.dragonrider.property.store](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/property/store/AGENTS.md), [org.dragonrider.store](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/store/AGENTS.md).

Referenced local fixtures: [ff-store.sql](../../../../../resources/ff-store.sql), [ddl-prefix-schema.sql](../../../../../resources/ddl-prefix-schema.sql), [ddl-prefix-data.sql](../../../../../resources/ddl-prefix-data.sql).

Reusable test bases and datasets: [dragon-rider-test/](../../../../../../../../dragon-rider-test/AGENTS.md).

Database fixtures use Spring embedded database builders; inspect setup/teardown and schema scripts together.
