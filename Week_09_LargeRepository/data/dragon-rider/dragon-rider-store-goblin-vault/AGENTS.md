# dragon-rider-store-goblin-vault

HBase feature, property, and audit storage with connection management and Put/result mapping.

Uses hbase-client and utils-json; README.MD describes table and column-family examples.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreGoblinVault](src/main/java/org/dragonrider/goblinvault/store/PropertyStoreGoblinVault.java), [RelicVaultGoblinVault](src/main/java/org/dragonrider/goblinvault/store/RelicVaultGoblinVault.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md), [dragon-rider-utils-json](../dragon-rider-utils-json/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [README.MD](README.MD) — Existing overview and usage/configuration examples.
- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-goblin-vault.
