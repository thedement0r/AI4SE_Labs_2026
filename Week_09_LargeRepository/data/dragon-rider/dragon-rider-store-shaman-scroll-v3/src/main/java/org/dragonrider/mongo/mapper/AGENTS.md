# dragon-rider-store-shaman-scroll-v3/src/main/java/org/dragonrider/mongo/mapper

Conversions between core domain objects and backend representations for dragon-rider-store-shaman-scroll-v3.

## Local files

- [FeatureDocumentBuilder.java](FeatureDocumentBuilder.java) — BSON feature document builder.
- [MongoEventMapper.java](MongoEventMapper.java) — Domain/backend mapper; implements `EventMapper< Document >`.
- [MongoFeatureMapper.java](MongoFeatureMapper.java) — Domain/backend mapper; implements `FeatureMapper<Document>`.
- [MongoPropertyMapper.java](MongoPropertyMapper.java) — Domain/backend mapper; implements `PropertyMapper<Document>`.
- [PropertyDocumentBuilder.java](PropertyDocumentBuilder.java) — BSON property document builder.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.mongo](../AGENTS.md), [org.dragonrider.audit](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.mapper](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/mapper/AGENTS.md), [org.dragonrider.core](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/core/AGENTS.md).

Relevant tests: [DBObjectBuilderTest.java](../../../../../../test/java/org/dragonrider/test/store/DBObjectBuilderTest.java), [PropertyStoreMongoCollectionCore1Test.java](../../../../../../test/java/org/dragonrider/test/store/PropertyStoreMongoCollectionCore1Test.java).
