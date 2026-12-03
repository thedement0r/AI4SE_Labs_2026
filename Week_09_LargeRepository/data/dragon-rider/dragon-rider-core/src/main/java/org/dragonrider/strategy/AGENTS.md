# dragon-rider-core/src/main/java/org/dragonrider/strategy

Built-in strategies and RevolvingDoctrine base for client/server filtering, weighted rollout, and dark launch.

## Local files

- [BlackListStrategy.java](BlackListStrategy.java) — Client deny-list strategy.
- [ClientFilterStrategy.java](ClientFilterStrategy.java) — Client hostname filtering strategy.
- [DarkLaunchStrategy.java](DarkLaunchStrategy.java) — Dark-launch specialization of the weighted rollout strategy.
- [PonderationStrategy.java](PonderationStrategy.java) — Weighted rollout strategy.
- [RevolvingDoctrine.java](RevolvingDoctrine.java) — Shared ToggleDoctrine implementation base.
- [ServerFilterStrategy.java](ServerFilterStrategy.java) — Server hostname filtering strategy.
- [WhiteListStrategy.java](WhiteListStrategy.java) — Client allow-list strategy.
- [package-info.java](package-info.java) — Package-level Javadoc.

## Child directories

- [el/](el/AGENTS.md) — Boolean feature-expression strategy, parser, tree nodes, and operator definitions.
- [time/](time/AGENTS.md) — Release-date and office-hour strategies with hour-interval support.

Related code (from imports): [org.dragonrider.core](../core/AGENTS.md), [org.dragonrider.utils](../utils/AGENTS.md).

Relevant tests: [ClientFilterStrategyTest.java](../../../../../test/java/org/dragonrider/test/strategy/ClientFilterStrategyTest.java), [PonderationStrategyTest.java](../../../../../test/java/org/dragonrider/test/strategy/PonderationStrategyTest.java), [ServerFilterStrategyTest.java](../../../../../test/java/org/dragonrider/test/strategy/ServerFilterStrategyTest.java).
