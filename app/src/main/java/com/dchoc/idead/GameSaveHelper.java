package com.dchoc.idead;

import com.dchoc.idead.isometric.SceneLoader;
import com.dchoc.idead.missions.MissionManager;
import com.dchoc.idead.player.PlayerProfile;
import com.dchoc.idead.servlets.UpdateAccountInformation;
import com.dchoc.idead.tutorial.TutorialFlow;
import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.Toolkit;

/**
 * Helper class for persisting GameEngine profile, scene, and mission state.
 */
final class GameSaveHelper {
    private GameSaveHelper() {
    }

    static void saveGameStateCommon(GameEngine engine, boolean syncOnline, int backupSlot, int gameState, boolean sceneAndMissionSavingEnabled) {
        String sceneKey;
        boolean writePrimary;
        String profileKey;
        String missionKey;
        DChocByteArray profileData;
        DChocByteArray sceneData;
        DChocByteArray missionData = null;
        boolean writeBackup = false;

        if (!TutorialFlow.isCompleted()) {
            return;
        }
        try {
            switch (backupSlot) {
                case 1:
                    profileKey = PlayerProfile.RMS_PROFILE_DBG_BACKUP;
                    sceneKey = SceneLoader.RMS_GAMEFIELD_DBG_BACKUP;
                    missionKey = MissionManager.RMS_MISSIONS_DBG_BACKUP;
                    writePrimary = false;
                    writeBackup = true;
                    break;
                case 2:
                    sceneKey = SceneLoader.RMS_GAMEFIELD_BACKUP_V1;
                    writePrimary = true;
                    writeBackup = true;
                    profileKey = PlayerProfile.RMS_PROFILE_BACKUP_V1;
                    missionKey = MissionManager.RMS_MISSIONS_BACKUP_V1;
                    break;
                case 3:
                    sceneKey = SceneLoader.RMS_GAMEFIELD_BACKUP_V2;
                    writePrimary = true;
                    writeBackup = true;
                    profileKey = PlayerProfile.RMS_PROFILE_BACKUP_V2;
                    missionKey = MissionManager.RMS_MISSIONS_BACKUP_V2;
                    break;
                case 4:
                    sceneKey = SceneLoader.RMS_GAMEFIELD_BACKUP_V3;
                    writePrimary = true;
                    writeBackup = true;
                    profileKey = PlayerProfile.RMS_PROFILE_BACKUP_V3;
                    missionKey = MissionManager.RMS_MISSIONS_BACKUP_V3;
                    break;
                default:
                    profileKey = PlayerProfile.RMS_PROFILE;
                    sceneKey = SceneLoader.RMS_GAMEFIELD;
                    missionKey = MissionManager.RMS_MISSIONS;
                    writePrimary = true;
                    break;
            }
            synchronized (engine) {
                profileData = PlayerProfile.save();
                if (profileData != null) {
                    if (writePrimary) {
                        Toolkit.writeRecordByteArray(PlayerProfile.RMS_PROFILE, profileData, 0);
                    }
                    if (writeBackup) {
                        Toolkit.writeRecordByteArray(profileKey, profileData, 0);
                    }
                }
                if (gameState == 2) {
                    sceneData = SceneLoader.saveCurrent();
                    missionData = MissionManager.save();
                    if (sceneData != null && missionData != null && sceneAndMissionSavingEnabled) {
                        if (writePrimary) {
                            Toolkit.writeRecordByteArray(SceneLoader.RMS_GAMEFIELD, sceneData, 0);
                        }
                        if (writeBackup) {
                            Toolkit.writeRecordByteArray(sceneKey, sceneData, 0);
                        }
                        if (writePrimary) {
                            Toolkit.writeRecordByteArray(MissionManager.RMS_MISSIONS, missionData, 0);
                        }
                        if (writeBackup) {
                            Toolkit.writeRecordByteArray(missionKey, missionData, 0);
                        }
                    }
                } else {
                    sceneData = null;
                }
            }
            if (syncOnline && engine.isConnected()) {
                UpdateAccountInformation updateAccountInformation = new UpdateAccountInformation();
                updateAccountInformation.init(profileData, sceneData, missionData);
                updateAccountInformation.execute();
            }
        } catch (Exception e) {
        }
    }
}
