# dragon-rider-store-ember-forge

Apache Ignite feature/property stores and cache management layered over the JSR-107 adapter.

Depends on store-rune-coffer and ignite-core; runecoffer/ supplies CacheManager and CachingProvider adapters.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreEmberForge](src/main/java/org/dragonrider/emberforge/store/PropertyStoreEmberForge.java), [RelicVaultEmberForge](src/main/java/org/dragonrider/emberforge/store/RelicVaultEmberForge.java).

Module relationships: [dragon-rider-store-rune-coffer](../dragon-rider-store-rune-coffer/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-ember-forge.
