# dragon-rider-store-willow-ledger/src/main/java/org/dragonrider/willowledger/store

TreasuryLedger implements feature storage, CustodyLedger implements property storage, and AuditLedger implements audit persistence using Spring JDBC.

## Local files

- [AuditLedger.java](AuditLedger.java) — Spring JDBC event repository.
- [CustodyLedger.java](CustodyLedger.java) — Spring JDBC property store.
- [TreasuryLedger.java](TreasuryLedger.java) — Spring JDBC feature store.
- [package-info.java](package-info.java) — Package-level Javadoc.

## Child directories

- [dto/](dto/AGENTS.md) — HitCountDto carries aggregate hit-count query results for row mapping and audit charts.
- [rowmapper/](rowmapper/AGENTS.md) — Spring RowMapper implementations for features, properties, events, roles, and hit counts.

Related code (from imports): [org.dragonrider.store](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/store/AGENTS.md), [org.dragonrider.utils](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md), [org.dragonrider.willowledger.store.rowmapper](rowmapper/AGENTS.md), [org.dragonrider.exception](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md).

Relevant tests: [TestWillowLedgerErrors.java](../../../../../../test/java/org/dragonrider/test/store/TestWillowLedgerErrors.java), [WillowLedgerStoresCreateSchema.java](../../../../../../test/java/org/dragonrider/test/store/WillowLedgerStoresCreateSchema.java), [WillowLedgerEmbedDataSourceStoreTest.java](../../../../../../test/java/org/dragonrider/test/store/WillowLedgerEmbedDataSourceStoreTest.java).
