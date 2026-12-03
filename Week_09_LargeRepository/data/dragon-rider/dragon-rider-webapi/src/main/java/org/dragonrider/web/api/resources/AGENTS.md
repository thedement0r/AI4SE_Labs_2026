# dragon-rider-webapi/src/main/java/org/dragonrider/web/api/resources

REST resources for status, features, groups, properties, stores, monitoring, and runtime exception mapping.

## Local files

- [AbstractResource.java](AbstractResource.java) — JAX-RS abstract resource.
- [DragonRiderResource.java](DragonRiderResource.java) — JAX-RS dragon rider resource.
- [FeatureResource.java](FeatureResource.java) — JAX-RS feature resource.
- [GroupResource.java](GroupResource.java) — JAX-RS group resource.
- [MonitoringResource.java](MonitoringResource.java) — JAX-RS monitoring resource.
- [PropertyResource.java](PropertyResource.java) — JAX-RS property resource.
- [PropertyStoreResource.java](PropertyStoreResource.java) — Property-store adapter; extends `AbstractResource`.
- [RelicVaultResource.java](RelicVaultResource.java) — Feature-store or management adapter; extends `AbstractResource`.
- [RuntimeExceptionMapper.java](RuntimeExceptionMapper.java) — Domain/backend mapper; implements `ExceptionMapper<RuntimeException>`.
- [package-info.java](package-info.java) — Package-level Javadoc.

## Child directories

- [domain/](domain/AGENTS.md) — API representation beans for features, properties, authorization, caches, stores, strategies, and charts.

Related code (from imports): [org.dragonrider.web](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/web/AGENTS.md), [org.dragonrider.web.api.resources.domain](domain/AGENTS.md), [org.dragonrider.exception](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md), [org.dragonrider.core](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/core/AGENTS.md).
