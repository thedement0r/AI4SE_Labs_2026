# dragon-rider-store-council-seal

Consul key/value feature and property stores using core key/value abstractions.

Uses consul-client and utils-json. Tests include embedded and external-service variants.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreCouncilSeal](src/main/java/org/dragonrider/councilseal/store/PropertyStoreCouncilSeal.java), [RelicVaultCouncilSeal](src/main/java/org/dragonrider/councilseal/store/RelicVaultCouncilSeal.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md), [dragon-rider-utils-json](../dragon-rider-utils-json/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-council-seal.
