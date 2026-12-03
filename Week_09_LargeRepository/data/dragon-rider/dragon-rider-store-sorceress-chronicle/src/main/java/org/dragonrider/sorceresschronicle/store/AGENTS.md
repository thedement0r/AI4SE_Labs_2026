# dragon-rider-store-sorceress-chronicle/src/main/java/org/dragonrider/sorceresschronicle/store

Backend store adapters for dragon-rider-store-sorceress-chronicle, using core contracts and local connection/mapping helpers. Inspect the listed classes for supported store types.

## Local files

- [EventRepositorySorceressChronicle.java](EventRepositorySorceressChronicle.java) — Audit-event adapter; extends `AbstractEventRepository`.
- [PropertyStoreSorceressChronicle.java](PropertyStoreSorceressChronicle.java) — Property-store adapter; extends `AbstractPropertyStore`.
- [RelicVaultSorceressChronicle.java](RelicVaultSorceressChronicle.java) — Feature-store or management adapter; extends `AbstractRelicVault`.

Related code (from imports): [org.dragonrider.sorceresschronicle](../AGENTS.md), [org.dragonrider.audit](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.utils](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md), [org.dragonrider.property](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/property/AGENTS.md).

Relevant tests: [EventRepositorySorceressChronicleTest.java](../../../../../../test/java/org/dragonrider/sorceresschronicle/EventRepositorySorceressChronicleTest.java), [PropertyStoreSorceressChronicleTest.java](../../../../../../test/java/org/dragonrider/sorceresschronicle/PropertyStoreSorceressChronicleTest.java), [RelicVaultSorceressChronicleTest.java](../../../../../../test/java/org/dragonrider/sorceresschronicle/RelicVaultSorceressChronicleTest.java).
