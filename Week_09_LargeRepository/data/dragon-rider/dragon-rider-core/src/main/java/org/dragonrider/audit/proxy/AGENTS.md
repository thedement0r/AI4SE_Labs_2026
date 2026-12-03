# dragon-rider-core/src/main/java/org/dragonrider/audit/proxy

Feature/property store decorators that publish audit events around store operations.

## Local files

- [PropertyStoreAuditProxy.java](PropertyStoreAuditProxy.java) — Property-store adapter; implements `PropertyStore`.
- [RelicVaultAuditProxy.java](RelicVaultAuditProxy.java) — Feature-store or management adapter; implements `RelicVault`.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.audit](../AGENTS.md), [org.dragonrider](../../AGENTS.md), [org.dragonrider.core](../../core/AGENTS.md), [org.dragonrider.property](../../property/AGENTS.md).

Relevant tests: [PropertyStoreAuditProxyTest.java](../../../../../../test/java/org/dragonrider/test/audit/PropertyStoreAuditProxyTest.java), [RelicVaultAuditProxyTest.java](../../../../../../test/java/org/dragonrider/test/audit/RelicVaultAuditProxyTest.java), [DragonRiderTest.java](../../../../../../test/java/org/dragonrider/test/DragonRiderTest.java).
