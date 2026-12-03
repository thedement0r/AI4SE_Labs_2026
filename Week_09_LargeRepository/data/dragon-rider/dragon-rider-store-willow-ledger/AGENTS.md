# dragon-rider-store-willow-ledger

Spring JDBC feature/property/audit stores with row mappers and hit-count DTOs.

Uses spring-jdbc and core JDBC helpers; tests use embedded HSQLDB and named/prefixed schemas.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [AuditLedger](src/main/java/org/dragonrider/willowledger/store/AuditLedger.java), [CustodyLedger](src/main/java/org/dragonrider/willowledger/store/CustodyLedger.java), [TreasuryLedger](src/main/java/org/dragonrider/willowledger/store/TreasuryLedger.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-willow-ledger.
