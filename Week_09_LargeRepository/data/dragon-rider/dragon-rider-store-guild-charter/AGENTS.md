# dragon-rider-store-guild-charter

Bidirectional adapters between core PropertyStore and Apache Commons Configuration.

Uses commons-configuration; DragonCharter exposes a PropertyStore as a Configuration.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [DragonCharter](src/main/java/org/dragonrider/commonsconf/DragonCharter.java), [PropertyStoreGuildCharter](src/main/java/org/dragonrider/commonsconf/PropertyStoreGuildCharter.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-guild-charter.
