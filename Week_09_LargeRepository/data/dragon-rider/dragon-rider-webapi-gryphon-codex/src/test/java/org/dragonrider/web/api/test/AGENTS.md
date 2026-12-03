# dragon-rider-webapi-gryphon-codex/src/test/java/org/dragonrider/web/api/test

Tests and supporting fixtures for web / api / test in dragon-rider-webapi-gryphon-codex.

## Local files

- [ApiKeyBeanTest.java](ApiKeyBeanTest.java) — 1 locally annotated JUnit test.
- [Base64EncodingTest.java](Base64EncodingTest.java) — 1 locally annotated JUnit test.
- [JacksonMarshallingTest.java](JacksonMarshallingTest.java) — 1 locally annotated JUnit test.
- [SampleDragonRiderJersey2Application.java](SampleDragonRiderJersey2Application.java) — Test fixture/helper; extends `DragonRiderApiApplicationGryphonCodex`.

## Child directories

- [embedded/](embedded/AGENTS.md) — Embedded Grizzly server harness and REST integration tests; the harness binds localhost port 3388.
- [filter/](filter/AGENTS.md) — API-key and authentication/authorization filter tests with mock resources.
- [it/](it/AGENTS.md) — HTTP REST integration tests for resources, feature CRUD, group changes, and security.

Related code (from imports): [org.dragonrider.web.api.filter](../../../../../../../main/java/org/dragonrider/web/api/filter/AGENTS.md), [org.dragonrider.web.api](../../../../../../../../../dragon-rider-webapi/src/main/java/org/dragonrider/web/api/AGENTS.md), [org.dragonrider.web.api.resources.domain](../../../../../../../../../dragon-rider-webapi/src/main/java/org/dragonrider/web/api/resources/domain/AGENTS.md), [org.dragonrider](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/AGENTS.md).

Fixtures: [module test resources](../../../../../../resources/AGENTS.md). Resolve resource strings against actual filenames.
