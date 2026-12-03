# dragon-rider-store-rune-coffer

Provider-independent JSR-107 feature/property storage and cache management.

Uses javax.cache; test dependencies include its reference implementation, Ehcache, and Hazelcast. Ignite and Hazelcast modules extend this adapter.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreRuneCoffer](src/main/java/org/dragonrider/store/PropertyStoreRuneCoffer.java), [RelicVaultRuneCoffer](src/main/java/org/dragonrider/store/RelicVaultRuneCoffer.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [.gitignore](.gitignore) — Local generated/editor artifact ignore rules.
- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-rune-coffer.
