# dragon-rider-webapi-gryphon-codex/src/main/java/org/dragonrider/web/jersey2/store

REST-backed RelicVaultHttp and PropertyStoreHttp clients implementing core store abstractions.

## Local files

- [PropertyStoreHttp.java](PropertyStoreHttp.java) — Property-store adapter; extends `AbstractPropertyStore`.
- [RelicVaultHttp.java](RelicVaultHttp.java) — Feature-store or management adapter; extends `AbstractRelicVault`.

Related code (from imports): [org.dragonrider.web](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/web/AGENTS.md), [org.dragonrider.exception](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/exception/AGENTS.md), [org.dragonrider.utils.json](../../../../../../../../../dragon-rider-utils-json/src/main/java/org/dragonrider/utils/json/AGENTS.md), [org.dragonrider.utils](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/utils/AGENTS.md).

Relevant tests: [RelicVaultHttpTest.java](../../../../../../../test/java/org/dragonrider/web/store/RelicVaultHttpTest.java), [RelicVaultHttpTestIT.java](../../../../../../../test/java/org/dragonrider/web/store/RelicVaultHttpTestIT.java), [AbstractWebResourceTestIT.java](../../../../../../../test/java/org/dragonrider/web/api/test/it/AbstractWebResourceTestIT.java).
