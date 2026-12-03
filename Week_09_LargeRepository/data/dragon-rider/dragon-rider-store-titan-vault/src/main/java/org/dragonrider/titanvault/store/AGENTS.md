# dragon-rider-store-titan-vault/src/main/java/org/dragonrider/titanvault/store

Backend store adapters for dragon-rider-store-titan-vault, using core contracts and local connection/mapping helpers. Inspect the listed classes for supported store types.

## Local files

- [EventRepositoryTitanVault.java](EventRepositoryTitanVault.java) — Couchbase view-query helper; does not implement the core EventRepository contract.
- [PropertyStoreTitanVault.java](PropertyStoreTitanVault.java) — Property-store adapter; extends `AbstractPropertyStore`.
- [RelicVaultTitanVault.java](RelicVaultTitanVault.java) — Feature-store or management adapter; extends `AbstractRelicVault`.

Related code (from imports): [org.dragonrider.titanvault](../AGENTS.md), [org.dragonrider.titanvault.mapper](../mapper/AGENTS.md), [org.dragonrider.utils](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md), [org.dragonrider.utils.json](../../../../../../../../dragon-rider-utils-json/src/main/java/org/dragonrider/utils/json/AGENTS.md).

Relevant tests: [PropertyStoreTitanVaultTest.java](../../../../../../test/java/org/dragonrider/titanvault/test/PropertyStoreTitanVaultTest.java), [RelicVaultTitanVaultTest.java](../../../../../../test/java/org/dragonrider/titanvault/test/RelicVaultTitanVaultTest.java).
