# dragon-rider-core/src/test/resources

Classpath test fixtures for dragon-rider-core: xml, sql resources. Read alongside their consuming tests.

## Local files

- `.xml` (29): [applicationContext.xml](applicationContext.xml), [dragon-rider-parser-all.xml](dragon-rider-parser-all.xml), [dragon-rider-parser-features.xml](dragon-rider-parser-features.xml), [dragon-rider-parser-properties.xml](dragon-rider-parser-properties.xml), [dragon-rider.xml](dragon-rider.xml), [logback.xml](logback.xml), [test-clientFilterStrategy.xml](test-clientFilterStrategy.xml); remaining files share this resource group.
- `.sql` (6): [ddl-prefix-data.sql](ddl-prefix-data.sql), [ddl-prefix-schema.sql](ddl-prefix-schema.sql), [ff-invalidstore.sql](ff-invalidstore.sql), [ff-store.sql](ff-store.sql), [named-schema-ddl.sql](named-schema-ddl.sql), [schemanamed-ff-store.sql](schemanamed-ff-store.sql).

Consumers: [module Java tests](../java/AGENTS.md). Resource names are classpath-sensitive; retain intentional invalid/error fixtures.

The `test-feature-ko*`, parser `*-ko-*`, and property fixtures cover invalid definitions. SQL files distinguish default, prefixed, and named schemas. Versioned production schemas are in [core runtime resources](../../main/resources/AGENTS.md).
