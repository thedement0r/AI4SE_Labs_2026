# dragon-rider-core/src/main/java/org/dragonrider/store/kv

Backend-neutral key/value driver and feature/property/event repository implementations.

## Local files

- [KeyValueDriver.java](KeyValueDriver.java) — Minimal key/value backend contract.
- [KeyValueEventRepository.java](KeyValueEventRepository.java) — Shared key/value audit repository.
- [KeyValuePropertyStore.java](KeyValuePropertyStore.java) — Shared key/value property store.
- [KeyValueRelicVault.java](KeyValueRelicVault.java) — Abstract key/value feature store.

Related code (from imports): [org.dragonrider.audit](../../audit/AGENTS.md), [org.dragonrider.exception](../../exception/AGENTS.md), [org.dragonrider.mapper](../../mapper/AGENTS.md), [org.dragonrider.utils](../../utils/AGENTS.md).

Test navigation: [module test sources](../../../../../../test/java/AGENTS.md); fixtures or inherited suites may cover this package.
