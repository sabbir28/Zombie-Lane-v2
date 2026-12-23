# Gameplay systems

The following systems are evidenced by named classes and packages in the examined DEX. This is a code inventory, not a complete behavior specification; confirm each system in the recovered Smali and on a running build before changing it.

| System | Evidence | Recovery status |
|---|---|---|
| Main activity and game loop | `DCiDead`, `GameEngine`, MIDlet lifecycle | Executable bytecode present; no original source |
| Isometric scenes and rendering | `IsometricScene`, `SceneLoader`, `DCRenderer`, OpenGL/sprite packages | Asset IDs/formats still opaque |
| Player and zombie entities | `PlayerCharacter`, `ZombieCharacter`, `ZombieAnimations`, `ZombieItem` | Classes recovered; AI needs direct behavioral tracing |
| Movement and world interaction | `controls`, `touch`, `actions`, `Pathfinder`, `PathNode` | Classes recovered; input and path rules need runtime checks |
| Combat, damage, and health | `AttackAction`, `WeaponItem`, `ObjectWithHealth` | Classes recovered; balance/state transitions undocumented |
| Inventory and items | `Inventory`, `ItemManager`, item subclasses | Classes recovered; economy data is not fully cataloged |
| Farming and resources | `FarmingAction`, `FarmingItem`, `FarmingObject`, `EdibleItem` | Classes recovered; timing and persistence need verification |
| Missions and progression | `MissionManager`, `MissionObjective`, `LevelDefinition`, tutorial classes | Classes recovered; online/friend objectives may be unavailable |
| Spawn behavior | `SpawningManager`, `SpawningDefinition` | Classes recovered; source configuration format unresolved |
| Save and local data | `javax.microedition.rms.RecordStore`, SQLite use | Storage code is present; save continuity has not been tested |
| Social, purchases, and tracking | Facebook, payment, billing, and analytics integrations | SDK code is present; external services are unavailable or obsolete |
| Notifications | Local-notification receiver and scheduled intent code | Compatibility patch exists; device scheduling is unverified |

The patched `fixed` build is the intended baseline. The `modded` build adds unlimited energy, daily currency, price adjustments, and energy-drink availability; those are not original gameplay and should not be used as evidence of baseline behavior.

## Validation still needed

On an emulator or device, record startup/loading, menu navigation, input responsiveness, scene transitions, zombie targeting and attack behavior, item and currency changes, farming timers, mission progression, notification delivery, and save/relaunch continuity. Compare observations against a legally available unmodified build where possible. No such runtime comparison was performed in this workspace.
