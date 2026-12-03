# dragon-rider-store-phoenix-nest/src/main/java/org/dragonrider/store

Backend store adapters for dragon-rider-store-phoenix-nest, using core contracts and local connection/mapping helpers. Inspect the listed classes for supported store types.

## Local files

- [EventRepositoryPhoenixNest.java](EventRepositoryPhoenixNest.java) — Audit-event adapter; extends `AbstractEventRepository`.
- [PropertyStorePhoenixNest.java](PropertyStorePhoenixNest.java) — Property-store adapter; extends `AbstractPropertyStore`.
- [RelicVaultPhoenixNest.java](RelicVaultPhoenixNest.java) — Feature-store or management adapter; extends `AbstractRelicVault`.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.phoenixnest](../phoenixnest/AGENTS.md), [org.dragonrider.audit](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.exception](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md), [org.dragonrider.utils](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md).

Relevant tests: [PropertyStorePhoenixNestTestIT.java](../../../../../test/java/org/dragonrider/store/it/PropertyStorePhoenixNestTestIT.java), [RelicVaultPhoenixNestTestIT.java](../../../../../test/java/org/dragonrider/store/it/RelicVaultPhoenixNestTestIT.java).
