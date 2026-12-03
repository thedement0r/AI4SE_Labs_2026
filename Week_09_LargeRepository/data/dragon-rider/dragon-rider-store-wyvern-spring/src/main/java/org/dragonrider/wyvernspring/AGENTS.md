# dragon-rider-store-wyvern-spring/src/main/java/org/dragonrider/wyvernspring

Backend connection, constants, and supporting types for dragon-rider-store-wyvern-spring. Elasticsearch feature/property/audit storage, Gson conversion, connection modes, and Jest query generation.

## Local files

- [FeatureConverter.java](FeatureConverter.java) — Gson feature serializer/deserializer.
- [PropertyConverter.java](PropertyConverter.java) — Gson property serializer/deserializer.
- [WyvernSpringConnection.java](WyvernSpringConnection.java) — Backend connection and initialization support.
- [WyvernSpringConnectionMode.java](WyvernSpringConnectionMode.java) — Elasticsearch connection-mode options.
- [WyvernSpringConstants.java](WyvernSpringConstants.java) — Local constants/configuration identifiers.
- [WyvernSpringQueryBuilder.java](WyvernSpringQueryBuilder.java) — Jest query construction.

## Child directories

- [store/](store/AGENTS.md) — Backend store adapters for dragon-rider-store-wyvern-spring, using core contracts and local connection/mapping helpers.

Related code (from imports): [org.dragonrider.property](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/property/AGENTS.md), [org.dragonrider.core](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/core/AGENTS.md), [org.dragonrider.audit](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.property.util](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/property/util/AGENTS.md).

Relevant tests: [EventRepositoryWyvernSpringTest.java](../../../../../test/java/org/dragonrider/wyvernspring/store/EventRepositoryWyvernSpringTest.java), [PropertyStoreWyvernSpringTest.java](../../../../../test/java/org/dragonrider/wyvernspring/store/PropertyStoreWyvernSpringTest.java), [RelicVaultWyvernSpringTest.java](../../../../../test/java/org/dragonrider/wyvernspring/store/RelicVaultWyvernSpringTest.java).
