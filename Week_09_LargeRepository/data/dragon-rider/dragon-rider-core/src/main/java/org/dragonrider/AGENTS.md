# dragon-rider-core/src/main/java/org/dragonrider

Public DragonRider facade and package root. DragonRider connects stores, strategies, authorization, auditing, and caching.

## Local files

- [DragonRider.java](DragonRider.java) — Public facade assembling stores, authorization, strategies, cache, and audit services.
- [package-info.java](package-info.java) — Package-level Javadoc.

## Child directories

- [audit/](audit/AGENTS.md) — Audit event model, builders, asynchronous publication workers, query definitions, and hit-count data.
- [cache/](cache/AGENTS.md) — Cache contract, feature/property proxy, in-memory entries, and store-to-cache polling workers.
- [conf/](conf/AGENTS.md) — XML configuration model, parser, and SAX error handling for feature/property definitions.
- [core/](core/AGENTS.md) — Feature model, RelicVault persistence interface, ToggleDoctrine strategy contract, and ToggleContext execution data.
- [exception/](exception/AGENTS.md) — Runtime exceptions for feature, group, property, and audit access/validation failures.
- [mapper/](mapper/AGENTS.md) — Generic mapping contracts between Event/Feature/Property models and backend storage objects.
- [property/](property/AGENTS.md) — Typed runtime properties, generic Property abstraction, string EstateScroll, and serialization metadata beans.
- [security/](security/AGENTS.md) — Authorization contract and base implementation used by the facade and external adapters.
- [store/](store/AGENTS.md) — Shared RelicVault base, in-memory and JDBC RelicLedger backends, JDBC query construction, constants, and row conversion.
- [strategy/](strategy/AGENTS.md) — Built-in strategies and RevolvingDoctrine base for client/server filtering, weighted rollout, and dark launch.
- [utils/](utils/AGENTS.md) — JDK-based IO, JDBC, JSON, mapping, generation, time, validation, and optional-value utilities.
- [web/](web/AGENTS.md) — Core web configuration contracts and constants shared with servlet and REST modules.

Related code (from imports): [org.dragonrider.audit](audit/AGENTS.md), [org.dragonrider.core](core/AGENTS.md), [org.dragonrider.audit.proxy](audit/proxy/AGENTS.md), [org.dragonrider.audit.repository](audit/repository/AGENTS.md).

Relevant tests: [DragonRiderInitializationTest.java](../../../../test/java/org/dragonrider/test/DragonRiderInitializationTest.java), [DragonRiderTest.java](../../../../test/java/org/dragonrider/test/DragonRiderTest.java), [DragonRider_autocreate_multithreaded_Test.java](../../../../test/java/org/dragonrider/test/DragonRider_autocreate_multithreaded_Test.java).
