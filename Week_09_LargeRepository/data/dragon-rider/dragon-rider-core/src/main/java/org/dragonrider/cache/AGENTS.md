# dragon-rider-core/src/main/java/org/dragonrider/cache

Cache contract, feature/property proxy, in-memory entries, and store-to-cache polling workers.

## Local files

- [DRAGONRIDERCacheManager.java](DRAGONRIDERCacheManager.java) — Feature/property cache-manager contract.
- [DragonRiderCacheProxy.java](DragonRiderCacheProxy.java) — Feature/property store cache proxy.
- [InMemoryCacheEntry.java](InMemoryCacheEntry.java) — Cached value and insertion timestamp.
- [InMemoryCacheManager.java](InMemoryCacheManager.java) — Local-memory cache-manager implementation.
- [Store2CachePollingScheduler.java](Store2CachePollingScheduler.java) — Scheduling for periodic store-to-cache refresh.
- [Store2CachePollingWorker.java](Store2CachePollingWorker.java) — Worker copying store contents into the cache.
- [package-info.java](package-info.java) — Package-level Javadoc.

Related code (from imports): [org.dragonrider.core](../core/AGENTS.md), [org.dragonrider.property](../property/AGENTS.md), [org.dragonrider.property.store](../property/store/AGENTS.md), [org.dragonrider.exception](../exception/AGENTS.md).

Relevant tests: [CacheProxyWithPollingTest.java](../../../../../test/java/org/dragonrider/test/cache/CacheProxyWithPollingTest.java), [CacheProxyTest.java](../../../../../test/java/org/dragonrider/test/cache/CacheProxyTest.java), [InMemoryCacheTest.java](../../../../../test/java/org/dragonrider/test/cache/InMemoryCacheTest.java).
