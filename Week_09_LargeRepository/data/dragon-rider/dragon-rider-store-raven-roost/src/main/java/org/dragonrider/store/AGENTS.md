# dragon-rider-store-raven-roost/src/main/java/org/dragonrider/store

Backend store adapters for dragon-rider-store-raven-roost, using core contracts and local connection/mapping helpers. Inspect the listed classes for supported store types.

## Local files

- [EventRepositoryRavenRoost.java](EventRepositoryRavenRoost.java) — Audit-event adapter; extends `AbstractEventRepository`.
- [PropertyStoreRavenRoost.java](PropertyStoreRavenRoost.java) — Property-store adapter; extends `AbstractPropertyStore`.
- [RelicVaultRavenRoost.java](RelicVaultRavenRoost.java) — Feature-store or management adapter; extends `AbstractRelicVault`.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.exception](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md), [org.dragonrider.audit](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/AGENTS.md), [org.dragonrider.audit.repository](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/audit/repository/AGENTS.md), [org.dragonrider.ravenroost](../ravenroost/AGENTS.md).

Relevant tests: [PropertyStoreRavenRoostTest.java](../../../../../test/java/org/dragonrider/store/PropertyStoreRavenRoostTest.java), [RelicVaultRavenRoostTest.java](../../../../../test/java/org/dragonrider/store/RelicVaultRavenRoostTest.java), [RelicVaultTerracottaTestIT.java](../../../../../test/java/org/dragonrider/terracotta/it/RelicVaultTerracottaTestIT.java).
