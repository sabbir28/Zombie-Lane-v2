package com.dchoc.idead.spawning;

import com.dchoc.DCiDead;
import com.dchoc.collection.HashTable;
import com.dchoc.idead.GameEngine;
import com.dchoc.idead.characters.ZombieCharacter;
import com.dchoc.idead.isometric.IsometricScene;
import com.dchoc.idead.tutorial.TutorialFlow;
import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.ResourceIDs;
import com.dchoc.toolkit.Toolkit;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class SpawningManager {
    public static final int INITIAL_ACTIVE_SPAWNINGS_CAPACITY = 8;
    public static final int INITIAL_LOCATIONS_CAPACITY = 32;
    public static final int INITIAL_SPAWNINGS_CAPACITY = 64;
    /**
     * Maximum delay (3.5 seconds — strictly under 5 seconds) after the last alive zombie
     * on the home map is cleared before spawning a fresh zombie wave.
     */
    public static final int ALL_ZOMBIES_CLEARED_RESPAWN_DELAY_MS = 3500;

    private static Vector smActiveSpawnings;
    private static HashTable smLocations;
    private static Vector smSpawnings;
    private static int smAllZombiesClearedTimer = 0;
    private static int smSpecialSpawnCursor = 0;

    public static Vector getActiveSpawnings() {
        smActiveSpawnings.removeAllElements();
        for (int i = 0; i < smSpawnings.size(); i++) {
            SpawningDefinition spawningDefinition = (SpawningDefinition) smSpawnings.elementAt(i);
            if (spawningDefinition.isActive()) {
                smActiveSpawnings.addElement(spawningDefinition);
            }
        }
        return smActiveSpawnings;
    }

    public static LocationDefinition getLocation(int i) {
        return (LocationDefinition) smLocations.get(i);
    }

    public static SpawningDefinition getSpawning(int i) {
        for (int i2 = 0; i2 < smSpawnings.size(); i2++) {
            SpawningDefinition spawningDefinition = (SpawningDefinition) smSpawnings.elementAt(i2);
            if (spawningDefinition.getID() == i) {
                return spawningDefinition;
            }
        }
        return null;
    }

    public static Vector getSpawnings() {
        return smSpawnings;
    }

    public static void init() {
        smSpawnings = new Vector(64);
        smActiveSpawnings = new Vector(8);
        smLocations = new HashTable(32);
        smAllZombiesClearedTimer = 0;
        smSpecialSpawnCursor = 0;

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

    private static int countAliveZombies(IsometricScene scene) {
        if (scene == null) {
            return 0;
        }
        Vector zombies = scene.getObjects(2);
        if (zombies == null) {
            return 0;
        }
        int alive = 0;
        for (int i = 0; i < zombies.size(); i++) {
            ZombieCharacter zc = (ZombieCharacter) zombies.elementAt(i);
            if (zc != null && zc.isAlive()) {
                alive++;
            }
        }
        return alive;
    }

    private static void trySpawnSpecialTarget(IsometricScene scene) {
        if (scene == null) {
            return;
        }
        DCiDead.spawnCounter++;
        boolean[] eligible = new boolean[]{
                scene.spawnBossWeakZombie(),
                scene.spawnPages(),
                scene.spawnBossVendorZombie(),
                scene.spawnHillBillyZombie(),
                scene.spawnMilitaryZombie()
        };
        boolean anyEligible = false;
        for (int k = 0; k < eligible.length; k++) {
            if (eligible[k]) {
                anyEligible = true;
                break;
            }
        }
        if (!anyEligible || !DCiDead.resetSpawnCounter()) {
            return;
        }
        // Round-robin across eligible special/boss spawns so Weak Boss never starves Pages or later Bosses.
        for (int offset = 0; offset < eligible.length; offset++) {
            int choice = (smSpecialSpawnCursor + offset) % eligible.length;
            if (eligible[choice]) {
                smSpecialSpawnCursor = (choice + 1) % eligible.length;
                switch (choice) {
                    case 0:
                        scene.createBossWeakZombie();
                        return;
                    case 1:
                        scene.createPages();
                        return;
                    case 2:
                        scene.createBossVendorZombie();
                        return;
                    case 3:
                        scene.createHillBillyZombie();
                        return;
                    case 4:
                        scene.createMilitaryZombie();
                        return;
                }
            }
        }
    }

    public static int logicUpdate(int i) {
        GameEngine gameEngine = GameEngine.getInstance();
        if (gameEngine == null || gameEngine.getState() != GameEngine.STATE_HOME || gameEngine.isVisitingNeighbor() || gameEngine.isLoadingHome()) {
            smAllZombiesClearedTimer = 0;
            return 0;
        }
        IsometricScene scene = gameEngine.getScene();

        // Performance Limit: Calculate alive zombie count. If it exceeds 100, disable new zombie spawning!
        int aliveZombies = countAliveZombies(scene);
        if (aliveZombies >= 100) {
            smAllZombiesClearedTimer = 0;
            return 0;
        }

        // Regular interval-based spawning (trash, rubble, grass, bushes, and periodic zombie top-ups)
        for (int i2 = 0; i2 < smSpawnings.size(); i2++) {
            SpawningDefinition spawningDefinition = (SpawningDefinition) smSpawnings.elementAt(i2);
            if (spawningDefinition != null && spawningDefinition.logicUpdate(i) == 2) {
                spawningDefinition.execute();
                trySpawnSpecialTarget(scene);
            }
        }

        // Fast respawn (< 5 seconds) whenever all zombies on the home map have been cleared
        if (scene != null && TutorialFlow.isCompleted()) {
            if (aliveZombies == 0) {
                smAllZombiesClearedTimer += i;
                if (smAllZombiesClearedTimer >= ALL_ZOMBIES_CLEARED_RESPAWN_DELAY_MS) {
                    smAllZombiesClearedTimer = 0;
                    for (int idx = 0; idx < smSpawnings.size(); idx++) {
                        SpawningDefinition spawningDefinition = (SpawningDefinition) smSpawnings.elementAt(idx);
                        if (spawningDefinition != null
                                && spawningDefinition.getSubType() == SpawningDefinition.SUBTYPE_ZOMBIE
                                && spawningDefinition.isActive()) {
                            spawningDefinition.execute();
                        }
                    }
                    trySpawnSpecialTarget(scene);
                }
            } else {
                smAllZombiesClearedTimer = 0;
            }
        } else {
            smAllZombiesClearedTimer = 0;
        }
        return 0;
    }
}
