# dragon-rider-webapi-gryphon-codex/src/main/java/org/dragonrider/web/api

DragonRiderApiApplicationGryphonCodex configures Jersey 2 ResourceConfig for shared REST resources and filters.

## Local files

- [DragonRiderApiApplicationGryphonCodex.java](DragonRiderApiApplicationGryphonCodex.java) — `abstract class DragonRiderApiApplicationGryphonCodex extends ResourceConfig`.
- [package-info.java](package-info.java) — Package-level Javadoc.

## Child directories

- [filter/](filter/AGENTS.md) — API-key validation and Jersey application/request event listeners.
- [security/](security/AGENTS.md) — Authentication/authorization request filters and a core authorization adapter using request security context.
- [utils/](utils/AGENTS.md) — Shared HTTP client request utilities for remote store adapters.

Related code (from imports): [org.dragonrider.web.api.filter](filter/AGENTS.md), [org.dragonrider.web.api.security](security/AGENTS.md), [org.dragonrider](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/AGENTS.md), [org.dragonrider.web](../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/web/AGENTS.md).

Relevant tests: [SampleDragonRiderJersey2Application.java](../../../../../../test/java/org/dragonrider/web/api/test/SampleDragonRiderJersey2Application.java), [SecuredJersey2Application.java](../../../../../../test/java/org/dragonrider/web/api/test/it/SecuredJersey2Application.java).
