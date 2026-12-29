package com.dchoc.idead.isometric;

import com.dchoc.idead.GameEngine;
import com.dchoc.idead.GameEngineUtils;
import com.dchoc.idead.Timing;
import com.dchoc.idead.characters.PlayerCharacter;
import com.dchoc.idead.characters.ZombieCharacter;
import com.dchoc.idead.items.ConstructionItem;
import com.dchoc.idead.items.DecorationItem;
import com.dchoc.idead.items.DestructibleItem;
import com.dchoc.idead.items.FarmingItem;
import com.dchoc.idead.items.FenceItem;
import com.dchoc.idead.items.Item;
import com.dchoc.idead.items.ItemManager;
import com.dchoc.idead.items.ZombieItem;
import com.dchoc.idead.missions.MissionManager;
import com.dchoc.idead.objects.ConstructionObject;
import com.dchoc.idead.objects.DecorationObject;
import com.dchoc.idead.objects.FarmingObject;
import com.dchoc.idead.objects.FenceObject;
import com.dchoc.idead.objects.LootObject;
import com.dchoc.idead.player.AvatarDescription;
import com.dchoc.idead.player.NeighborProfile;
import com.dchoc.idead.player.PlayerProfile;
import com.dchoc.idead.tuner.Tuner;
import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.ToolkitHelpers;
import java.io.EOFException;

/* JADX INFO: loaded from: classes.dex */
public class ObjectLoader {
    public static final int VERSION_NUMBER = 103;
    public static boolean smLogLoading = false;
    private static int mLastLoadedItemType = -1;

    public static int getLastLoadedItemType() {
        return mLastLoadedItemType;
    }

    public static void load(DChocByteArray dChocByteArray, int i) throws Exception {
        float y;
        float x = 0.0f;
        IsometricScene scene = IsometricUtils.getScene();
        mLastLoadedItemType = -1;
        boolean zIsAtNeigborsPlace = GameEngineUtils.isAtNeigborsPlace();
        Item item = ItemManager.getItem(dChocByteArray.readShort(), dChocByteArray.readShort());
        if (item == null) {
            dChocByteArray.skip(i);
        }
        if (item.getType() == 50) {
            DestructibleItem destructibleItem = (DestructibleItem) item;
            if (zIsAtNeigborsPlace && destructibleItem.isHideAtNeighbor()) {
                dChocByteArray.skip(i);
                return;
            }
        }
        short s = dChocByteArray.readShort();
        short s2 = dChocByteArray.readShort();
        mLastLoadedItemType = s;
        IsometricTile tile = scene.getTile(dChocByteArray.readByte(), dChocByteArray.readByte());
        if (tile != null) {
            x = tile.getX();
            y = tile.getY();
        } else {
            y = 0.0f;
        }
        switch (s) {
            case 0:
                ConstructionObject constructionObjectCreateConstruction = scene.createConstruction((ConstructionItem) item, x, y, dChocByteArray.readByte());
                constructionObjectCreateConstruction.setID(s2);
                constructionObjectCreateConstruction.setClicks(dChocByteArray.readByte());
                break;
            case 1:
                int i2 = dChocByteArray.readInt();
                if (!zIsAtNeigborsPlace) {
                    AvatarDescription activeAvatar = PlayerProfile.getActiveAvatar();
                    AvatarDescription avatar = PlayerProfile.getAvatar(i2);
                    if (avatar != null && avatar == activeAvatar) {
                        scene.createPlayer(avatar, x, y, true);
                    }
                } else {
                    NeighborProfile neighbor = GameEngine.getInstance().getNeighbor();
                    scene.createNeighbor(neighbor, neighbor.getAvatar(i2), x, y);
                    if (scene.getPlayer() == null) {
                        IsometricTile tileAsSpiralSearch = IsometricUtils.getTileAsSpiralSearch(scene.getTileAt(x, y), 2, 50, 1, 1, true, true);
                        if (tileAsSpiralSearch == null) {
                            tileAsSpiralSearch = scene.getTileAtCenterOfScreen();
                        }
                        scene.createPlayer(PlayerProfile.getActiveAvatar(), tileAsSpiralSearch.getX(), tileAsSpiralSearch.getY(), true);
                    }
                }
                break;
            case 2:
                ZombieCharacter zombieCharacterCreateZombie = scene.createZombie((ZombieItem) item, x, y);
                zombieCharacterCreateZombie.setID(s2);
                zombieCharacterCreateZombie.setHealth(dChocByteArray.readByte());
                zombieCharacterCreateZombie.setRewardItem(dChocByteArray.readBoolean() ? ItemManager.getItem(dChocByteArray.readShort()) : null);
                zombieCharacterCreateZombie.setSpawnID(dChocByteArray.readShort());
                break;
            case 3:
                LootObject lootObjectCreateLoot = scene.createLoot((DestructibleItem) item, x, y);
                lootObjectCreateLoot.setID(s2);
                lootObjectCreateLoot.setHealth(dChocByteArray.readByte());
                lootObjectCreateLoot.setRewardItem(dChocByteArray.readBoolean() ? ItemManager.getItem(dChocByteArray.readShort()) : null);
                lootObjectCreateLoot.setSpawnID(dChocByteArray.readShort());
                break;
            case 4:
                DecorationObject decorationObjectCreateDecoration = scene.createDecoration((DecorationItem) item, x, y);
                decorationObjectCreateDecoration.setID(s2);
                decorationObjectCreateDecoration.setRotation(dChocByteArray.readShort());
                break;
            case 5:
                FenceObject fenceObjectCreateFence = scene.createFence((FenceItem) item, x, y);
                fenceObjectCreateFence.setID(s2);
                fenceObjectCreateFence.setHealth(dChocByteArray.readByte());
                break;
            case 6:
                FarmingObject farmingObjectCreateFarming = scene.createFarming((FarmingItem) item, x, y);
                farmingObjectCreateFarming.setID(s2);
                farmingObjectCreateFarming.setTimestamp(ToolkitHelpers.readLong(dChocByteArray));
                farmingObjectCreateFarming.setDestructTimestamp(ToolkitHelpers.readLong(dChocByteArray));
                farmingObjectCreateFarming.setRevived(dChocByteArray.readBoolean());
                farmingObjectCreateFarming.setHarvested(dChocByteArray.readBoolean());
                farmingObjectCreateFarming.setDestroyed(dChocByteArray.readBoolean());
                farmingObjectCreateFarming.setAttacked(dChocByteArray.readBoolean());
                break;
        }
    }

