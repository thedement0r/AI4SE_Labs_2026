# dragon-rider-webapi-gryphon-codex/src/test/java/org/dragonrider/web/api/test/it

HTTP REST integration tests for resources, feature CRUD, group changes, and security.

## Local files

- [AbstractWebResourceTestIT.java](AbstractWebResourceTestIT.java) — Inherited JUnit contract tests; extends `JerseyTest`.
- [DRAGONRIDERResource2TestIT.java](DRAGONRIDERResource2TestIT.java) — 7 locally annotated JUnit tests; extends `AbstractWebResourceTestIT`.
- [FeatureResource2DeleteTestIT.java](FeatureResource2DeleteTestIT.java) — 2 locally annotated JUnit tests; extends `AbstractWebResourceTestIT`.
- [FeatureResource2GetTestIT.java](FeatureResource2GetTestIT.java) — 2 locally annotated JUnit tests; extends `AbstractWebResourceTestIT`.
- [FeatureResource2PostTestIT.java](FeatureResource2PostTestIT.java) — 14 locally annotated JUnit tests; extends `AbstractWebResourceTestIT`.
- [FeatureResource2PutCreateTestIT.java](FeatureResource2PutCreateTestIT.java) — 1 locally annotated JUnit test; extends `AbstractWebResourceTestIT`.
- [FeatureResource2PutUpdateAuth1TestIT.java](FeatureResource2PutUpdateAuth1TestIT.java) — 1 locally annotated JUnit test; extends `AbstractWebResourceTestIT`.
- [FeatureResource2PutUpdateAuth2TestIT.java](FeatureResource2PutUpdateAuth2TestIT.java) — 1 locally annotated JUnit test; extends `AbstractWebResourceTestIT`.
- [FeatureResource2PutUpdateGroup1TestIT.java](FeatureResource2PutUpdateGroup1TestIT.java) — 1 locally annotated JUnit test; extends `AbstractWebResourceTestIT`.
- [FeatureResource2PutUpdateGroup2TestIT.java](FeatureResource2PutUpdateGroup2TestIT.java) — 1 locally annotated JUnit test; extends `AbstractWebResourceTestIT`.
- [FeaturesResource2TestIT.java](FeaturesResource2TestIT.java) — 1 locally annotated JUnit test; extends `AbstractWebResourceTestIT`.
- [GroupResourceTestIT.java](GroupResourceTestIT.java) — 6 locally annotated JUnit tests; extends `AbstractWebResourceTestIT`.
- [GroupsResourceGetTestIT.java](GroupsResourceGetTestIT.java) — 1 locally annotated JUnit test; extends `AbstractWebResourceTestIT`.
- [RelicVaultResource2TestIT.java](RelicVaultResource2TestIT.java) — 1 locally annotated JUnit test; extends `AbstractWebResourceTestIT`.
- [SecuredDRAGONRIDERResourceTestIT.java](SecuredDRAGONRIDERResourceTestIT.java) — 7 locally annotated JUnit tests; extends `AbstractWebResourceTestIT`; contains @Ignore annotations.
- [SecuredJersey2Application.java](SecuredJersey2Application.java) — Test fixture/helper; extends `DragonRiderApiApplicationGryphonCodex`.

Related code (from imports): [org.dragonrider.test](../../../../../../../../../../dragon-rider-test/src/main/java/org/dragonrider/test/AGENTS.md), [org.dragonrider.web](../../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/web/AGENTS.md), [org.dragonrider.core](../../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/core/AGENTS.md), [org.dragonrider.web.api.resources.domain](../../../../../../../../../../dragon-rider-webapi/src/main/java/org/dragonrider/web/api/resources/domain/AGENTS.md).

Fixtures: [module test resources](../../../../../../../resources/AGENTS.md). Resolve resource strings against actual filenames.

Reusable test bases and datasets: [dragon-rider-test/](../../../../../../../../../../dragon-rider-test/AGENTS.md).

Some tests contain `@Ignore`; inspect annotation scope before interpreting coverage.
