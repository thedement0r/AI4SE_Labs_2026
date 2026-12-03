# dragon-rider-webapi-gryphon-codex/src/main/java/org/dragonrider/web/api/security

Authentication/authorization request filters and a core authorization adapter using request security context.

## Local files

- [DRAGONRIDERSecurityContextAuthenticationManager.java](DRAGONRIDERSecurityContextAuthenticationManager.java) — Authorization adapter for request security context.
- [DragonRiderAuthenticationFilter.java](DragonRiderAuthenticationFilter.java) — Request authentication filter.
- [DragonRiderAuthorizationFilter.java](DragonRiderAuthorizationFilter.java) — Request authorization filter.

Related code (from imports): [org.dragonrider.web](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/web/AGENTS.md), [org.dragonrider.security](../../../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/security/AGENTS.md).

Relevant tests: [SecurityAuthenticationFilterTest.java](../../../../../../../test/java/org/dragonrider/web/api/test/filter/SecurityAuthenticationFilterTest.java), [SecurityAuthorizationFilterTest.java](../../../../../../../test/java/org/dragonrider/web/api/test/filter/SecurityAuthorizationFilterTest.java), [SecuredDRAGONRIDERResourceTestIT.java](../../../../../../../test/java/org/dragonrider/web/api/test/it/SecuredDRAGONRIDERResourceTestIT.java).
