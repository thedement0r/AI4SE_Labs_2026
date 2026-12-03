# dragon-rider-security-spring

Spring Security adapter for the core authorization contract.

Uses core, Spring context, and Spring Security core/web/config.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [SpringSecurityAuthorisationManager](src/main/java/org/dragonrider/security/SpringSecurityAuthorisationManager.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Inspect local tests and their resource configuration.

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-security-spring.
