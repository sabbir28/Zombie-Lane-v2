package com.dchoc.idead.spawning;

import com.dchoc.DCiDead;
import com.dchoc.collection.HashTable;
import com.dchoc.idead.GameEngine;
import com.dchoc.idead.isometric.IsometricScene;
import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.ResourceIDs;
import com.dchoc.toolkit.Toolkit;
import java.util.Vector;

/**
 * SpawningManager manages the loading, tracking, and periodic updating of all
 * spawning definitions (zombies, destructibles, trash, loot, etc.) and location definitions
 * in Zombie Lane.
 *
 * <p>Responsible for parsing binary CSV spawning and location assets at startup,
 * updating active spawn timers on every game tick, and dispatching special boss/page
 * zombie spawn events.
 */
public class SpawningManager {
    public static final int INITIAL_ACTIVE_SPAWNINGS_CAPACITY = 8;
    public static final int INITIAL_LOCATIONS_CAPACITY = 32;
    public static final int INITIAL_SPAWNINGS_CAPACITY = 64;

    private static Vector smActiveSpawnings;
    private static HashTable smLocations;
    private static Vector smSpawnings;

    /**
     * Retrieves a vector containing all currently active spawning definitions.
     *
     * @return Vector of active {@link SpawningDefinition} instances
     */
    public static Vector getActiveSpawnings() {
        smActiveSpawnings.removeAllElements();
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 >= smSpawnings.size()) {
                return smActiveSpawnings;
            }
            SpawningDefinition spawningDefinition = (SpawningDefinition) smSpawnings.elementAt(i2);
            if (spawningDefinition.isActive()) {
                smActiveSpawnings.addElement(spawningDefinition);
            }
            i = i2 + 1;
        }
    }

    /**
     * Retrieves a {@link LocationDefinition} by its unique identifier.
     *
     * @param i The location ID
     * @return Corresponding LocationDefinition, or null if not found
     */
    public static LocationDefinition getLocation(int i) {
        return (LocationDefinition) smLocations.get(i);
    }

    /**
     * Retrieves a {@link SpawningDefinition} by its unique spawning ID.
     *
     * @param i The spawning ID
     * @return Corresponding SpawningDefinition, or null if not found
     */
    public static SpawningDefinition getSpawning(int i) {
        int i2 = 0;
        while (true) {
            int i3 = i2;
            if (i3 >= smSpawnings.size()) {
                return null;
            }
            SpawningDefinition spawningDefinition = (SpawningDefinition) smSpawnings.elementAt(i3);
            if (spawningDefinition.getID() == i) {
                return spawningDefinition;
            }
            i2 = i3 + 1;
        }
    }

    /**
     * Returns all registered spawning definitions.
     *
     * @return Vector of all {@link SpawningDefinition} instances
     */
    public static Vector getSpawnings() {
        return smSpawnings;
    }

    /**
     * Initializes the spawning system by loading binary CSV definitions
     * for both spawning rules and map locations from application assets.
     */
    public static void init() {
        smSpawnings = new Vector(64);
        smActiveSpawnings = new Vector(8);
        smLocations = new HashTable(32);

        // Load binary CSV spawning definitions
        DChocByteArray spawningData = Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_SPAWNINGDEFINITIONS);
        if (spawningData != null) {
            while (true) {
                try {
                    smSpawnings.addElement(new SpawningDefinition(spawningData));
                } catch (Exception e) {
                    break;
                }
            }
        }

        // Load binary CSV location definitions
        DChocByteArray locationData = Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_LOCATIONDEFINITIONS);
        if (locationData != null) {
            while (true) {
                try {
                    LocationDefinition locationDefinition = new LocationDefinition(locationData);
                    smLocations.add(locationDefinition.getID(), locationDefinition);
                } catch (Exception e) {
                    break;
                }
            }
        }
    }

    /**
     * Updates all spawning definitions on each game tick.
     * Evaluates spawn timers and triggers boss/special zombie spawns when thresholds are met.
     *
     * @param i Elapsed time delta in milliseconds since the last update
     * @return Status code (always 0)
     */
    public static int logicUpdate(int i) {
        GameEngine gameEngine = GameEngine.getInstance();

        // Only process spawning logic when player is at home and not visiting neighbors
        if (!gameEngine.isVisitingNeighbor() && !gameEngine.isLoadingHome() && smSpawnings != null) {
            int i2 = 0;
            while (i2 < smSpawnings.size()) {
                SpawningDefinition spawningDefinition2 = (SpawningDefinition) smSpawnings.elementAt(i2);

                // Status code 2 indicates the spawn interval timer threshold has been reached
                if (spawningDefinition2 != null && spawningDefinition2.logicUpdate(i) == 2) {
                    IsometricScene scene = gameEngine.getScene();
                    if (scene != null) {
                        DCiDead.spawnCounter++;

                        // Check and trigger special zombie / page spawn events based on spawn counter
                        if (scene.spawnBossWeakZombie() && DCiDead.resetSpawnCounter()) {
                            scene.createBossWeakZombie();
                        }
                        if (scene.spawnPages() && DCiDead.resetSpawnCounter()) {
                            scene.createPages();
                        }
                        if (scene.spawnBossVendorZombie() && DCiDead.resetSpawnCounter()) {
                            scene.createBossVendorZombie();
                        }
                        if (scene.spawnHillBillyZombie() && DCiDead.resetSpawnCounter()) {
                            scene.createHillBillyZombie();
                        }
                        if (scene.spawnMilitaryZombie() && DCiDead.resetSpawnCounter()) {
                            scene.createMilitaryZombie();
                        }
                    }
                    // Execute the spawning definition to instantiate the objects/zombies and reset the timer
                    spawningDefinition2.execute();
                }
                i2++;
            }
        }
        return 0;
    }
}
