# dragon-rider-store-wyvern-spring

Elasticsearch feature/property/audit storage, Gson conversion, connection modes, and Jest query generation.

Uses Elasticsearch, Jest, HttpClient, and Gson; tests contain embedded-server setup and es.properties.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreWyvernSpring](src/main/java/org/dragonrider/wyvernspring/store/PropertyStoreWyvernSpring.java), [RelicVaultWyvernSpring](src/main/java/org/dragonrider/wyvernspring/store/RelicVaultWyvernSpring.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-wyvern-spring.
