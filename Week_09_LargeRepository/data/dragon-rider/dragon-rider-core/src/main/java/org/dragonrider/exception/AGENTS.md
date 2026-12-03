# dragon-rider-core/src/main/java/org/dragonrider/exception

Runtime exceptions for feature, group, property, and audit access/validation failures.

## Local files

- [AuditAccessException.java](AuditAccessException.java) — Runtime exception for audit access conditions.
- [FeatureAccessException.java](FeatureAccessException.java) — Runtime exception for feature access conditions.
- [FeatureAlreadyExistException.java](FeatureAlreadyExistException.java) — Runtime exception for feature already exist conditions.
- [FeatureNotFoundException.java](FeatureNotFoundException.java) — Runtime exception for feature not found conditions.
- [GroupNotFoundException.java](GroupNotFoundException.java) — Runtime exception for group not found conditions.
- [InvalidPropertyTypeException.java](InvalidPropertyTypeException.java) — Runtime exception for invalid property type conditions.
- [PropertyAccessException.java](PropertyAccessException.java) — Runtime exception for property access conditions.
- [PropertyAlreadyExistException.java](PropertyAlreadyExistException.java) — Runtime exception for property already exist conditions.
- [PropertyNotFoundException.java](PropertyNotFoundException.java) — Runtime exception for property not found conditions.
- [package-info.java](package-info.java) — Package-level Javadoc.

Relevant tests: [ExceptionsTest.java](../../../../../test/java/org/dragonrider/test/utils/ExceptionsTest.java), [CoreRelicVaultTestSupport.java](../../../../../test/java/org/dragonrider/test/store/CoreRelicVaultTestSupport.java), [AbstractPropertyStoreJunitTest.java](../../../../../test/java/org/dragonrider/test/property/AbstractPropertyStoreJunitTest.java).
