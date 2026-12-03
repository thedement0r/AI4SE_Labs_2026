# dragon-rider-store-sorceress-chronicle/src/main/java/org/dragonrider/sorceresschronicle

Backend connection, constants, and supporting types for dragon-rider-store-sorceress-chronicle. Cassandra feature/property/audit storage, CQL generation, connection handling, and row mapping.

## Local files

- [SorceressChronicleConnection.java](SorceressChronicleConnection.java) — Backend connection and initialization support.
- [SorceressChronicleConstants.java](SorceressChronicleConstants.java) — Local constants/configuration identifiers.
- [SorceressChronicleMapper.java](SorceressChronicleMapper.java) — Domain/backend mapper.
- [SorceressChronicleQueryBuilder.java](SorceressChronicleQueryBuilder.java) — Cassandra CQL statement construction.

## Child directories

- [store/](store/AGENTS.md) — Backend store adapters for dragon-rider-store-sorceress-chronicle, using core contracts and local connection/mapping helpers.

Related code (from imports): [org.dragonrider.audit](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.utils](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md), [org.dragonrider.utils.json](../../../../../../../dragon-rider-utils-json/src/main/java/org/dragonrider/utils/json/AGENTS.md), [org.dragonrider.core](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/core/AGENTS.md).

Test navigation: [module test sources](../../../../../test/java/AGENTS.md); fixtures or inherited suites may cover this package.
