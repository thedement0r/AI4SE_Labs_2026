# dragon-rider-utils-json

Jackson JSON parsers and string mappers for core features, properties, and audit events.

Depends on core and jackson-databind; storage and REST modules consume these mappings.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [FeatureJsonParser](src/main/java/org/dragonrider/utils/json/FeatureJsonParser.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Inspect local tests and their resource configuration.

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-utils-json.
