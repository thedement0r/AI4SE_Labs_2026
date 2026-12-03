# dragon-rider-webapi

Shared JAX-RS REST resources, representation beans, Jackson/Swagger configuration, and security context.

Uses core, utils-json, JAX-RS 1.x API, Swagger, and Jackson annotations; gryphon-codex supplies the Jersey 2 runtime.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreResource](src/main/java/org/dragonrider/web/api/resources/PropertyStoreResource.java), [RelicVaultResource](src/main/java/org/dragonrider/web/api/resources/RelicVaultResource.java), [PropertyStoreApiBean](src/main/java/org/dragonrider/web/api/resources/domain/PropertyStoreApiBean.java), [RelicVaultApiBean](src/main/java/org/dragonrider/web/api/resources/domain/RelicVaultApiBean.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md), [dragon-rider-utils-json](../dragon-rider-utils-json/AGENTS.md).

No module-local src/test directory exists in this checkout.

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-webapi.
