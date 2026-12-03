# dragon-rider-store-raven-roost

Ehcache feature/property/event storage and caching, with Terracotta integration fixtures.

Uses Ehcache and utils-json; inspect tc-config.xml and integration-test plugins for clustered tests.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreRavenRoost](src/main/java/org/dragonrider/store/PropertyStoreRavenRoost.java), [RelicVaultRavenRoost](src/main/java/org/dragonrider/store/RelicVaultRavenRoost.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md), [dragon-rider-utils-json](../dragon-rider-utils-json/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [.gitignore](.gitignore) — Local generated/editor artifact ignore rules.
- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-raven-roost.
