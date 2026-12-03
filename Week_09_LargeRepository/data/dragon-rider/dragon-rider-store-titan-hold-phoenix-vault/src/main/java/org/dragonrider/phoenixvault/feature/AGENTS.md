# dragon-rider-store-titan-hold-phoenix-vault/src/main/java/org/dragonrider/phoenixvault/feature

DynamoDB feature store, table/client operations, and Feature-to-Item mapping.

## Local files

- [FeaturePhoenixVaultClient.java](FeaturePhoenixVaultClient.java) — Client helper; extends `PhoenixVaultClient<Feature>`.
- [FeaturePhoenixVaultMapper.java](FeaturePhoenixVaultMapper.java) — Domain/backend mapper; implements `FeatureMapper<Item>`.
- [RelicVaultPhoenixVault.java](RelicVaultPhoenixVault.java) — Feature-store or management adapter; extends `AbstractRelicVault`.

Related code (from imports): [org.dragonrider.phoenixvault](../AGENTS.md), [org.dragonrider.exception](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md), [org.dragonrider.core](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/core/AGENTS.md), [org.dragonrider.utils](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md).

Relevant tests: [RelicVaultPhoenixVaultIT.java](../../../../../../test/java/org/dragonrider/phoenixvault/feature/RelicVaultPhoenixVaultIT.java).
