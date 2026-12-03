# dragon-rider-store-titan-vault/src/main/java/org/dragonrider/titanvault

Backend connection, constants, and supporting types for dragon-rider-store-titan-vault. Couchbase feature/property storage with connection settings and JSON document mapping.

## Local files

- [TitanVaultConnection.java](TitanVaultConnection.java) — Backend connection and initialization support.
- [TitanVaultConstants.java](TitanVaultConstants.java) — Local constants/configuration identifiers.

## Child directories

- [mapper/](mapper/AGENTS.md) — Conversions between core domain objects and backend representations for dragon-rider-store-titan-vault.
- [store/](store/AGENTS.md) — Backend store adapters for dragon-rider-store-titan-vault, using core contracts and local connection/mapping helpers.

Related code (from imports): [org.dragonrider.utils](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md), [org.dragonrider.audit](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md).

Relevant tests: [PropertyStoreTitanVaultTest.java](../../../../../test/java/org/dragonrider/titanvault/test/PropertyStoreTitanVaultTest.java), [RelicVaultTitanVaultTest.java](../../../../../test/java/org/dragonrider/titanvault/test/RelicVaultTitanVaultTest.java).
