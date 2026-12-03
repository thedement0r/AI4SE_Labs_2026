# dragon-rider-webapi/src/main/java/org/dragonrider/web/api

JAX-RS Jackson mapper and shared Swagger configuration.

## Local files

- [DragonRiderJacksonMapper.java](DragonRiderJacksonMapper.java) — Domain/backend mapper; extends `DragonRiderCustomObjectMapper implements ContextResolver<ObjectMapper>`.
- [DragonRiderSwaggerConfiguration.java](DragonRiderSwaggerConfiguration.java) — Shared Swagger configuration.
- [package-info.java](package-info.java) — Package-level Javadoc.

## Child directories

- [resources/](resources/AGENTS.md) — REST resources for status, features, groups, properties, stores, monitoring, and runtime exception mapping.
- [security/](security/AGENTS.md) — JAX-RS SecurityContext implementation and thread-associated context holder.

Related code (from imports): [org.dragonrider.utils.json](../../../../../../../../dragon-rider-utils-json/src/main/java/org/dragonrider/utils/json/AGENTS.md).
