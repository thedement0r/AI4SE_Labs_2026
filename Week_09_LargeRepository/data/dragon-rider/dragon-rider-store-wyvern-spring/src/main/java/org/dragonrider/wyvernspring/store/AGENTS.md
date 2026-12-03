# dragon-rider-store-wyvern-spring/src/main/java/org/dragonrider/wyvernspring/store

Backend store adapters for dragon-rider-store-wyvern-spring, using core contracts and local connection/mapping helpers. Inspect the listed classes for supported store types.

## Local files

- [EventRepositoryWyvernSpring.java](EventRepositoryWyvernSpring.java) — Audit-event adapter; extends `AbstractEventRepository`.
- [PropertyStoreWyvernSpring.java](PropertyStoreWyvernSpring.java) — Property-store adapter; extends `AbstractPropertyStore`.
- [RelicVaultWyvernSpring.java](RelicVaultWyvernSpring.java) — Feature-store or management adapter; extends `AbstractRelicVault`.

Related code (from imports): [org.dragonrider.audit](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.wyvernspring](../AGENTS.md), [org.dragonrider.utils](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md), [org.dragonrider.core](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/core/AGENTS.md).

Relevant tests: [EventRepositoryWyvernSpringTest.java](../../../../../../test/java/org/dragonrider/wyvernspring/store/EventRepositoryWyvernSpringTest.java), [PropertyStoreWyvernSpringTest.java](../../../../../../test/java/org/dragonrider/wyvernspring/store/PropertyStoreWyvernSpringTest.java), [RelicVaultWyvernSpringTest.java](../../../../../../test/java/org/dragonrider/wyvernspring/store/RelicVaultWyvernSpringTest.java).
