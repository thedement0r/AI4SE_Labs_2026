# dragon-rider-store-shaman-scroll-v3

MongoDB driver-v3 feature/property/event storage and BSON document mapping.

Declares mongo-java-driver with provided scope; tests use Fongo. Java packages retain the mongo name.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreMongo](src/main/java/org/dragonrider/mongo/store/PropertyStoreMongo.java), [RelicVaultMongo](src/main/java/org/dragonrider/mongo/store/RelicVaultMongo.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [.gitignore](.gitignore) — Local generated/editor artifact ignore rules.
- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-shaman-scroll-v3.
