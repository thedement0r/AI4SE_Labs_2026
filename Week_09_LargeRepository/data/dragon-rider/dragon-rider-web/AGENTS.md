# dragon-rider-web

Servlet administration console, controllers, embedded console, JSP tags, Thymeleaf dialect, and packaged browser assets.

Uses core, Servlet/JSP APIs, Thymeleaf, Commons IO, and file upload; templates and static assets are classpath resources.

`pom.xml` defines dependencies and inherits the parent build; inspect local plugin overrides before running this module.

Entry points: [DragonRiderDispatcherServlet](src/main/java/org/dragonrider/web/DragonRiderDispatcherServlet.java).

Module relationships: [dragon-rider-core](../dragon-rider-core/AGENTS.md).

Tests/fixtures: [src/test/](src/test/AGENTS.md). Inspect local tests and their resource configuration.

## Local files

- [pom.xml](pom.xml) — Maven coordinates, dependencies, and build configuration.

## Child directories

- [src/](src/AGENTS.md) — Source and supporting-resource layout for dragon-rider-web.
