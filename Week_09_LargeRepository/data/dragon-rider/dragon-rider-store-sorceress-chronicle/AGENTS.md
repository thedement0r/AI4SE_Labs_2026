# dragon-rider-store-sorceress-chronicle

Cassandra feature/property/audit storage, CQL generation, connection handling, and row mapping.

Uses the DataStax driver and utils-json. Its POM includes Cassandra lifecycle setup; inspect the existing POM structure before building.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreSorceressChronicle](src/main/java/org/dragonrider/sorceresschronicle/store/PropertyStoreSorceressChronicle.java), [RelicVaultSorceressChronicle](src/main/java/org/dragonrider/sorceresschronicle/store/RelicVaultSorceressChronicle.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md), [dragon-rider-utils-json](../dragon-rider-utils-json/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [.toDelete](.toDelete) — Empty existing module marker.
- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-sorceress-chronicle.
