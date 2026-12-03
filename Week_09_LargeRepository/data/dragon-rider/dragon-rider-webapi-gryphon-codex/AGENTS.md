# dragon-rider-webapi-gryphon-codex

Jersey 2 application setup, API-key/security filters, request listeners, and HTTP feature/property clients.

Depends on webapi and utils-json, with Jersey/Grizzly/Jackson/Swagger integration and HTTP integration tests.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [DragonRiderApiApplicationGryphonCodex](src/main/java/org/dragonrider/web/api/DragonRiderApiApplicationGryphonCodex.java), [PropertyStoreHttp](src/main/java/org/dragonrider/web/jersey2/store/PropertyStoreHttp.java), [RelicVaultHttp](src/main/java/org/dragonrider/web/jersey2/store/RelicVaultHttp.java).

Module relationships: [dragon-rider-webapi](../dragon-rider-webapi/AGENTS.md), [dragon-rider-utils-json](../dragon-rider-utils-json/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Inspect local tests and their resource configuration.

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-webapi-gryphon-codex.
