package com.dchoc.idead.isometric;

import com.dchoc.idead.GameEngineUtils;
import com.dchoc.idead.characters.ZombieCharacter;
import com.dchoc.idead.items.ConstructionItem;
import com.dchoc.idead.items.DecorationItem;
import com.dchoc.idead.items.DestructibleItem;
import com.dchoc.idead.items.FarmingItem;
import com.dchoc.idead.items.FenceItem;
import com.dchoc.idead.items.Item;
import com.dchoc.idead.items.ItemManager;
import com.dchoc.idead.items.ZombieItem;
import com.dchoc.idead.objects.ConstructionObject;
import com.dchoc.idead.objects.DecorationObject;
import com.dchoc.idead.objects.FarmingObject;
import com.dchoc.idead.objects.FenceObject;
import com.dchoc.idead.objects.LootObject;
import com.dchoc.idead.player.AvatarDescription;
import com.dchoc.idead.player.NeighborProfile;
import com.dchoc.idead.player.PlayerProfile;
import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.ToolkitHelpers;

/* JADX INFO: loaded from: classes.dex */
public class ObjectLoaderOld {
    public static final int VERSION_NUMBER = 100;

    public static void load(DChocByteArray dChocByteArray) throws Exception {
        float x;
        float y = 0.0f;
        IsometricScene scene = IsometricUtils.getScene();
        boolean zIsAtNeigborsPlace = GameEngineUtils.isAtNeigborsPlace();
        short s = dChocByteArray.readShort();
        short s2 = dChocByteArray.readShort();
        short s3 = dChocByteArray.readShort();
        byte b = dChocByteArray.readByte();
        byte b2 = dChocByteArray.readByte();
        Item item = ItemManager.getItem(s2, s3);
        if (item == null) {
            throw new Exception("Old object loader doesn't support new items");
        }
        IsometricTile tile = scene.getTile(b, b2);
        if (tile != null) {
            x = tile.getX();
            y = tile.getY();
        } else {
            x = 0.0f;
        }
        switch (s2) {
            case 50:
                DestructibleItem destructibleItem = (DestructibleItem) item;
                if (zIsAtNeigborsPlace && destructibleItem.isHideAtNeighbor()) {
                    dChocByteArray.readByte();
                    if (dChocByteArray.readBoolean()) {
                        dChocByteArray.readShort();
                    }
                    dChocByteArray.readShort();
                    return;
                }
                if (destructibleItem.isZombie()) {
                    ZombieCharacter zombieCharacterCreateZombie = scene.createZombie((ZombieItem) destructibleItem, x, y);
                    zombieCharacterCreateZombie.setID(s);
                    zombieCharacterCreateZombie.setHealth(dChocByteArray.readByte());
                    zombieCharacterCreateZombie.setRewardItem(dChocByteArray.readBoolean() ? ItemManager.getItem(dChocByteArray.readShort()) : null);
                    zombieCharacterCreateZombie.setSpawnID(dChocByteArray.readShort());
                    return;
                }
                LootObject lootObjectCreateLoot = scene.createLoot(destructibleItem, x, y);
                lootObjectCreateLoot.setID(s);
                lootObjectCreateLoot.setHealth(dChocByteArray.readByte());
                lootObjectCreateLoot.setRewardItem(dChocByteArray.readBoolean() ? ItemManager.getItem(dChocByteArray.readShort()) : null);
                lootObjectCreateLoot.setSpawnID(dChocByteArray.readShort());
                return;
            case 147:
                ConstructionObject constructionObjectCreateConstruction = scene.createConstruction((ConstructionItem) item, x, y, dChocByteArray.readByte());
                constructionObjectCreateConstruction.setID(s);
                constructionObjectCreateConstruction.setClicks(dChocByteArray.readByte());
                return;
            case 405:
                DecorationObject decorationObjectCreateDecoration = scene.createDecoration((DecorationItem) item, x, y);
                decorationObjectCreateDecoration.setID(s);
                decorationObjectCreateDecoration.setRotation(dChocByteArray.readShort());
                return;
            case 837:
                if (item.getID() == 837) {
                    scene.createPlayer(PlayerProfile.getActiveAvatar(), x, y, true);
                    return;
                }
                int i = dChocByteArray.readInt();
                if (dChocByteArray.readBoolean()) {
                    return;
                }
                if (!zIsAtNeigborsPlace) {
                    AvatarDescription activeAvatar = PlayerProfile.getActiveAvatar();
                    AvatarDescription avatar = PlayerProfile.getAvatar(i);
                    if (avatar != null && avatar == activeAvatar) {
                        scene.createPlayer(avatar, x, y, true);
                    }
                    return;
                }
                NeighborProfile neighbor = GameEngineUtils.getNeighbor();
                scene.createNeighbor(neighbor, neighbor.getAvatar(i), x, y);
                if (scene.getPlayer() == null) {
                    IsometricTile tileAsSpiralSearch = IsometricUtils.getTileAsSpiralSearch(scene.getTileAt(x, y), 2, 50, 1, 1, true, true);
                    if (tileAsSpiralSearch == null) {
                        tileAsSpiralSearch = scene.getTileAtCenterOfScreen();
                    }
                    scene.createPlayer(PlayerProfile.getActiveAvatar(), tileAsSpiralSearch.getX(), tileAsSpiralSearch.getY(), true);
                    return;
                }
                return;
            case 1104:
                FenceObject fenceObjectCreateFence = scene.createFence((FenceItem) item, x, y);
                fenceObjectCreateFence.setID(s);
                fenceObjectCreateFence.setHealth(dChocByteArray.readByte());
                return;
            case 1583:
                FarmingObject farmingObjectCreateFarming = scene.createFarming((FarmingItem) item, x, y);
                farmingObjectCreateFarming.setID(s);
                farmingObjectCreateFarming.setTimestamp(ToolkitHelpers.readLong(dChocByteArray));
                farmingObjectCreateFarming.setDestructTimestamp(ToolkitHelpers.readLong(dChocByteArray));
                farmingObjectCreateFarming.setRevived(dChocByteArray.readBoolean());
                farmingObjectCreateFarming.setHarvested(dChocByteArray.readBoolean());
                farmingObjectCreateFarming.setDestroyed(dChocByteArray.readBoolean());
                farmingObjectCreateFarming.setAttacked(dChocByteArray.readBoolean());
                return;
            default:
                return;
        }
    }

    public static void readCrash(DChocByteArray dChocByteArray) throws Exception {
        dChocByteArray.readShort();
        dChocByteArray.readShort();
        dChocByteArray.readShort();
        dChocByteArray.readByte();
        dChocByteArray.readByte();
    }

    public static void writeCrash(DChocByteArray dChocByteArray) {
        dChocByteArray.writeShort(0);
        dChocByteArray.writeShort(-1);
        dChocByteArray.writeShort(-1);
        dChocByteArray.writeByte(0);
        dChocByteArray.writeByte(0);
    }
}
