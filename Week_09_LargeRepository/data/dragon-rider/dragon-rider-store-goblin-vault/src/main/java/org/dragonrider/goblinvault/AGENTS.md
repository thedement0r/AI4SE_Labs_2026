# dragon-rider-store-goblin-vault/src/main/java/org/dragonrider/goblinvault

Backend connection, constants, and supporting types for dragon-rider-store-goblin-vault. HBase feature, property, and audit storage with connection management and Put/result mapping.

## Local files

- [GoblinVaultConnection.java](GoblinVaultConnection.java) — Backend connection and initialization support.
- [GoblinVaultConstants.java](GoblinVaultConstants.java) — Local constants/configuration identifiers.

## Child directories

- [mapper/](mapper/AGENTS.md) — Conversions between core domain objects and backend representations for dragon-rider-store-goblin-vault.
- [store/](store/AGENTS.md) — Backend store adapters for dragon-rider-store-goblin-vault, using core contracts and local connection/mapping helpers.

Related code (from imports): [org.dragonrider.utils](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md).

Test navigation: [module test sources](../../../../../test/java/AGENTS.md); fixtures or inherited suites may cover this package.
