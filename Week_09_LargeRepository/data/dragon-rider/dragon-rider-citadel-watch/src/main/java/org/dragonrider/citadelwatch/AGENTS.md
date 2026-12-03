# dragon-rider-citadel-watch/src/main/java/org/dragonrider/citadelwatch

Management exposure through DRAGONRIDERMBean, RelicVaultMBean, and its Spring-backed RelicVault implementation.

## Local files

- [DRAGONRIDERMBean.java](DRAGONRIDERMBean.java) — Management facade exposing DragonRider status and feature operations.
- [RelicVaultMBean.java](RelicVaultMBean.java) — Empty implementation skeleton; no executable body.
- [RelicVaultMBeanSpring.java](RelicVaultMBeanSpring.java) — Feature-store or management adapter; implements `RelicVault`.
- [package-info.java](package-info.java) — Package-level Javadoc.

## Child directories

- [client/](client/AGENTS.md) — Management-client placeholders for feature, property, and event repositories; inspect the bodies before assuming remote operations are implemented.

Related code (from imports): [org.dragonrider.core](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/core/AGENTS.md), [org.dragonrider](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/AGENTS.md).

Relevant tests: [DRAGONRIDERMBeanTest.java](../../../../../test/java/org/dragonrider/citadelwatch/DRAGONRIDERMBeanTest.java), [RelicVaultCitadelWatchClientTest.java](../../../../../test/java/org/dragonrider/citadelwatch/client/RelicVaultCitadelWatchClientTest.java).
