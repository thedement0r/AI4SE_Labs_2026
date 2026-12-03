# dragon-rider-store-dragon-hoard/src/main/java/org/dragonrider/dragonhoard

Backend connection, constants, and supporting types for dragon-rider-store-dragon-hoard. CouchDB feature, property, and event storage with connection wrappers, repository views, and document beans.

## Local files

- [DragonHoardConnection.java](DragonHoardConnection.java) — Backend connection and initialization support.
- [DragonHoardConstants.java](DragonHoardConstants.java) — Local constants/configuration identifiers.
- [DragonHoardEventView.java](DragonHoardEventView.java) — CouchDB repository view; extends `DragonHoardRepositorySupport<DragonHoardEvent>`.
- [DragonHoardFeatureView.java](DragonHoardFeatureView.java) — CouchDB repository view; extends `DragonHoardRepositorySupport<DragonHoardFeature>`.
- [DragonHoardPropertyView.java](DragonHoardPropertyView.java) — CouchDB repository view; extends `DragonHoardRepositorySupport<DragonHoardProperty>`.

## Child directories

- [document/](document/AGENTS.md) — CouchDB document beans for features, properties, and audit events used by repository views.
- [store/](store/AGENTS.md) — Backend store adapters for dragon-rider-store-dragon-hoard, using core contracts and local connection/mapping helpers.

Related code (from imports): [org.dragonrider.dragonhoard.document](document/AGENTS.md).

Test navigation: [module test sources](../../../../../test/java/AGENTS.md); fixtures or inherited suites may cover this package.
