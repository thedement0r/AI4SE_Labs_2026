# dragon-rider-store-storm-forge/src/main/java/org/dragonrider/stormforge/store

Backend store adapters for dragon-rider-store-storm-forge, using core contracts and local connection/mapping helpers. Inspect the listed classes for supported store types.

## Local files

- [PropertyStoreStormForge.java](PropertyStoreStormForge.java) — Property-store adapter; extends `PropertyStoreRuneCoffer`.
- [RelicVaultStormForge.java](RelicVaultStormForge.java) — Feature-store or management adapter; extends `RelicVaultRuneCoffer`.

Related code (from imports): [org.dragonrider.store](../../../../../../../../dragon-rider-store-rune-coffer/src/main/java/org/dragonrider/store/AGENTS.md), [org.dragonrider.cache](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/cache/AGENTS.md), [org.dragonrider.core](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/core/AGENTS.md), [org.dragonrider.stormforge](../AGENTS.md).

Relevant tests: [PropertyStoreStormForgeTest.java](../../../../../../test/java/org/dragonrider/stormforge/store/PropertyStoreStormForgeTest.java), [RelicVaultStormForgeTest.java](../../../../../../test/java/org/dragonrider/stormforge/store/RelicVaultStormForgeTest.java).
