# dragon-rider-store-phoenix-nest

Redis feature/property/audit storage and a distributed cache manager.

Uses Jedis and utils-json; the POM binds a Redis Maven plugin to integration-test setup and shutdown.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStorePhoenixNest](src/main/java/org/dragonrider/store/PropertyStorePhoenixNest.java), [RelicVaultPhoenixNest](src/main/java/org/dragonrider/store/RelicVaultPhoenixNest.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md), [dragon-rider-utils-json](../dragon-rider-utils-json/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-phoenix-nest.
