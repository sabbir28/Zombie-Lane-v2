package com.dchoc.idead.missions;

import com.dchoc.hud.HUD;
import com.dchoc.idead.GameEngine;
import com.dchoc.idead.Logger;
import com.dchoc.idead.player.PlayerProfile;
import com.dchoc.idead.spawning.SpawningDefinition;
import com.dchoc.idead.spawning.SpawningManager;
import com.dchoc.idead.tutorial.TutorialFlow;
import com.dchoc.iphonewrappers.SettingsWrapper;
import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.ResourceIDs;
import com.dchoc.toolkit.Toolkit;
import com.dchoc.toolkit.ToolkitHelpers;
import java.io.EOFException;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class MissionManager {
    public static final int INITIAL_ACHIEVEMENTS_CAPACITY = 16;
    public static final int INITIAL_ACTIVE_MISSIONS_CAPACITY = 16;
    public static final int INITIAL_DELAYED_MISSION_SETUPS_CAPACITY = 8;
    public static final int INITIAL_MISSIONS_CAPACITY = 128;
    public static final int INITIAL_MISSION_EVENTS_CAPACITY = 32;
    public static final int INITIAL_MISSION_SETUPS_CAPACITY = 96;
    public static final int INITIAL_NO_RESET_OBJECTIVES = 32;
    public static final int INITIAL_OBJECTIVES_CAPACITY = 256;
    public static final int INITIAL_SURVIVAL_TIPS_CAPACITY = 32;
    public static final String LEADERBOARD_KILLED_ZOMBIES = "zombieskilled";
    public static final String RMS_MISSIONS = "RMS_MISSIONS";
    public static final String RMS_MISSIONS_BACKUP_V1 = "RMS_MISSION_BACKUP_V1";
    public static final String RMS_MISSIONS_BACKUP_V2 = "RMS_MISSION_BACKUP_V2";
    public static final String RMS_MISSIONS_BACKUP_V3 = "RMS_MISSION_BACKUP_V3";
    public static final String RMS_MISSIONS_DBG_BACKUP = "RMS_MISSIONS_DBG_BACKUP";
    private static Vector smAchievements;
    private static Vector smActiveMissions;
    private static Vector smDelayedMissionSetups;
    public static int smKilledZombies;
    private static Vector smMissionEvents;
    private static Vector smMissionSetups;
    private static Vector smMissions;
    private static Vector smNoResetObjectives;
    private static Vector smObjectives;
    private static Vector smSurvivalTips;
    public static boolean smUpdateNewMissions;

    public static void addActiveMission(Mission mission) {
        if (mission == null) {
            return;
        }
        smActiveMissions.addElement(mission);
        if (mission.getType() == 2288) {
            TutorialFlow.tutorialMissionActivated(mission);
        }
    }

    public static void addDelayedMissionSetup(MissionSetup missionSetup) {
        if (missionSetup == null) {
            return;
        }
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 >= smDelayedMissionSetups.size()) {
                smDelayedMissionSetups.addElement(missionSetup);
                return;
            }
            if (missionSetup.getID() == ((MissionSetup) smDelayedMissionSetups.elementAt(i2)).getID()) {
                return;
            } else {
                i = i2 + 1;
            }
        }
    }

    public static Achievement getAchievement(int i) {
        int i2 = 0;
        while (true) {
            int i3 = i2;
            if (i3 >= smAchievements.size()) {
                return null;
            }
            Achievement achievement = (Achievement) smAchievements.elementAt(i3);
            if (achievement.getID() == i) {
                return achievement;
            }
            i2 = i3 + 1;
        }
    }

    public static Vector getAchivements() {
        return smAchievements;
    }

    public static Vector getActiveMissions() {
        return smActiveMissions;
    }

    public static Mission getMission(int i) {
        if (i == -1) {
            return null;
        }
        int i2 = 0;
        while (true) {
            int i3 = i2;
            if (i3 >= smMissions.size()) {
                return null;
            }
            Mission mission = (Mission) smMissions.elementAt(i3);
            if (mission.getID() == i) {
                return mission;
            }
            i2 = i3 + 1;
        }
    }

    public static Vector getMissionEvents() {
        return smMissionEvents;
    }

    public static MissionSetup getMissionSetup(int i) {
        int i2 = 0;
        while (true) {
            int i3 = i2;
            if (i3 >= smMissionSetups.size()) {
                return null;
            }
            MissionSetup missionSetup = (MissionSetup) smMissionSetups.elementAt(i3);
            if (missionSetup.getID() == i) {
                return missionSetup;
            }
            i2 = i3 + 1;
        }
    }

    public static Vector getMissionSetups() {
        return smMissionSetups;
    }

    public static Vector getMissions() {
        return smMissions;
    }

    public static MissionObjective getObjective(int i) {
        if (i == -1) {
            return null;
        }
        int i2 = 0;
        while (true) {
            int i3 = i2;
            if (i3 >= smObjectives.size()) {
                return null;
            }
            MissionObjective missionObjective = (MissionObjective) smObjectives.elementAt(i3);
            if (missionObjective.getID() == i) {
                return missionObjective;
            }
            i2 = i3 + 1;
        }
    }

    public static Vector getObjectives() {
        return smObjectives;
    }

    public static Vector getSurvivalTips() {
        return smSurvivalTips;
    }

    public static void init() {
        smMissionSetups = new Vector(96);
        smDelayedMissionSetups = new Vector(8);
        smMissions = new Vector(128);
        smObjectives = new Vector(256);
        smNoResetObjectives = new Vector(32);
        smSurvivalTips = new Vector(32);
        smAchievements = new Vector(16);
        smActiveMissions = new Vector(16);
        smMissionEvents = new Vector(32);
        smUpdateNewMissions = true;
        loadData();
    }

    public static boolean isActive(int i) {
        for (int i2 = 0; i2 < smActiveMissions.size(); i2++) {
            if (((Mission) smActiveMissions.elementAt(i2)).getID() == i) {
                return true;
            }
        }
        return false;
    }

    public static void load() {
        DChocByteArray recordByteArray = Toolkit.readRecordByteArray(RMS_MISSIONS);
        if (recordByteArray == null) {
            return;
        }
        try {
            recordByteArray.readUTF();
            short s = recordByteArray.readShort();
            for (int i = 0; i < s; i++) {
                Mission mission = getMission(recordByteArray.readShort());
                mission.load(recordByteArray);
                if (mission.getState() == 2) {
                    smActiveMissions.addElement(mission);
                }
                if (mission.getState() == 1 || (mission.getState() == 2 && (mission.getType() == 2292 || mission.getType() == 3008))) {
                    HUD.getMissions().addMission(mission);
                }
            }
            byte b = recordByteArray.readByte();
            for (int i2 = 0; i2 < b; i2++) {
                getAchievement(recordByteArray.readShort()).load(recordByteArray);
            }
            smKilledZombies = recordByteArray.readInt();
            short s2 = recordByteArray.readShort();
            for (int i3 = 0; i3 < s2; i3++) {
                smDelayedMissionSetups.addElement(getMissionSetup(recordByteArray.readShort()));
            }
            short s3 = recordByteArray.readShort();
            for (int i4 = 0; i4 < s3; i4++) {
                SpawningManager.getSpawning(recordByteArray.readShort()).setTimestamp(ToolkitHelpers.readLong(recordByteArray));
            }
            short s4 = recordByteArray.readShort();
            for (int i5 = 0; i5 < s4; i5++) {
                getObjective(recordByteArray.readShort()).load(recordByteArray);
            }
        } catch (EOFException e) {
        }
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0032 A[Catch: EOFException -> 0x0048, Exception -> 0x00dc, TryCatch #12 {EOFException -> 0x0048, Exception -> 0x00dc, blocks: (B:9:0x0027, B:11:0x0032, B:12:0x0037), top: B:64:0x0027 }] */
    /* JADX WARN: Code duplicated, block: B:77:0x0037 A[SYNTHETIC] */
    public static void loadData() {
        DChocByteArray resourceByteArray;
        MissionObjective missionObjective;
        DChocByteArray resourceByteArray2 = Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_MISSIONS);
        while (true) {
            try {
                Mission mission = new Mission(resourceByteArray2);
                smMissions.addElement(mission);
                if (mission.getType() == 2399) {
                    smSurvivalTips.addElement(mission);
                }
            } catch (EOFException e) {
                resourceByteArray = Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_MISSIONOBJECTIVES);
                while (true) {
                    try {
                        missionObjective = new MissionObjective(resourceByteArray);
                        if (!missionObjective.isResetCounter()) {
                            smNoResetObjectives.addElement(missionObjective);
                        }
                        smObjectives.addElement(missionObjective);
                        getMission(missionObjective.getMissionID()).addObjective(missionObjective);
                    } catch (EOFException e2) {
                        while (true) {
                            try {
                                smMissionSetups.addElement(new MissionSetup(Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_MISSIONSETUP)));
                            } catch (EOFException e3) {
                                while (true) {
                                    try {
                                        smMissionEvents.addElement(new MissionEvent(Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_DEFAULTMISSIONEVENTS), true));
                                    } catch (EOFException e4) {
                                        while (true) {
                                            try {
                                                smMissionEvents.addElement(new MissionEvent(Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_POSTMISSIONEVENTS), false));
                                            } catch (EOFException e5) {
                                                while (true) {
                                                    try {
                                                        ObjectiveEvent objectiveEvent = new ObjectiveEvent(Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_OBJECTIVEPROGRESSEVENTS));
                                                        getMission(objectiveEvent.getMissionID()).getObjectiveByType(objectiveEvent.getType(), objectiveEvent.getValue()).addProgressEvent(objectiveEvent);
                                                    } catch (EOFException e6) {
                                                        while (true) {
                                                            try {
                                                                smAchievements.addElement(new Achievement(Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_ACHIEVEMENTS)));
                                                            } catch (EOFException e7) {
                                                                while (true) {
                                                                    try {
                                                                        AchievementObjective achievementObjective = new AchievementObjective(Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_ACHIEVEMENTTARGETS));
                                                                        getAchievement(achievementObjective.getAchievementID()).addObjective(achievementObjective);
                                                                    } catch (EOFException e8) {
                                                                        return;
                                                                    } catch (Exception e9) {
                                                                        e9.printStackTrace();
                                                                        return;
                                                                    }
                                                                }
                                                            } catch (Exception e10) {
                                                                e10.printStackTrace();
                                                                try {
                                                                    while (true) {
                                                                        AchievementObjective achievementObjective2 = new AchievementObjective(Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_ACHIEVEMENTTARGETS));
                                                                        getAchievement(achievementObjective2.getAchievementID()).addObjective(achievementObjective2);
                                                                    }
                                                                } catch (EOFException ignored) {}
                                                            }
                                                        }
                                                    } catch (Exception e11) {
                                                        e11.printStackTrace();
                                                        try {
                                                            while (true) {
                                                                smAchievements.addElement(new Achievement(Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_ACHIEVEMENTS)));
                                                            }
                                                        } catch (EOFException ignored) {}
                                                    }
                                                }
                                            } catch (Exception e12) {
                                                e12.printStackTrace();
                                                try {
                                                    while (true) {
                                                        ObjectiveEvent objectiveEvent2 = new ObjectiveEvent(Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_OBJECTIVEPROGRESSEVENTS));
                                                        getMission(objectiveEvent2.getMissionID()).getObjectiveByType(objectiveEvent2.getType(), objectiveEvent2.getValue()).addProgressEvent(objectiveEvent2);
                                                    }
                                                } catch (EOFException ignored) {}
                                            }
                                        }
                                    } catch (Exception e13) {
                                        e13.printStackTrace();
                                        try {
                                            while (true) {
                                                smMissionEvents.addElement(new MissionEvent(Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_POSTMISSIONEVENTS), false));
                                            }
                                        } catch (EOFException ignored) {}
                                    }
                                }
                            } catch (Exception e14) {
                                e14.printStackTrace();
                                try {
                                    while (true) {
                                        smMissionEvents.addElement(new MissionEvent(Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_DEFAULTMISSIONEVENTS), true));
                                    }
                                } catch (EOFException ignored) {}
                            }
                        }
                    } catch (Exception e15) {
                        e15.printStackTrace();
                        try {
                            while (true) {
                                smMissionSetups.addElement(new MissionSetup(Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_MISSIONSETUP)));
                            }
                        } catch (EOFException ignored) {}
                    }
                }
            } catch (Exception e16) {
                e16.printStackTrace();
                resourceByteArray = Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_MISSIONOBJECTIVES);
                try {
                    while (true) {
                        missionObjective = new MissionObjective(resourceByteArray);
                        if (!missionObjective.isResetCounter()) {
                            smNoResetObjectives.addElement(missionObjective);
                        }
                        smObjectives.addElement(missionObjective);
                        getMission(missionObjective.getMissionID()).addObjective(missionObjective);
                    }
                } catch (EOFException ignored) {}
            }
        }
    }

    public static int logicUpdate(int i) {
        Mission mission;
        int i2 = 0;
        while (true) {
            if (i2 >= smActiveMissions.size()) {
                mission = null;
                break;
            }
            mission = (Mission) smActiveMissions.elementAt(i2);
            mission.logicUpdate(i);
            if (mission.isCompleted() || (mission.hasDuration() && mission.getTimeLeft() < 0)) {
                break;
            }
            i2++;
        }
        if (mission != null) {
            if (!mission.hasDuration() || mission.getTimeLeft() >= 0) {
                mission.collectRewards();
                mission.executeOutroEvents();
            } else {
                mission.executeExpirationEvent();
            }
            if (mission.getType() == 2399) {
                HUD.getMissions().addMission(mission);
            } else {
                HUD.getMissions().removeMission(mission);
            }
        } else if (smUpdateNewMissions) {
            updateNewMissions();
            smUpdateNewMissions = false;
        }
        for (int i3 = 0; i3 < smDelayedMissionSetups.size(); i3++) {
            if (((MissionSetup) smDelayedMissionSetups.elementAt(i3)).execute()) {
                ToolkitHelpers.fastRemove(i3, smDelayedMissionSetups);
                break;
            }
        }
        return 0;
    }

    public static void removeActiveMission(Mission mission) {
        if (mission == null) {
            return;
        }
        smActiveMissions.removeElement(mission);
        if (mission.getType() == 2288) {
            TutorialFlow.tutorialMissionCompleted(mission);
        }
    }

    private static void reportLeaderboardProgress(int i) {
        GameEngine.getInstance().getGameCenter().reportScore(LEADERBOARD_KILLED_ZOMBIES, i);
    }

    public static DChocByteArray save() {
        DChocByteArray dChocByteArrayCreateByteArrayForWriting = DChocByteArray.createByteArrayForWriting();
        dChocByteArrayCreateByteArrayForWriting.writeUTF(SettingsWrapper.getVersion());
        dChocByteArrayCreateByteArrayForWriting.writeShort(smMissions.size());
        for (int i = 0; i < smMissions.size(); i++) {
            Mission mission = (Mission) smMissions.elementAt(i);
            dChocByteArrayCreateByteArrayForWriting.writeShort(mission.getID());
            mission.save(dChocByteArrayCreateByteArrayForWriting);
        }
        dChocByteArrayCreateByteArrayForWriting.writeByte(smAchievements.size());
        for (int i2 = 0; i2 < smAchievements.size(); i2++) {
            Achievement achievement = (Achievement) smAchievements.elementAt(i2);
            dChocByteArrayCreateByteArrayForWriting.writeShort(achievement.getID());
            achievement.save(dChocByteArrayCreateByteArrayForWriting);
        }
        dChocByteArrayCreateByteArrayForWriting.writeInt(smKilledZombies);
        dChocByteArrayCreateByteArrayForWriting.writeShort(smDelayedMissionSetups.size());
        for (int i3 = 0; i3 < smDelayedMissionSetups.size(); i3++) {
            dChocByteArrayCreateByteArrayForWriting.writeShort(((MissionSetup) smDelayedMissionSetups.elementAt(i3)).getID());
        }
        Vector activeSpawnings = SpawningManager.getActiveSpawnings();
        dChocByteArrayCreateByteArrayForWriting.writeShort(activeSpawnings.size());
        for (int i4 = 0; i4 < activeSpawnings.size(); i4++) {
            SpawningDefinition spawningDefinition = (SpawningDefinition) activeSpawnings.elementAt(i4);
            dChocByteArrayCreateByteArrayForWriting.writeShort(spawningDefinition.getID());
            ToolkitHelpers.writeLong(spawningDefinition.getTimestamp(), dChocByteArrayCreateByteArrayForWriting);
        }
        dChocByteArrayCreateByteArrayForWriting.writeShort(smNoResetObjectives.size());
        for (int i5 = 0; i5 < smNoResetObjectives.size(); i5++) {
            MissionObjective missionObjective = (MissionObjective) smNoResetObjectives.elementAt(i5);
            dChocByteArrayCreateByteArrayForWriting.writeShort(missionObjective.getID());
            missionObjective.save(dChocByteArrayCreateByteArrayForWriting);
        }
        return dChocByteArrayCreateByteArrayForWriting;
    }

    public static void setUpdateNewMissions() {
        smUpdateNewMissions = true;
    }

    public static void updateCounter(int i, int i2, int i3) {
        updateCounter(i, -1, i2, i3);
    }

    public static void updateCounter(int i, int i2, int i3, int i4) {
        if (smActiveMissions == null || smNoResetObjectives == null) {
            return;
        }
        for (int i5 = 0; i5 < smNoResetObjectives.size(); i5++) {
            ((MissionObjective) smNoResetObjectives.elementAt(i5)).updateCounter(i, i2, i3, i4);
        }
        for (int i6 = 0; i6 < smActiveMissions.size(); i6++) {
            ((Mission) smActiveMissions.elementAt(i6)).updateCounters(i, i2, i3, i4);
        }
        for (int i7 = 0; i7 < smAchievements.size(); i7++) {
            ((Achievement) smAchievements.elementAt(i7)).updateCounters(i, i2, i3, i4);
        }
        if (i == 95 && i2 == -1 && i3 == 80) {
            smKilledZombies += i4;
            reportLeaderboardProgress(smKilledZombies);
        }
    }

    private static void updateNewMissions() {
        boolean z;
        int level = PlayerProfile.getLevel();
        for (int i = 0; i < smMissions.size(); i++) {
            Mission mission = (Mission) smMissions.elementAt(i);
            if (mission.getState() == 0 && mission.getRequiredLevel() <= level) {
                int[] requiredMissions = mission.getRequiredMissions();
                if (requiredMissions != null) {
                    int i2 = 0;
                    while (true) {
                        if (i2 < requiredMissions.length) {
                            Mission mission2 = getMission(requiredMissions[i2]);
                            if (mission2 == null || mission2.getState() != 3) {
                                if (mission2 == null) {
                                    Logger.message("MissionManager", "Invalid required mission " + requiredMissions[i2]);
                                }
                                z = true;
                            } else {
                                i2++;
                            }
                        } else {
                            z = false;
                        }
                    }
                } else {
                    z = false;
                }
                if (!z) {
                    mission.activate();
                    if (mission.getType() == 2292 || mission.getType() == 3008) {
                        HUD.getMissions().addMission(mission);
                    }
                }
            }
        }
    }
}
