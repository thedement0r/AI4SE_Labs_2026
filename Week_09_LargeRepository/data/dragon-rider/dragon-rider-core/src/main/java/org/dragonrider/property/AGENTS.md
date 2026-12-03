# dragon-rider-core/src/main/java/org/dragonrider/property

Typed runtime properties, generic Property abstraction, string EstateScroll, and serialization metadata beans.

## Local files

- [BasePropertyBean.java](BasePropertyBean.java) — Property metadata bean base.
- [EstateScroll.java](EstateScroll.java) — String-valued Property implementation.
- [Property.java](Property.java) — Generic typed property abstraction.
- [package-info.java](package-info.java) — Package-level Javadoc.
- Typed implementations: [PropertyBigDecimal](PropertyBigDecimal.java), [PropertyBigInteger](PropertyBigInteger.java), [PropertyBoolean](PropertyBoolean.java), [PropertyByte](PropertyByte.java), [PropertyCalendar](PropertyCalendar.java), [PropertyClass](PropertyClass.java), [PropertyDate](PropertyDate.java), [PropertyDouble](PropertyDouble.java), [PropertyFloat](PropertyFloat.java), [PropertyInstant](PropertyInstant.java), [PropertyInt](PropertyInt.java), [PropertyLocalDateTime](PropertyLocalDateTime.java), [PropertyLogLevel](PropertyLogLevel.java), [PropertyLong](PropertyLong.java), [PropertyShort](PropertyShort.java). Match generic value types and conversion methods when adding properties.

## Child directories

- [multi/](multi/AGENTS.md) — Abstract list, set, map, and collection properties combining metadata with collection interfaces.
- [store/](store/AGENTS.md) — PropertyStore contract, shared implementation, in-memory backend, JDBC EstateLedger, and JDBC mapping.
- [util/](util/AGENTS.md) — Property construction from type/name/value metadata and JSON-facing property beans.

Related code (from imports): [org.dragonrider.exception](../exception/AGENTS.md), [org.dragonrider.property.util](util/AGENTS.md), [org.dragonrider.utils](../utils/AGENTS.md).

Relevant tests: [PropertyTest.java](../../../../../test/java/org/dragonrider/test/property/PropertyTest.java), [PropertyFactoryTest.java](../../../../../test/java/org/dragonrider/test/property/PropertyFactoryTest.java), [AbstractPropertyStoreJunitTest.java](../../../../../test/java/org/dragonrider/test/property/AbstractPropertyStoreJunitTest.java).
