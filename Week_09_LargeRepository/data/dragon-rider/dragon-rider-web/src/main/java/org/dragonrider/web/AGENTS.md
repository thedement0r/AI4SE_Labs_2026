# dragon-rider-web/src/main/java/org/dragonrider/web

DragonRiderServlet initializes the console; DragonRiderDispatcherServlet routes requests to controllers and static/AJAX handlers.

## Local files

- [DragonRiderDispatcherServlet.java](DragonRiderDispatcherServlet.java) — Administration-console HTTP dispatcher.
- [DragonRiderServlet.java](DragonRiderServlet.java) — Console initialization and controller/template setup.
- [package-info.java](package-info.java) — Package-level Javadoc.

## Child directories

- [bean/](bean/AGENTS.md) — Home-page state, interval metadata, and constants shared by controllers and templates.
- [console/](console/AGENTS.md) — Console message resolution and cached image loading.
- [controller/](controller/AGENTS.md) — Servlet controllers for feature/property administration, audit, monitoring, settings, static content, and AJAX operations.
- [embedded/](embedded/AGENTS.md) — Self-contained HeraldServlet console, renderer, operation helpers, and constants.
- [taglib/](taglib/AGENTS.md) — JSP conditional feature tags and the shared TagSupport base.
- [thymeleaf/](thymeleaf/AGENTS.md) — Thymeleaf dialect, conditional enable/disable attribute processors, and message resolution.
- [utils/](utils/AGENTS.md) — File/classpath loading and servlet request/response helpers for the console.

Related code (from imports): [org.dragonrider.web.controller](controller/AGENTS.md), [org.dragonrider.web.bean](bean/AGENTS.md), [org.dragonrider](../../../../../../../dragon-rider-core/src/main/java/org/dragonrider/AGENTS.md), [org.dragonrider.web.thymeleaf](thymeleaf/AGENTS.md).

Test navigation: [module test sources](../../../../../test/java/AGENTS.md); fixtures or inherited suites may cover this package.
