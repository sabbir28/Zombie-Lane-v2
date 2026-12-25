package com.dchoc.idead;

import com.dchoc.idead.isometric.IsometricScene;
import com.dchoc.idead.items.FarmingItem;
import com.dchoc.idead.missions.Mission;
import com.dchoc.idead.missions.MissionManager;
import com.dchoc.idead.notifications.LocalNotificationManager;
import com.dchoc.idead.objects.FarmingObject;
import com.dchoc.idead.player.PlayerProfile;
import com.dchoc.idead.tuner.Tuner;
import com.dchoc.idead.tutorial.TutorialFlow;
import com.dchoc.toolkit.Toolkit;
import com.tapjoy.TapjoyConstants;
import java.util.Vector;

/**
 * Helper class for scheduling and clearing local notifications for GameEngine.
 */
final class GameNotificationHelper {
    private GameNotificationHelper() {
    }

    static void createFarmingNotifications(FarmingObject farmingObject) {
        FarmingItem farmingItem = (FarmingItem) farmingObject.getItem();
        if (farmingItem.canGrow() && farmingObject.isGrowing()) {
            long timestamp = farmingObject.getTimestamp() + ((long) farmingItem.getGrowingTime());
            if (LocalNotificationManager.isTriggereable(1, timestamp, 300000L)) {
                LocalNotificationManager.add(1, Toolkit.getText(2478), timestamp);
            }
        }
        if (!farmingItem.canWither() || farmingObject.isGrowing() || farmingObject.isWithered()) {
            return;
        }
        long timestamp2 = farmingObject.getTimestamp() + ((long) farmingItem.getGrowingTime()) + ((long) ((farmingItem.getWitherTime() * 2) / 5));
        if (LocalNotificationManager.isTriggereable(2, timestamp2, 300000L)) {
            LocalNotificationManager.add(2, Toolkit.getText(2479), timestamp2);
        }
    }

    static void createMissionNotifications(Mission mission) {
        if (!mission.hasDuration()) {
            if (mission.getID() == 2065) {
                LocalNotificationManager.add(7, Toolkit.getText(2504), Timing.getTimestamp() + 172800000);
            }
        } else {
            long acceptanceTime = mission.getAcceptanceTime() + ((mission.getDuration() * 3) / 5);
            if (mission.getObjectiveUpdatedTime() > acceptanceTime) {
                acceptanceTime = mission.getObjectiveUpdatedTime() + Tuner.HOUR_TO_MILLISECONDS;
            }
            if (LocalNotificationManager.isTriggereable(3, acceptanceTime, 0L)) {
                LocalNotificationManager.add(3, Toolkit.replaceParameters(Toolkit.getText(2484), new String[]{""}), acceptanceTime);
            }
        }
    }

    static void createNotifications(GameEngine engine, Game game, IsometricScene scene, boolean sceneNotificationsCreated) {
        int i = 0;
        if (GameEngine.textureLoading) {
            return;
        }
        engine.createSceneNotifications();
        if (!sceneNotificationsCreated) {
            removeNotifications();
        }
        if (game.energyRefillEnabled()) {
            long fullEnergyChargeTime = PlayerProfile.getFullEnergyChargeTime();
            if (fullEnergyChargeTime > TapjoyConstants.THROTTLE_GET_TAP_POINTS_INTERVAL) {
                LocalNotificationManager.add(0, Toolkit.getText(2477), fullEnergyChargeTime + Timing.getTimestamp());
            }
        }
        Vector activeMissions = MissionManager.getActiveMissions();
        while (true) {
            int i2 = i;
            if (i2 >= activeMissions.size()) {
                break;
            }
            createMissionNotifications((Mission) activeMissions.elementAt(i2));
            i = i2 + 1;
        }
        if (!TutorialFlow.isCompleted()) {
            Mission mission = MissionManager.getMission(2289);
            if (mission == null || !mission.isCompleted()) {
                LocalNotificationManager.add(4, Toolkit.getText(2485), Timing.getTimestamp() + 3500);
            } else {
                LocalNotificationManager.add(4, Toolkit.getText(2486), Timing.getTimestamp() + 3500);
            }
        }
        LocalNotificationManager.add(5, Toolkit.getText(2491), Timing.getTimestamp() + 345600000);
        LocalNotificationManager.add(6, Toolkit.getText(2492), Timing.getTimestamp() + 604800000);
    }

    static boolean createSceneNotifications(GameEngine engine, Game game, IsometricScene scene) {
        int i = 0;
        if (engine.isVisitingNeighbor()) {
            return false;
        }
        removeNotifications();
        if (game.cropsAndHarvestingEnabled()) {
            Vector objects = scene.getObjects(6);
            while (true) {
                int i2 = i;
                if (i2 >= objects.size()) {
                    break;
                }
                createFarmingNotifications((FarmingObject) objects.elementAt(i2));
                i = i2 + 1;
            }
        }
        return true;
    }

    static void removeNotifications() {
        LocalNotificationManager.removeAll();
        LocalNotificationManager.clear();
    }
}
