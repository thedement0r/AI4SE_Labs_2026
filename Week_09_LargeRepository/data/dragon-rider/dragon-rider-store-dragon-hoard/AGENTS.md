# dragon-rider-store-dragon-hoard

CouchDB feature, property, and event storage with connection wrappers, repository views, and document beans.

Declares LightCouch, Ektorp, utils-json, and Lombok. Test classes include unfinished skeletons.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreDragonHoard](src/main/java/org/dragonrider/dragonhoard/store/PropertyStoreDragonHoard.java), [RelicVaultDragonHoard](src/main/java/org/dragonrider/dragonhoard/store/RelicVaultDragonHoard.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md), [dragon-rider-utils-json](../dragon-rider-utils-json/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-dragon-hoard.
