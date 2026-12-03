# dragon-rider-store-knot-weaver/src/main/java/org/dragonrider/knotweaver/store

Backend store adapters for dragon-rider-store-knot-weaver, using core contracts and local connection/mapping helpers. Inspect the listed classes for supported store types.

## Local files

- [PropertyStoreKnotWeaver.java](PropertyStoreKnotWeaver.java) — Property-store adapter; extends `AbstractPropertyStore`.
- [RelicVaultKnotWeaver.java](RelicVaultKnotWeaver.java) — Feature-store or management adapter; extends `AbstractRelicVault`.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.knotweaver](../AGENTS.md), [org.dragonrider.knotweaver.mapper](../mapper/AGENTS.md), [org.dragonrider.exception](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md), [org.dragonrider.property](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/property/AGENTS.md).

Relevant tests: [PropertyStoreKnotWeaverTest.java](../../../../../../test/java/org/dragonrider/knotweaver/PropertyStoreKnotWeaverTest.java), [RelicVaultKnotWeaverLimitTest.java](../../../../../../test/java/org/dragonrider/knotweaver/RelicVaultKnotWeaverLimitTest.java), [RelicVaultKnotWeaverSchemaTest.java](../../../../../../test/java/org/dragonrider/knotweaver/RelicVaultKnotWeaverSchemaTest.java).
