# dragon-rider-core

Feature-toggle facade, feature/property models, store contracts, strategies, auditing, caching, XML configuration, and JDBC implementations.

Core APIs use the JDK; test dependencies include JUnit, HSQLDB, Mockito, Spring JDBC, and Jackson.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [DragonRider](src/main/java/org/dragonrider/DragonRider.java), [PropertyStoreAuditProxy](src/main/java/org/dragonrider/audit/proxy/PropertyStoreAuditProxy.java), [RelicVaultAuditProxy](src/main/java/org/dragonrider/audit/proxy/RelicVaultAuditProxy.java), [RelicVault](src/main/java/org/dragonrider/core/RelicVault.java), [PropertyStore](src/main/java/org/dragonrider/property/store/PropertyStore.java).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Inspect local tests and their resource configuration.

## Local files

- [.gitignore](.gitignore) — Local generated/editor artifact ignore rules.
- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-core.
