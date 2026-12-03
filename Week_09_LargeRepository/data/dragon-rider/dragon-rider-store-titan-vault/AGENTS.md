# dragon-rider-store-titan-vault

Couchbase feature/property storage with connection settings and JSON document mapping.

Uses the Couchbase Java client and utils-json. README.md documents buckets/indexes; EventRepositoryTitanVault contains a view-query helper rather than a complete event-store adapter.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreTitanVault](src/main/java/org/dragonrider/titanvault/store/PropertyStoreTitanVault.java), [RelicVaultTitanVault](src/main/java/org/dragonrider/titanvault/store/RelicVaultTitanVault.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md), [dragon-rider-utils-json](../dragon-rider-utils-json/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [README.md](README.md) — Existing overview and usage/configuration examples.
- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-titan-vault.
