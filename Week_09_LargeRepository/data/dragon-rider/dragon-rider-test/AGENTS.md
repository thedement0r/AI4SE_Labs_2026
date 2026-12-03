# dragon-rider-test

Reusable JUnit assertions, backend contract test bases, cache tests, security helpers, and common feature fixtures.

Depends on core and JUnit in main scope so other modules can extend its test-support classes.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [EventRepositoryTestSupport](src/main/java/org/dragonrider/test/audit/EventRepositoryTestSupport.java), [PropertyStoreTestSupport](src/main/java/org/dragonrider/test/propertystore/PropertyStoreTestSupport.java), [RelicVaultTestSupport](src/main/java/org/dragonrider/test/store/RelicVaultTestSupport.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Inspect local tests and their resource configuration.

## Local files

- [.gitignore](.gitignore) — Local generated/editor artifact ignore rules.
- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-test.
