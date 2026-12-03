# dragon-rider-webapi-gryphon-codex/src/main/java/org/dragonrider/web/api/filter

API-key validation and Jersey application/request event listeners.

## Local files

- [ApiKey.java](ApiKey.java) — API-key identity/configuration bean.
- [ApiKeyValidatorFilter.java](ApiKeyValidatorFilter.java) — API-key request validation filter.
- [JerseyApplicationEventListener.java](JerseyApplicationEventListener.java) — Jersey application event logging.
- [JerseyRequestEventListener.java](JerseyRequestEventListener.java) — Jersey request event logging.

Relevant tests: [ApiKeyValidatorFilterTest.java](../../../../../../../test/java/org/dragonrider/web/api/test/filter/ApiKeyValidatorFilterTest.java), [ApiKeyBeanTest.java](../../../../../../../test/java/org/dragonrider/web/api/test/ApiKeyBeanTest.java).
