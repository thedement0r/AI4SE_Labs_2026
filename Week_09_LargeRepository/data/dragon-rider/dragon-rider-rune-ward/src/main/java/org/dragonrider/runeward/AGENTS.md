# dragon-rider-rune-ward/src/main/java/org/dragonrider/runeward

Flip annotation, execution-context location enum, method interceptor, and Spring auto-proxy creator.

## Local files

- [ContextLocation.java](ContextLocation.java) — Toggle-context source selection for interception.
- [FeatureAdvisor.java](FeatureAdvisor.java) — AOP feature method interceptor.
- [FeatureAutoProxy.java](FeatureAutoProxy.java) — Spring feature auto-proxy creator.
- [Flip.java](Flip.java) — Feature-interception annotation.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.utils](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md), [org.dragonrider.core](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/core/AGENTS.md), [org.dragonrider](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/AGENTS.md).

Relevant tests: [FlippingRepositoryStereotype.java](../../../../../test/java/org/dragonrider/runeward/test/service/FlippingRepositoryStereotype.java), [FlippingServiceStereotype.java](../../../../../test/java/org/dragonrider/runeward/test/service/FlippingServiceStereotype.java), [FeatureAdvisorBisTest.java](../../../../../test/java/org/dragonrider/runeward/FeatureAdvisorBisTest.java).
