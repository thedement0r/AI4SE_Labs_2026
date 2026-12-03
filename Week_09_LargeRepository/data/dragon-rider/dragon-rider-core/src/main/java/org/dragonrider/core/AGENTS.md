# dragon-rider-core/src/main/java/org/dragonrider/core

Feature model, RelicVault persistence interface, ToggleDoctrine strategy contract, and ToggleContext execution data.

## Local files

- [Feature.java](Feature.java) — Feature definition and metadata model.
- [RelicVault.java](RelicVault.java) — Feature persistence contract.
- [ToggleContext.java](ToggleContext.java) — Execution data passed to toggle strategies.
- [ToggleDoctrine.java](ToggleDoctrine.java) — Feature-evaluation strategy contract.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.utils](../utils/AGENTS.md), [org.dragonrider.exception](../exception/AGENTS.md), [org.dragonrider.property](../property/AGENTS.md), [org.dragonrider.property.util](../property/util/AGENTS.md).

Relevant tests: [FeatureJsonMarshallTest.java](../../../../../test/java/org/dragonrider/test/utils/FeatureJsonMarshallTest.java), [FeatureTest.java](../../../../../test/java/org/dragonrider/test/FeatureTest.java), [RelicVaultAuditProxyTest.java](../../../../../test/java/org/dragonrider/test/audit/RelicVaultAuditProxyTest.java).
