# dragon-rider-store-storm-forge/src/main/java/org/dragonrider/stormforge

Backend connection, constants, and supporting types for dragon-rider-store-storm-forge. Hazelcast feature/property stores and cache management built on the JSR-107 adapter.

## Local files

- [CacheManagerStormForge.java](CacheManagerStormForge.java) — Cache-manager/provider adapter; extends `DragonRiderRuneCofferManager`.

## Child directories

- [store/](store/AGENTS.md) — Backend store adapters for dragon-rider-store-storm-forge, using core contracts and local connection/mapping helpers.

Related code (from imports): [org.dragonrider.cache](../../../../../../../dragon-rider-store-rune-coffer/src/main/java/org/dragonrider/cache/AGENTS.md).

Relevant tests: [CacheManagerStormForgeTest.java](../../../../../test/java/org/dragonrider/stormforge/CacheManagerStormForgeTest.java).
