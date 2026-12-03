# dragon-rider-store-storm-forge

Hazelcast feature/property stores and cache management built on the JSR-107 adapter.

Depends on store-rune-coffer and Hazelcast; storm-forge-config.xml provides test configuration.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreStormForge](src/main/java/org/dragonrider/stormforge/store/PropertyStoreStormForge.java), [RelicVaultStormForge](src/main/java/org/dragonrider/stormforge/store/RelicVaultStormForge.java).

Module relationships: [dragon-rider-store-rune-coffer](../dragon-rider-store-rune-coffer/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-storm-forge.
