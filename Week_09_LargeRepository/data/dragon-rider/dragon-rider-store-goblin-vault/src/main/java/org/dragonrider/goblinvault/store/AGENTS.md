# dragon-rider-store-goblin-vault/src/main/java/org/dragonrider/goblinvault/store

Backend store adapters for dragon-rider-store-goblin-vault, using core contracts and local connection/mapping helpers. Inspect the listed classes for supported store types.

## Local files

- [EventRepositoryGoblinVault.java](EventRepositoryGoblinVault.java) — Audit-event adapter; extends `AbstractEventRepository`.
- [PropertyStoreGoblinVault.java](PropertyStoreGoblinVault.java) — Property-store adapter; extends `AbstractPropertyStore`.
- [RelicVaultGoblinVault.java](RelicVaultGoblinVault.java) — Feature-store or management adapter; extends `AbstractRelicVault`.

Related code (from imports): [org.dragonrider.goblinvault](../AGENTS.md), [org.dragonrider.audit](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.exception](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md), [org.dragonrider.goblinvault.mapper](../mapper/AGENTS.md).

Relevant tests: [EventRepositoryGoblinVaultTest.java](../../../../../../test/java/org/dragonrider/goblinvault/EventRepositoryGoblinVaultTest.java), [PropertyStoreGoblinVaultTest.java](../../../../../../test/java/org/dragonrider/goblinvault/PropertyStoreGoblinVaultTest.java), [RelicVaultGoblinVaultTest.java](../../../../../../test/java/org/dragonrider/goblinvault/RelicVaultGoblinVaultTest.java).
