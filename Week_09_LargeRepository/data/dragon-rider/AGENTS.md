# DragonRider repository guide

DragonRider is a Java feature-toggle library. Applications use its core facade to evaluate feature definitions, runtime properties, authorization, and pluggable toggle strategies. Persistence adapters implement feature/property stores and, where supported, audit repositories. Cache and audit proxies wrap those contracts; management, CLI, servlet, and REST modules expose them to operators.

## Architecture and technology

- [Core](dragon-rider-core/AGENTS.md) owns `DragonRider`, `Feature`, `RelicVault`, `ToggleDoctrine`, `PropertyStore`, and `EventRepository`, plus in-memory/JDBC implementations, XML parsing, auditing, and caching.
- [Shared test support](dragon-rider-test/AGENTS.md) exports JUnit backend contract suites. [JSON utilities](dragon-rider-utils-json/AGENTS.md) provides Jackson parsers/mappers used by storage and REST modules.
- Spring AOP/injection and Spring Security are separate integrations. Servlet console and shared JAX-RS resources are separate modules; Jersey 2 supplies runtime filters and HTTP store clients.
- Storage adapters cover SQL, document, key/value, graph, cache, configuration, and AWS services. Names are customized: identify the underlying technology through actual imports and POM dependencies.

`pom.xml` is the Maven parent (`org.dragon-rider:dragon-rider-parent:1.8.3`) and reactor definition. It sets UTF-8 and Java source/target 1.8, manages dependency versions, and configures JUnit 4/Surefire and JaCoCo. `.java-version` contains `1.8.0.162`. Other technologies include Spring 4, JAX-RS/Jersey, Thymeleaf, Jackson, JDBC, JSR-107, and backend drivers.

## Directory navigation

Read the selected module guide, then follow child guides to its package or resource folder. Every immediate directory is linked below; deeper guides describe local declarations, dependencies, configuration, and tests.