    public static void loadUncompressed(DChocByteArray dChocByteArray) throws Exception {
        float x;
        ZombieCharacter zombieCharacter;
        float y = 0.0f;
        IsometricScene scene = IsometricUtils.getScene();
        boolean zIsAtNeigborsPlace = GameEngineUtils.isAtNeigborsPlace();
        int i = dChocByteArray.readInt();
        int i2 = dChocByteArray.readInt();
        int i3 = dChocByteArray.readInt();
        int i4 = dChocByteArray.readInt();
        int tileSizeY = dChocByteArray.readInt();
        dChocByteArray.readInt();
        int i5 = dChocByteArray.readInt();
        int i6 = dChocByteArray.readInt();
        int i7 = dChocByteArray.readInt();
        Item item = ItemManager.getItem(i2, i3);
        if (item == null) {
        }
        if (i7 == -1 || MissionManager.getMission(i7).isCompleted()) {
            if (item.getTileSizeY() + tileSizeY < scene.getRows()) {
                tileSizeY += item.getTileSizeY();
            }
            IsometricTile tile = scene.getTile(i4, tileSizeY);
            if (tile != null) {
                x = tile.getX();
                y = tile.getY();
            } else {
                x = 0.0f;
            }
            switch (i2) {
                case 50:
                    DestructibleItem destructibleItem = (DestructibleItem) item;
                    if (!zIsAtNeigborsPlace || !destructibleItem.isHideAtNeighbor()) {
                        if (destructibleItem.isZombie()) {
                            ZombieCharacter zombieCharacterCreateZombie = scene.createZombie((ZombieItem) destructibleItem, x, y);
                            zombieCharacterCreateZombie.setID(i);
                            zombieCharacter = zombieCharacterCreateZombie;
                            if (i6 >= 0) {
                                zombieCharacterCreateZombie.setHealth(i6);
                                zombieCharacter = zombieCharacterCreateZombie;
                            }
                        } else {
                            zombieCharacter = null;
                            LootObject lootObjectCreateLoot = scene.createLoot(destructibleItem, x, y);
                            lootObjectCreateLoot.setID(i);
                            if (i6 >= 0) {
                                lootObjectCreateLoot.setHealth(i6);
                            }
                            int rewardExtraType = destructibleItem.getRewardExtraType();
                            int[][] rewardExtraItems = destructibleItem.getRewardExtraItems();
                            if (rewardExtraType != -1 && rewardExtraItems != null) {
                                lootObjectCreateLoot.setRewardItem(ItemManager.calculateItem(rewardExtraType, rewardExtraItems));
                            }
                        }
                        if (zombieCharacter != null) {
                            int rewardExtraType = destructibleItem.getRewardExtraType();
                            int[][] rewardExtraItems = destructibleItem.getRewardExtraItems();
                            if (rewardExtraType != -1 && rewardExtraItems != null) {
                                zombieCharacter.setRewardItem(ItemManager.calculateItem(destructibleItem.getRewardExtraType(), destructibleItem.getRewardExtraItems()));
                                break;
                            }
                        }
                    }
                    break;
                case 147:
                    scene.createConstruction((ConstructionItem) item, x, y, 0).setID(i);
                    break;
                case 405:
                    scene.createDecoration((DecorationItem) item, x, y).setID(i);
                    break;
                case 837:
                    scene.createPlayer(PlayerProfile.getActiveAvatar(), x, y, true);
                    break;
                case 1104:
                    FenceObject fenceObjectCreateFence = scene.createFence((FenceItem) item, x, y);
                    fenceObjectCreateFence.setID(i);
                    if (i6 >= 0) {
                        fenceObjectCreateFence.setHealth(i6);
                    }
                    break;
                case 1583:
                    FarmingObject farmingObjectCreateFarming = scene.createFarming((FarmingItem) item, x, y);
                    farmingObjectCreateFarming.setID(i);
                    if (i5 >= 0) {
                        farmingObjectCreateFarming.setTimestamp(Timing.getTimestamp() - ((long) (Tuner.MINUTES_TO_MILLISECONDS * i5)));
                    }
                    break;
            }
        }
    }

