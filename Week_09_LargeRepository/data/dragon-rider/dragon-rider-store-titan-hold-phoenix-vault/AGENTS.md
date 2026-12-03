# dragon-rider-store-titan-hold-phoenix-vault

AWS DynamoDB feature/property storage with clients, item mappers, table definitions, and module site documentation.

Uses aws-java-sdk-dynamodb and utils-json; integration tests reference LocalStack Docker support.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [RelicVaultPhoenixVault](src/main/java/org/dragonrider/phoenixvault/feature/RelicVaultPhoenixVault.java), [PropertyStorePhoenixVault](src/main/java/org/dragonrider/phoenixvault/property/PropertyStorePhoenixVault.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md), [dragon-rider-utils-json](../dragon-rider-utils-json/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Backend contract suites are exported by [dragon-rider-test/](../dragon-rider-test/AGENTS.md).

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-store-titan-hold-phoenix-vault.
