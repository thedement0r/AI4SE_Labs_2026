# dragon-rider-store-titan-hold-phoenix-vault/src/main/java/org/dragonrider/phoenixvault/property

DynamoDB property store, table/client operations, and Property-to-Item mapping.

## Local files

- [PropertyPhoenixVaultClient.java](PropertyPhoenixVaultClient.java) — Client helper.
- [PropertyPhoenixVaultMapper.java](PropertyPhoenixVaultMapper.java) — Domain/backend mapper; implements `PropertyMapper<Item>`.
- [PropertyStorePhoenixVault.java](PropertyStorePhoenixVault.java) — Property-store adapter; extends `AbstractPropertyStore`.

Related code (from imports): [org.dragonrider.phoenixvault](../AGENTS.md), [org.dragonrider.exception](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md), [org.dragonrider.property](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/property/AGENTS.md), [org.dragonrider.mapper](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/mapper/AGENTS.md).

Relevant tests: [PropertyStorePhoenixVaultIT.java](../../../../../../test/java/org/dragonrider/phoenixvault/property/PropertyStorePhoenixVaultIT.java).
