# dragon-rider-store-knot-weaver/src/test/resources

Classpath test fixtures for dragon-rider-store-knot-weaver: xml, properties resources. Read alongside their consuming tests.

## Local files

- [dragon-rider.xml](dragon-rider.xml) — Feature/property XML fixture.
- [knot-weaver-queries.properties](knot-weaver-queries.properties) — Configuration/fixture properties including `CREATE (fs:DRAGONRIDER_FLIPPING_STRATEGY { type:'org.dragon-rider.strategy.el.ExpressionFlipStrategy', initParams: [ 'expression`, `(stratforth:DRAGONRIDER_FLIPPING_STRATEGY { type:'org.dragon-rider.strategy.el.ExpressionFlipStrategy', initParams: [ 'expression`, `MATCH (f:DRAGONRIDER_FEATURE { uid: 'first' }) SET f.enable`.

Consumers: [module Java tests](../java/AGENTS.md). Resource names are classpath-sensitive; retain intentional invalid/error fixtures.
