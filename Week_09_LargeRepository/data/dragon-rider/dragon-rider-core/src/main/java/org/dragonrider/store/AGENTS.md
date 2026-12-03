# dragon-rider-core/src/main/java/org/dragonrider/store

Shared RelicVault base, in-memory and JDBC RelicLedger backends, JDBC query construction, constants, and row conversion.

## Local files

- [AbstractRelicVault.java](AbstractRelicVault.java) — `abstract class AbstractRelicVault implements RelicVault`.
- [InMemoryRelicVault.java](InMemoryRelicVault.java) — In-memory feature store.
- [JdbcEventMapper.java](JdbcEventMapper.java) — JDBC result-to-event conversion.
- [JdbcFeatureMapper.java](JdbcFeatureMapper.java) — JDBC result-to-feature conversion.
- [JdbcQueryBuilder.java](JdbcQueryBuilder.java) — SQL construction with schema/table-prefix configuration.
- [JdbcStoreConstants.java](JdbcStoreConstants.java) — Local constants/configuration identifiers.
- [RelicLedger.java](RelicLedger.java) — Core JDBC feature store.
- [package-info.java](package-info.java) — Package-level Javadoc.

## Child directories

- [kv/](kv/AGENTS.md) — Backend-neutral key/value driver and feature/property/event repository implementations.

Related code (from imports): [org.dragonrider.utils](../utils/AGENTS.md), [org.dragonrider.audit](../audit/AGENTS.md), [org.dragonrider.core](../core/AGENTS.md), [org.dragonrider.exception](../exception/AGENTS.md).

Relevant tests: [RelicLedgerCoreTest.java](../../../../../test/java/org/dragonrider/test/store/RelicLedgerCoreTest.java), [RelicLedgerErrorTest.java](../../../../../test/java/org/dragonrider/test/store/RelicLedgerErrorTest.java), [RelicLedgerPrefixTest.java](../../../../../test/java/org/dragonrider/test/store/RelicLedgerPrefixTest.java).

Configuration/schema resources: [src/main/resources/](../../../../resources/AGENTS.md).
