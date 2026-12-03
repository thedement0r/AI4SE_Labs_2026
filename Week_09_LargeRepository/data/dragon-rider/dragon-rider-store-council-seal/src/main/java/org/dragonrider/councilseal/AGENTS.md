# dragon-rider-store-council-seal/src/main/java/org/dragonrider/councilseal

Backend connection, constants, and supporting types for dragon-rider-store-council-seal. Consul key/value feature and property stores using core key/value abstractions.

## Local files

- [CouncilSealConnection.java](CouncilSealConnection.java) — Backend connection and initialization support.
- [CouncilSealConstants.java](CouncilSealConstants.java) — Local constants/configuration identifiers.
- [package-info.java](package-info.java) — Package-level Javadoc.

## Child directories

- [store/](store/AGENTS.md) — Backend store adapters for dragon-rider-store-council-seal, using core contracts and local connection/mapping helpers.

Related code (from imports): [org.dragonrider.audit](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.store.kv](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/store/kv/AGENTS.md).

Relevant tests: [PropertyStoreCouncilSealEmbeddedTest.java](../../../../../test/java/org/dragonrider/cache/store/PropertyStoreCouncilSealEmbeddedTest.java), [RelicVaultCouncilSealEmbeddedTest.java](../../../../../test/java/org/dragonrider/cache/store/RelicVaultCouncilSealEmbeddedTest.java), [PropertyStoreCouncilSealTestIT.java](../../../../../test/java/org/dragonrider/cache/store/it/PropertyStoreCouncilSealTestIT.java).
