# dragon-rider-store-rune-coffer/src/main/java/org/dragonrider/store

Backend store adapters for dragon-rider-store-rune-coffer, using core contracts and local connection/mapping helpers. Inspect the listed classes for supported store types.

## Local files

- [PropertyStoreRuneCoffer.java](PropertyStoreRuneCoffer.java) — Property-store adapter; extends `AbstractPropertyStore`.
- [RelicVaultRuneCoffer.java](RelicVaultRuneCoffer.java) — Feature-store or management adapter; extends `AbstractRelicVault`.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.exception](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md), [org.dragonrider.cache](../cache/AGENTS.md), [org.dragonrider.property.store](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/property/store/AGENTS.md), [org.dragonrider.utils](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md).

Relevant tests: [RelicVaultRuneCofferTest.java](../../../../../test/java/org/dragonrider/cache/store/RelicVaultRuneCofferTest.java), [RelicVaultRuneCofferTestRICache.java](../../../../../test/java/org/dragonrider/cache/store/RelicVaultRuneCofferTestRICache.java), [PropertyStoreRuneCofferTest.java](../../../../../test/java/org/dragonrider/propertystore/PropertyStoreRuneCofferTest.java).