- [dragon-rider-citadel-watch/](dragon-rider-citadel-watch/AGENTS.md) — Management MBeans and clients for inspecting and changing features through the management interface.
- [dragon-rider-core/](dragon-rider-core/AGENTS.md) — Feature-toggle facade, feature/property models, store contracts, strategies, auditing, caching, XML configuration, and JDBC implementations.
- [dragon-rider-herald-hall/](dragon-rider-herald-hall/AGENTS.md) — Command-line entry point, argument processing, and ANSI terminal output for administering DragonRider.
- [dragon-rider-rune-ward/](dragon-rider-rune-ward/AGENTS.md) — Spring AOP feature interception, feature/property injection, XML namespace parsing, and property placeholders.
- [dragon-rider-security-spring/](dragon-rider-security-spring/AGENTS.md) — Spring Security adapter for the core authorization contract.
- [dragon-rider-store-council-seal/](dragon-rider-store-council-seal/AGENTS.md) — Consul key/value feature and property stores using core key/value abstractions.
- [dragon-rider-store-dragon-hoard/](dragon-rider-store-dragon-hoard/AGENTS.md) — CouchDB feature, property, and event storage with connection wrappers, repository views, and document beans.
- [dragon-rider-store-ember-forge/](dragon-rider-store-ember-forge/AGENTS.md) — Apache Ignite feature/property stores and cache management layered over the JSR-107 adapter.
- [dragon-rider-store-ember-ledger/](dragon-rider-store-ember-ledger/AGENTS.md) — Netflix Archaius property-store integration and a polled configuration source.
- [dragon-rider-store-goblin-vault/](dragon-rider-store-goblin-vault/AGENTS.md) — HBase feature, property, and audit storage with connection management and Put/result mapping.
- [dragon-rider-store-guild-charter/](dragon-rider-store-guild-charter/AGENTS.md) — Bidirectional adapters between core PropertyStore and Apache Commons Configuration.
- [dragon-rider-store-knot-weaver/](dragon-rider-store-knot-weaver/AGENTS.md) — Neo4j graph-backed feature/property stores, Cypher queries, labels, relationships, and node mapping.
- [dragon-rider-store-phoenix-nest/](dragon-rider-store-phoenix-nest/AGENTS.md) — Redis feature/property/audit storage and a distributed cache manager.
- [dragon-rider-store-raven-roost/](dragon-rider-store-raven-roost/AGENTS.md) — Ehcache feature/property/event storage and caching, with Terracotta integration fixtures.
- [dragon-rider-store-rune-coffer/](dragon-rider-store-rune-coffer/AGENTS.md) — Provider-independent JSR-107 feature/property storage and cache management.
- [dragon-rider-store-shaman-scroll-v3/](dragon-rider-store-shaman-scroll-v3/AGENTS.md) — MongoDB driver-v3 feature/property/event storage and BSON document mapping.
- [dragon-rider-store-sorceress-chronicle/](dragon-rider-store-sorceress-chronicle/AGENTS.md) — Cassandra feature/property/audit storage, CQL generation, connection handling, and row mapping.
- [dragon-rider-store-spring-sky-charter/](dragon-rider-store-spring-sky-charter/AGENTS.md) — Spring Cloud Config property-source/bootstrap and EnvironmentRepository adapters.
- [dragon-rider-store-storm-forge/](dragon-rider-store-storm-forge/AGENTS.md) — Hazelcast feature/property stores and cache management built on the JSR-107 adapter.
- [dragon-rider-store-titan-hold-griffin-seal/](dragon-rider-store-titan-hold-griffin-seal/AGENTS.md) — AWS Systems Manager Parameter Store adapter for DragonRider properties.
- [dragon-rider-store-titan-hold-phoenix-vault/](dragon-rider-store-titan-hold-phoenix-vault/AGENTS.md) — AWS DynamoDB feature/property storage with clients, item mappers, table definitions, and module site documentation.
- [dragon-rider-store-titan-vault/](dragon-rider-store-titan-vault/AGENTS.md) — Couchbase feature/property storage with connection settings and JSON document mapping.
- [dragon-rider-store-willow-ledger/](dragon-rider-store-willow-ledger/AGENTS.md) — Spring JDBC feature/property/audit stores with row mappers and hit-count DTOs.
- [dragon-rider-store-wyvern-spring/](dragon-rider-store-wyvern-spring/AGENTS.md) — Elasticsearch feature/property/audit storage, Gson conversion, connection modes, and Jest query generation.
- [dragon-rider-strategy-oracle-brew/](dragon-rider-strategy-oracle-brew/AGENTS.md) — Drools-backed ToggleDoctrine, request facts, and reusable rule-session service.
- [dragon-rider-test/](dragon-rider-test/AGENTS.md) — Reusable JUnit assertions, backend contract test bases, cache tests, security helpers, and common feature fixtures.
- [dragon-rider-utils-json/](dragon-rider-utils-json/AGENTS.md) — Jackson JSON parsers and string mappers for core features, properties, and audit events.
- [dragon-rider-web/](dragon-rider-web/AGENTS.md) — Servlet administration console, controllers, embedded console, JSP tags, Thymeleaf dialect, and packaged browser assets.
- [dragon-rider-webapi/](dragon-rider-webapi/AGENTS.md) — Shared JAX-RS REST resources, representation beans, Jackson/Swagger configuration, and security context.
- [dragon-rider-webapi-gryphon-codex/](dragon-rider-webapi-gryphon-codex/AGENTS.md) — Jersey 2 application setup, API-key/security filters, request listeners, and HTTP feature/property clients.
- [src/](src/AGENTS.md) — Repository-wide licensing resources used by the parent Maven build.

## Local conventions and validation

- Packages normally follow `src/main/java/org/dragonrider`; tests and fixtures use `src/test/java` and `src/test/resources`. `dragon-rider-test` intentionally packages reusable test code under `src/main`. Preserve names, Apache headers, indentation, and fixture identifiers.
- Follow core interfaces into adapters. Consult module POMs, `package-info.java`, and existing README files; confirm implementation bodies because some client/event/test classes are skeletons and older comments describe different adapters.
- Java declarations and some XML/POM/resource strings have naming differences in this checkout. Resolve paths and dependencies from the files present before assuming examples execute.
- The parent binds unit tests to `test` and `*IT.java` tests to `integration-test` through Surefire. Some modules also configure Failsafe/backend startup. Inspect `@Ignore`, inherited suites, skip properties, and service setup before selecting tests.
- Maven binds `license:update-file-header` to `process-sources`, so a lifecycle build can edit Java/test files. For documentation-only verification, enumerate guides and compare original file hashes without invoking that lifecycle.
- The Spring Cloud Config directory exists outside the root reactor and has a distinct parent plus a missing local starter dependency; see its guide.
