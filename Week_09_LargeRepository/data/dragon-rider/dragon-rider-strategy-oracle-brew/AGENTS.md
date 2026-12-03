# dragon-rider-strategy-oracle-brew

Drools-backed ToggleDoctrine, request facts, and reusable rule-session service.

Uses drools-core and drools-compiler; tests exercise DRL-file and named-KBase setup.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [DragonRiderOracleBrewToggleDoctrine](src/main/java/org/dragonrider/oraclebrew/DragonRiderOracleBrewToggleDoctrine.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Inspect local tests and their resource configuration.

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-strategy-oracle-brew.