    public static int save(IsometricObject isometricObject, DChocByteArray dChocByteArray) throws EOFException {
        Item item = isometricObject.getItem();
        dChocByteArray.writeShort(item.getType());
        dChocByteArray.writeShort(item.getID());
        int size = dChocByteArray.getSize();
        dChocByteArray.writeShort(isometricObject.getType());
        dChocByteArray.writeShort(isometricObject.getID());
        IsometricTile tile = isometricObject.getTile();
        dChocByteArray.writeByte(tile != null ? tile.getColumn() : 0);
        dChocByteArray.writeByte(tile != null ? tile.getRow() : 0);
        switch (isometricObject.getType()) {
            case 0:
                ConstructionObject constructionObject = (ConstructionObject) isometricObject;
                dChocByteArray.writeByte(constructionObject.getState());
                dChocByteArray.writeByte(constructionObject.getClicks());
                break;
            case 1:
                dChocByteArray.writeInt(((PlayerCharacter) isometricObject).getAvatar().getCharacter());
                break;
            case 2:
                ZombieCharacter zombieCharacter = (ZombieCharacter) isometricObject;
                dChocByteArray.writeByte(zombieCharacter.getHealth());
                dChocByteArray.writeBoolean(zombieCharacter.getRewardItem() != null);
                if (zombieCharacter.getRewardItem() != null) {
                    dChocByteArray.writeShort(zombieCharacter.getRewardItem().getID());
                }
                dChocByteArray.writeShort(zombieCharacter.getSpawnID());
                break;
            case 3:
                LootObject lootObject = (LootObject) isometricObject;
                dChocByteArray.writeByte(lootObject.getHealth());
                dChocByteArray.writeBoolean(lootObject.getRewardItem() != null);
                if (lootObject.getRewardItem() != null) {
                    dChocByteArray.writeShort(lootObject.getRewardItem().getID());
                }
                dChocByteArray.writeShort(lootObject.getSpawnID());
                break;
            case 4:
                dChocByteArray.writeShort(((DecorationObject) isometricObject).getRotation());
                break;
            case 5:
                dChocByteArray.writeByte(((FenceObject) isometricObject).getHealth());
                break;
            case 6:
                FarmingObject farmingObject = (FarmingObject) isometricObject;
                ToolkitHelpers.writeLong(farmingObject.getTimestamp(), dChocByteArray);
                ToolkitHelpers.writeLong(farmingObject.getDestructTimestamp(), dChocByteArray);
                dChocByteArray.writeBoolean(farmingObject.isRevived());
                dChocByteArray.writeBoolean(farmingObject.isHarvested());
                dChocByteArray.writeBoolean(farmingObject.isDestroyed());
                dChocByteArray.writeBoolean(farmingObject.isAttacked());
                break;
        }
        return dChocByteArray.getSize() - size;
    }
}
