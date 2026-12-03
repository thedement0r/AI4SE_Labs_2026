# dragon-rider-rune-ward

Spring AOP feature interception, feature/property injection, XML namespace parsing, and property placeholders.

Uses core, Spring context, and AOP Alliance; META-INF mappings register the Spring namespace.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [FeatureAdvisor](src/main/java/org/dragonrider/runeward/FeatureAdvisor.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Inspect local tests and their resource configuration.

## Local files

- [.gitignore](.gitignore) — Local generated/editor artifact ignore rules.
- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-rune-ward.
