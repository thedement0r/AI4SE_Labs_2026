# dragon-rider-core/src/test/java/org/dragonrider/test/property

Tests and supporting fixtures for property in dragon-rider-core.

## Local files

- [AbstractPropertyStoreJunitTest.java](AbstractPropertyStoreJunitTest.java) — 39 locally annotated JUnit tests.
- [CardinalPoint.java](CardinalPoint.java) — Test fixture/helper; extends `Property`.
- [EstateLedgerErrorTest.java](EstateLedgerErrorTest.java) — 9 locally annotated JUnit tests.
- [EstateLedgerPrefixTest.java](EstateLedgerPrefixTest.java) — Inherited JUnit contract tests; extends `AbstractPropertyStoreJunitTest`.
- [EstateLedgerSchemaTest.java](EstateLedgerSchemaTest.java) — 1 locally annotated JUnit test.
- [EstateLedgerTest.java](EstateLedgerTest.java) — 2 locally annotated JUnit tests; extends `AbstractPropertyStoreJunitTest`.
- [InMemoryPropertiesStoreTest.java](InMemoryPropertiesStoreTest.java) — 15 locally annotated JUnit tests; extends `AbstractPropertyStoreJunitTest`.
- [MultiValuedPropertyTest.java](MultiValuedPropertyTest.java) — 6 locally annotated JUnit tests.
- [PropertyFactoryTest.java](PropertyFactoryTest.java) — 11 locally annotated JUnit tests.
- [PropertyTest.java](PropertyTest.java) — 31 locally annotated JUnit tests.

Related code (from imports): [org.dragonrider.property](../../../../../../main/java/org/dragonrider/property/AGENTS.md), [org.dragonrider.property.store](../../../../../../main/java/org/dragonrider/property/store/AGENTS.md), [org.dragonrider.exception](../../../../../../main/java/org/dragonrider/exception/AGENTS.md), [org.dragonrider.utils](../../../../../../main/java/org/dragonrider/utils/AGENTS.md).

Referenced local fixtures: [ddl-prefix-schema.sql](../../../../../resources/ddl-prefix-schema.sql), [ddl-prefix-data.sql](../../../../../resources/ddl-prefix-data.sql), [ff-store.sql](../../../../../resources/ff-store.sql).

Reusable test bases and datasets: [dragon-rider-test/](../../../../../../../../dragon-rider-test/AGENTS.md).

Database fixtures use Spring embedded database builders; inspect setup/teardown and schema scripts together.
