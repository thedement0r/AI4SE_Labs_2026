# dragon-rider-test/src/main/java/org/dragonrider/test

Shared assertions and dataset constants used by reusable backend contract tests.

## Local files

- [AssertDragonRider.java](AssertDragonRider.java) — Common domain-object assertions.
- [TestsDragonRiderConstants.java](TestsDragonRiderConstants.java) — Shared fixture identifiers and values.
- [package-info.java](package-info.java) — Package-level Javadoc.

## Child directories

- [audit/](audit/AGENTS.md) — EventRepositoryTestSupport defines reusable event-repository contract tests for backend modules.
- [cache/](cache/AGENTS.md) — AbstractCacheManagerJUnitTest supplies reusable cache-manager checks.
- [propertystore/](propertystore/AGENTS.md) — PropertyStoreTestSupport supplies reusable property-store contract checks.
- [security/](security/AGENTS.md) — DefaultAuthorisationManager supplies configurable authorization for tests.
- [store/](store/AGENTS.md) — RelicVaultTestSupport supplies reusable feature-store contract checks.

Related code (from imports): [org.dragonrider](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/AGENTS.md), [org.dragonrider.property](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/property/AGENTS.md).

Relevant tests: [AssertTest.java](../../../../../test/java/org/dragonrider/test/security/AssertTest.java).
