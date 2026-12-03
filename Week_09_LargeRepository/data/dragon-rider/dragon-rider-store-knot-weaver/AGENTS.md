# dragon-rider-store-knot-weaver

Neo4j graph-backed feature/property stores, Cypher queries, labels, relationships, and node mapping.

Uses neo4j and utils-json; README.md contains graph/query examples.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreKnotWeaver](src/main/java/org/dragonrider/knotweaver/store/PropertyStoreKnotWeaver.java), [RelicVaultKnotWeaver](src/main/java/org/dragonrider/knotweaver/store/RelicVaultKnotWeaver.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md), [dragon-rider-utils-json](../dragon-rider-utils-json/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [README.md](README.md) — Existing overview and usage/configuration examples.
- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-knot-weaver.
