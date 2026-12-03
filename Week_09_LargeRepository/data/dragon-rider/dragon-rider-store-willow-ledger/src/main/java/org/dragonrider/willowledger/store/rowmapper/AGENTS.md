# dragon-rider-store-willow-ledger/src/main/java/org/dragonrider/willowledger/store/rowmapper

Spring RowMapper implementations for features, properties, events, roles, and hit counts.

## Local files

- [CustomPropertyRowMapper.java](CustomPropertyRowMapper.java) — Domain/backend mapper; extends `JdbcPropertyMapper implements RowMapper<Property<?>>`.
- [EventRowMapper.java](EventRowMapper.java) — Domain/backend mapper; extends `JdbcEventMapper implements RowMapper<Event>`.
- [FeatureRowMapper.java](FeatureRowMapper.java) — Domain/backend mapper; implements `RowMapper<Feature>`.
- [HitCountRowMapper.java](HitCountRowMapper.java) — Domain/backend mapper; implements `RowMapper<HitCountDto>`.
- [RoleRowMapper.java](RoleRowMapper.java) — Domain/backend mapper; implements `RowMapper<Integer>`.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.store](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/store/AGENTS.md), [org.dragonrider.property](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/property/AGENTS.md), [org.dragonrider.audit](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.core](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/core/AGENTS.md).

Test navigation: [module test sources](../../../../../../../test/java/AGENTS.md); fixtures or inherited suites may cover this package.
