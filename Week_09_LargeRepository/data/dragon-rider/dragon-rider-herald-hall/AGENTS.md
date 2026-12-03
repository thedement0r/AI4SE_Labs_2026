# dragon-rider-herald-hall

Command-line entry point, argument processing, and ANSI terminal output for administering DragonRider.

Uses rune-ward, rune-coffer, Commons CLI, Commons Lang, and Jansi. MainHeraldHall is the Java entry point.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [MainHeraldHall](src/main/java/org/dragonrider/heraldhall/MainHeraldHall.java).

Module relationships: [dragon-rider-rune-ward](../dragon-rider-rune-ward/AGENTS.md), [dragon-rider-store-rune-coffer](../dragon-rider-store-rune-coffer/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Inspect local tests and their resource configuration.

## Local files

- [README.md](README.md) — Existing overview and usage/configuration examples.
- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-herald-hall.
