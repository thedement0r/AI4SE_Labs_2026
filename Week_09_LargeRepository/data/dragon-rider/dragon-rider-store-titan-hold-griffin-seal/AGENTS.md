# dragon-rider-store-titan-hold-griffin-seal

AWS Systems Manager Parameter Store adapter for DragonRider properties.

Uses aws-java-sdk-ssm and core; tests include a mocked-client variant and an IT variant.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [PropertyStoreTitanHoldGRIFFINSEAL](src/main/java/org/dragonrider/awsssm/store/PropertyStoreTitanHoldGRIFFINSEAL.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-titan-hold-griffin-seal.
