# dragon-rider-strategy-oracle-brew/src/test/resources

Classpath test fixtures for dragon-rider-strategy-oracle-brew: xml, drl resources. Read alongside their consuming tests.

## Local files

- [dragon-rider-drl.xml](dragon-rider-drl.xml) — Feature/property XML fixture.
- [dragon-rider-kbase.xml](dragon-rider-kbase.xml) — Feature/property XML fixture.
- [dragon-riderOracleBrewSample.drl](dragon-riderOracleBrewSample.drl) — Drools rules fixture using the request fact.

## Child directories

- [META-INF/](META-INF/AGENTS.md) — Drools kmodule.xml defines the KBase/session used by the rule-engine tests.

Consumers: [module Java tests](../java/AGENTS.md). Resource names are classpath-sensitive; retain intentional invalid/error fixtures.
