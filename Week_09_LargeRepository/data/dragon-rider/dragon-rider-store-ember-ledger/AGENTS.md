# dragon-rider-store-ember-ledger

Netflix Archaius property-store integration and a polled configuration source.

Extends store-guild-charter and uses Archaius plus Spring context.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreEmberLedger](src/main/java/org/dragonrider/emberledger/PropertyStoreEmberLedger.java).

Module relationships: [dragon-rider-store-guild-charter](../dragon-rider-store-guild-charter/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-ember-ledger.
