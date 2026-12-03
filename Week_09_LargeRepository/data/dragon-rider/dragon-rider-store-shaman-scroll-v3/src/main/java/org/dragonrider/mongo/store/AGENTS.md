# dragon-rider-store-shaman-scroll-v3/src/main/java/org/dragonrider/mongo/store

Backend store adapters for dragon-rider-store-shaman-scroll-v3, using core contracts and local connection/mapping helpers. Inspect the listed classes for supported store types.

## Local files

- [EventRepositoryMongo.java](EventRepositoryMongo.java) — Audit-event adapter; extends `AbstractEventRepository`.
- [PropertyStoreMongo.java](PropertyStoreMongo.java) — Property-store adapter; extends `AbstractPropertyStore`.
- [RelicVaultMongo.java](RelicVaultMongo.java) — Feature-store or management adapter; extends `AbstractRelicVault`.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.mongo](../AGENTS.md), [org.dragonrider.mongo.mapper](../mapper/AGENTS.md), [org.dragonrider.audit](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.exception](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md).

Relevant tests: [PropertyStoreMongoCollectionCore1Test.java](../../../../../../test/java/org/dragonrider/test/store/PropertyStoreMongoCollectionCore1Test.java), [RelicVaultMongoCollectionCore1Test.java](../../../../../../test/java/org/dragonrider/test/store/RelicVaultMongoCollectionCore1Test.java).
