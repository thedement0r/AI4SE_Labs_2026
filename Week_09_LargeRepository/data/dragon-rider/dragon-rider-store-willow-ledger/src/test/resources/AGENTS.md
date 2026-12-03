# dragon-rider-store-willow-ledger/src/test/resources

Classpath test fixtures for dragon-rider-store-willow-ledger: xml, sql resources. Read alongside their consuming tests.

## Local files

- [applicationContext-jdbc-test.xml](applicationContext-jdbc-test.xml) — Spring bean/context configuration.
- [ddl-prefix-data.sql](ddl-prefix-data.sql) — SQL fixture data/statements.
- [ddl-prefix-schema.sql](ddl-prefix-schema.sql) — Schema creation including `T_DRAGONRIDER_FEATURES_01`, `T_DRAGONRIDER_ROLES_01`, `T_DRAGONRIDER_CUSTOM_PROPERTIES_01`.
- [ff-store.sql](ff-store.sql) — SQL fixture data/statements.
- [schemanamed-ff-store.sql](schemanamed-ff-store.sql) — SQL fixture data/statements.

Consumers: [module Java tests](../java/AGENTS.md). Resource names are classpath-sensitive; retain intentional invalid/error fixtures.
