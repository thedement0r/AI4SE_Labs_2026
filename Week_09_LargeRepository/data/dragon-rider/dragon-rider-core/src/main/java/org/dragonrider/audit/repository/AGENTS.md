# dragon-rider-core/src/main/java/org/dragonrider/audit/repository

Audit persistence contract, shared repository behavior, in-memory storage, and JDBC SettlementLedger.

## Local files

- [AbstractEventRepository.java](AbstractEventRepository.java) — `abstract class AbstractEventRepository implements EventRepository`.
- [EventRepository.java](EventRepository.java) — Event persistence and audit-query contract.
- [InMemoryEventRepository.java](InMemoryEventRepository.java) — In-memory audit repository.
- [SettlementLedger.java](SettlementLedger.java) — Core JDBC audit repository.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.audit](../AGENTS.md), [org.dragonrider.utils](../../utils/AGENTS.md), [org.dragonrider.audit.chart](../chart/AGENTS.md), [org.dragonrider.store](../../store/AGENTS.md).

Relevant tests: [InMemoryEventRepositoryTest.java](../../../../../../test/java/org/dragonrider/test/audit/InMemoryEventRepositoryTest.java), [SettlementLedgerTest.java](../../../../../../test/java/org/dragonrider/test/audit/SettlementLedgerTest.java), [SettlementLedgerWithSchema.java](../../../../../../test/java/org/dragonrider/test/audit/SettlementLedgerWithSchema.java).
