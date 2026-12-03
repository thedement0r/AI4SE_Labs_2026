# dragon-rider-store-guild-charter/src/main/java/org/dragonrider/commonsconf

DragonCharter wraps a PropertyStore as Commons Configuration; PropertyStoreGuildCharter adapts Configuration in the other direction.

## Local files

- [DragonCharter.java](DragonCharter.java) — PropertyStore-to-Commons Configuration bridge.
- [PropertyStoreGuildCharter.java](PropertyStoreGuildCharter.java) — Property-store adapter; extends `AbstractPropertyStore`.

Related code (from imports): [org.dragonrider.property.store](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/property/store/AGENTS.md), [org.dragonrider.exception](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md), [org.dragonrider.property](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/property/AGENTS.md), [org.dragonrider.utils](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md).

Relevant tests: [DragonCharterTest.java](../../../../../test/java/org/dragonrider/commonsconf/DragonCharterTest.java), [PropertyStoreGuildCharterTest.java](../../../../../test/java/org/dragonrider/commonsconf/PropertyStoreGuildCharterTest.java).
