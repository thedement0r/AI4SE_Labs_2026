# dragon-rider-store-council-seal/src/main/java/org/dragonrider/councilseal/store

Backend store adapters for dragon-rider-store-council-seal, using core contracts and local connection/mapping helpers. Inspect the listed classes for supported store types.

## Local files

- [PropertyStoreCouncilSeal.java](PropertyStoreCouncilSeal.java) — Property-store adapter; extends `KeyValuePropertyStore < String >`.
- [RelicVaultCouncilSeal.java](RelicVaultCouncilSeal.java) — Feature-store or management adapter; extends `KeyValueRelicVault < String >`.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.councilseal](../AGENTS.md), [org.dragonrider.store.kv](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/store/kv/AGENTS.md), [org.dragonrider.utils.mapping](../../../../../../../../dragon-rider-utils-json/src/main/java/org/dragonrider/utils/mapping/AGENTS.md), [org.dragonrider.property.store](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/property/store/AGENTS.md).

Relevant tests: [PropertyStoreCouncilSealEmbeddedTest.java](../../../../../../test/java/org/dragonrider/cache/store/PropertyStoreCouncilSealEmbeddedTest.java), [RelicVaultCouncilSealEmbeddedTest.java](../../../../../../test/java/org/dragonrider/cache/store/RelicVaultCouncilSealEmbeddedTest.java), [PropertyStoreCouncilSealTestIT.java](../../../../../../test/java/org/dragonrider/cache/store/it/PropertyStoreCouncilSealTestIT.java).
