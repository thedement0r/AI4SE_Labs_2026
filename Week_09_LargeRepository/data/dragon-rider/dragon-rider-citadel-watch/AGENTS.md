# dragon-rider-citadel-watch

Management MBeans and clients for inspecting and changing features through the management interface.

Uses core and Spring context/JMX support; README.md describes MBean registration.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [DRAGONRIDERMBean](src/main/java/org/dragonrider/citadelwatch/DRAGONRIDERMBean.java), [RelicVaultMBean](src/main/java/org/dragonrider/citadelwatch/RelicVaultMBean.java), [RelicVaultMBeanSpring](src/main/java/org/dragonrider/citadelwatch/RelicVaultMBeanSpring.java), [PropertyStoreCitadelWatchClient](src/main/java/org/dragonrider/citadelwatch/client/PropertyStoreCitadelWatchClient.java), [RelicVaultCitadelWatchClient](src/main/java/org/dragonrider/citadelwatch/client/RelicVaultCitadelWatchClient.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Inspect local tests and their resource configuration.

## Local files

- [README.md](README.md) — Existing overview and usage/configuration examples.
- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-citadel-watch.
