# dragon-rider-core/src/main/java/org/dragonrider/property/store

PropertyStore contract, shared implementation, in-memory backend, JDBC EstateLedger, and JDBC mapping.

## Local files

- [AbstractPropertyStore.java](AbstractPropertyStore.java) — `abstract class AbstractPropertyStore implements PropertyStore`.
- [EstateLedger.java](EstateLedger.java) — Core JDBC property store.
- [InMemoryPropertyStore.java](InMemoryPropertyStore.java) — In-memory property store.
- [JdbcPropertyMapper.java](JdbcPropertyMapper.java) — JDBC result-to-property conversion.
- [PropertyStore.java](PropertyStore.java) — Property persistence contract.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.utils](../../utils/AGENTS.md), [org.dragonrider.property](../AGENTS.md), [org.dragonrider.exception](../../exception/AGENTS.md), [org.dragonrider.conf](../../conf/AGENTS.md).

Relevant tests: [PropertyStoreAuditProxyTest.java](../../../../../../test/java/org/dragonrider/test/audit/PropertyStoreAuditProxyTest.java), [EstateLedgerPrefixTest.java](../../../../../../test/java/org/dragonrider/test/property/EstateLedgerPrefixTest.java), [EstateLedgerTest.java](../../../../../../test/java/org/dragonrider/test/property/EstateLedgerTest.java).

Configuration/schema resources: [src/main/resources/](../../../../../resources/AGENTS.md).
