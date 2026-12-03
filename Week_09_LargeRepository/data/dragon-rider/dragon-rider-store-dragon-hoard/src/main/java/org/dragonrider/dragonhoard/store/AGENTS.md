# dragon-rider-store-dragon-hoard/src/main/java/org/dragonrider/dragonhoard/store

Backend store adapters for dragon-rider-store-dragon-hoard, using core contracts and local connection/mapping helpers. Inspect the listed classes for supported store types.

## Local files

- [EventStoreDragonHoard.java](EventStoreDragonHoard.java) — Audit-event adapter; extends `AbstractEventRepository`.
- [PropertyStoreDragonHoard.java](PropertyStoreDragonHoard.java) — Property-store adapter; extends `AbstractPropertyStore`.
- [RelicVaultDragonHoard.java](RelicVaultDragonHoard.java) — Feature-store or management adapter; extends `AbstractRelicVault`.

Related code (from imports): [org.dragonrider.dragonhoard](../AGENTS.md), [org.dragonrider.audit](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.exception](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md), [org.dragonrider.dragonhoard.document](../document/AGENTS.md).

Relevant tests: [EventStoreDragonHoardTest.java](../../../../../../test/java/org/dragonrider/dragonhoard/store/EventStoreDragonHoardTest.java), [PropertyStoreDragonHoardTest.java](../../../../../../test/java/org/dragonrider/dragonhoard/store/PropertyStoreDragonHoardTest.java), [RelicVaultDragonHoardTest.java](../../../../../../test/java/org/dragonrider/dragonhoard/store/RelicVaultDragonHoardTest.java).
