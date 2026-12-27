package com.dchoc.idead.characters;

import com.dchoc.idead.GameEngine;
import com.dchoc.idead.actions.Action;
import com.dchoc.idead.animation.AnimationsManager;
import com.dchoc.idead.animation.ZombieAnimations;
import com.dchoc.idead.isometric.Camera;
import com.dchoc.idead.isometric.IsometricScene;
import com.dchoc.idead.isometric.IsometricTile;
import com.dchoc.idead.isometric.IsometricUtils;
import com.dchoc.idead.items.FarmingItem;
import com.dchoc.idead.items.WeaponItem;
import com.dchoc.idead.items.ZombieItem;
import com.dchoc.idead.objects.FarmingObject;
import com.dchoc.idead.objects.FenceObject;
import com.dchoc.idead.tuner.Tuner;
import com.dchoc.idead.tutorial.TutorialFlow;
import com.dchoc.spriteobject.SpriteObject;
import com.dchoc.toolkit.ResourceIDs;
import com.dchoc.toolkit.ToolkitHelpers;

/* JADX INFO: loaded from: classes.dex */
public class ZombieCharacter extends CharacterObject {
    public static final int ANIMATIONS_COUNT = 12;
    public static final int ANIMATION_ATTACK = 2;
    public static final int ANIMATION_DEATH = 7;
    public static final int ANIMATION_DEATH_ELECTRICITY = 9;
    public static final int ANIMATION_DEATH_FIRE = 8;
    public static final int ANIMATION_DEATH_ICE = 10;
    public static final int ANIMATION_HIT = 3;
    public static final int ANIMATION_HIT_ELECTRICITY = 5;
    public static final int ANIMATION_HIT_FIRE = 4;
    public static final int ANIMATION_HIT_ICE = 6;
    public static final int ANIMATION_IDLE = 0;
    public static final int ANIMATION_RESPAWN = 11;
    public static final int ANIMATION_WALK = 1;
    private static SpriteObject smAlertedAnimation;
    private static boolean smAnimationLoaded;
    private boolean mFollowing;
    private boolean mFreezed;
    private WeaponItem mHitWeapon;
    private int mLogicTimer;
    private int mNextAction;
    private int mSpawnID;
    private FarmingObject mTargetCrop;
    private FenceObject mTargetFence;
    private boolean mTryHitPlayer;

    public ZombieCharacter(IsometricScene isometricScene) {
        super(isometricScene, 2);
        if (smAnimationLoaded) {
            return;
        }
        smAlertedAnimation = AnimationsManager.loadShared(ResourceIDs.ANM_ZOMBIE_AGGRO_STATE, this.mGfxProfile);
        smAlertedAnimation.setLooping(1);
        smAnimationLoaded = true;
    }

    private boolean canFollow() {
        GameEngine gameEngine = GameEngine.getInstance();
        boolean z = (gameEngine.isVisitingNeighbor() && gameEngine.getNeighbor().getType() == 2514) ? false : true;
        return (!z || isZombieBoss() || this.mFreezed) ? false : true;
    }

    private boolean canMove() {
        GameEngine gameEngine = GameEngine.getInstance();
        boolean z = (gameEngine.isVisitingNeighbor() && gameEngine.getNeighbor().getType() == 2514) ? false : true;
        return (!z || isZombieBoss() || this.mFreezed) ? false : true;
    }

    private boolean tryAttackCrops(boolean z) {
        if (this.mTile != null) {
            int column = this.mTile.getColumn();
            int row = this.mTile.getRow();
            for (int i = -1; i < 1; i++) {
                for (int i2 = -1; i2 < 1; i2++) {
                    IsometricTile tile = this.mScene.getTile(column + i, row + i2);
                    if (tile != null && tile.hasCrop()) {
                        FarmingObject crop = tile.getCrop();
                        if (!crop.isDestroyed() && ((FarmingItem) crop.getItem()).canWither() && (!z || (z && ToolkitHelpers.getRandomInt(0, 100) < 40))) {
                            if (crop != this.mTargetCrop) {
                                crop.attack(this);
                            }
                            this.mTargetCrop = crop;
                            this.mTargetCrop.fix(true);
                            turnTo(crop.getX(), crop.getY());
                            attack();
                            return true;
                        }
                    }
                }
            }
        }
        this.mTargetCrop = null;
        return false;
    }

    private boolean tryAttackFences() {
        if (this.mTile != null) {
            int column = this.mTile.getColumn();
            int row = this.mTile.getRow();
            for (int i = -1; i < 1; i++) {
                for (int i2 = -1; i2 < 1; i2++) {
                    IsometricTile tile = this.mScene.getTile(column + i, row + i2);
                    if (tile != null && tile.hasFence()) {
                        FenceObject fence = tile.getFence();
                        if (ToolkitHelpers.getRandomInt(0, 100) < 40) {
                            this.mTargetFence = fence;
                            this.mTargetFence.fix(true);
                            turnTo(fence.getX(), fence.getY());
                            attack();
                            return true;
                        }
                    }
                }
            }
        }
        this.mTargetFence = null;
        return false;
    }

    public void alert() {
        if (canFollow()) {
            PlayerCharacter player = this.mScene.getPlayer();
            if (!moveTo(player.getX(), player.getY())) {
                return;
            }
            setFollowing(true);
            resetTargetCrop();
        }
        setAlerted(true);
    }

    public void attack() {
        changeState(2);
    }

    @Override // com.dchoc.idead.objects.InteractiveObject
    public boolean canInteractWith(PlayerCharacter playerCharacter) {
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:46:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:48:0x00bb  */
    @Override // com.dchoc.idead.characters.CharacterObject
    protected void changeState(int i) {
        if (this.mState == i && i != 0) {
            return;
        }
        int i2;
        int i3;
        if (this.mState == 1) {
            resetSpeed();
        }
        switch (i) {
            case 0:
                this.mAnimations.changeAnimation(0, true);
                break;
            case 1:
                this.mAnimations.changeAnimation(1, true);
                break;
            case 2:
                this.mAnimations.changeAnimation(2, false);
                break;
            case 4:
                if (!isAlive()) {
                    if (this.mHitWeapon == null) {
                        i2 = 7;
                    } else if (this.mHitWeapon.getDamageType() == 2110) {
                        i2 = 8;
                    } else if (this.mHitWeapon.getDamageType() == 2108) {
                        i2 = 9;
                    } else if (this.mHitWeapon.getDamageType() == 2112) {
                        i2 = 10;
                    } else {
                        i2 = 7;
                    }
                    this.mAnimations.changeAnimation(((ZombieAnimations) this.mAnimations).hasAnimation(i2) ? i2 : 7, false);
                    if (this.mAlerted) {
                        this.mAlerted = false;
                        this.mScene.setUpdateAlertedObjects();
                    }
                } else {
                    if (this.mHitWeapon == null) {
                        i3 = 3;
                    } else if (this.mHitWeapon.getDamageType() == 2110) {
                        i3 = 4;
                    } else if (this.mHitWeapon.getDamageType() == 2108) {
                        i3 = 5;
                    } else if (this.mHitWeapon.getDamageType() == 2112) {
                        i3 = 6;
                    } else {
                        i3 = 3;
                    }
                    this.mAnimations.changeAnimation(((ZombieAnimations) this.mAnimations).hasAnimation(i3) ? i3 : 3, false);
                }
                break;
            case 6:
                this.mAnimations.changeAnimation(11, false);
                break;
        }
        this.mState = i;
    }

    @Override // com.dchoc.idead.isometric.IsometricObject
    public void doDraw(Camera camera) {
        super.doDraw(camera);
        float x = this.mToScreen.getX() - camera.getX();
        float y = this.mToScreen.getY() - camera.getY();
        if (this.mAlerted) {
            smAlertedAnimation.setElapsedTime(AnimationsManager.getTimer());
            smAlertedAnimation.draw(x, y);
        }
        if (!TutorialFlow.isCompleted() && TutorialFlow.isCollectingRewards() && isAlive()) {
            TutorialFlow.drawArrow((int) x, (int) y, 0);
        }
    }

    @Override // com.dchoc.idead.characters.CharacterObject
    public void eventRecieved(int i) {
        super.eventRecieved(i);
        ZombieItem zombieItem = (ZombieItem) this.mItem;
        switch (i) {
            case 4:
                if (isFollowing()) {
                    setAlerted(false);
                    setFollowing(false);
                    tryAttackFences();
                }
                break;
            case 6:
                int iCalculateDistance = IsometricUtils.calculateDistance(this, this.mScene.getPlayer());
                if (!isZombieBoss() && isAlerted() && iCalculateDistance >= 8) {
                    setAlerted(false);
                    if (isFollowing()) {
                        setFollowing(false);
                    }
                    break;
                } else if (!isZombieBoss() && isFollowing()) {
                    PlayerCharacter player = this.mScene.getPlayer();
                    if (iCalculateDistance <= 1) {
                        this.mSpeed.set(0.0f, 0.0f);
                        turnTo(player.getX(), player.getY());
                        if (this.mState != 2) {
                            tryHitPlayer();
                        }
                    } else if (player.getTile() != this.mScene.getTileAt(this.mTargetPosition.getX(), this.mTargetPosition.getY())) {
                        moveTo(player.getX(), player.getY());
                    }
                    this.mScene.setUpdateAlertedObjects();
                    resetTargetCrop();
                    break;
                } else if (!isZombieBoss() && iCalculateDistance <= 3) {
                    alert();
                    break;
                } else if (!zombieItem.isZombieBoss() && !tryAttackFences()) {
                    tryAttackCrops(true);
                    break;
                }
                break;
        }
    }

    public int getSpawnID() {
        return this.mSpawnID;
    }

    public FarmingObject getTargetCrop() {
        return this.mTargetCrop;
    }

    public void hit(WeaponItem weaponItem) {
        IsometricTile tile;
        FarmingObject crop;
        this.mHitWeapon = weaponItem;
        changeState(4);
        if (isAlive() || (tile = getTile()) == null || (crop = tile.getCrop()) == null || !crop.isAttacked()) {
            return;
        }
        crop.setAttacked(false);
    }

    public void idle() {
        changeState(0);
    }

    public void init(float f, float f2, ZombieItem zombieItem) {
        super.init(f, f2, zombieItem, Tuner.getZombieSpeed(), zombieItem.getMaxHealth());
        this.mFreezed = false;
        this.mFollowing = false;
        this.mTryHitPlayer = false;
        this.mTargetFence = null;
        this.mTargetCrop = null;
        this.mLogicTimer = 0;
        this.mSpawnID = -1;
        this.mNextAction = Math.abs(ToolkitHelpers.getRandomInt(5000, 10000));
        if (zombieItem.isZombieBoss()) {
            alert();
        }
    }

    @Override // com.dchoc.idead.objects.InteractiveObject
    public Action interactWith(PlayerCharacter playerCharacter) {
        return playerCharacter.addAction(2, this);
    }

    public boolean isFollowing() {
        return this.mFollowing;
    }

    public boolean isFreezed() {
        return this.mFreezed;
    }

    public boolean isKilledOnlyCraftable() {
        return ((ZombieItem) this.mItem).isKilledOnlyCraftable();
    }

    @Override // com.dchoc.idead.isometric.IsometricObject
    public boolean isPoolable() {
        return !isZombieBoss();
    }

    public boolean isZombieBoss() {
        return ((ZombieItem) this.mItem).isZombieBoss();
    }

    @Override // com.dchoc.idead.characters.CharacterObject, com.dchoc.idead.objects.DynamicObject, com.dchoc.idead.isometric.IsometricObject
    public int logicUpdate(int i) {
        int iLogicUpdate = super.logicUpdate(i);
        if (iLogicUpdate != 0) {
            return iLogicUpdate;
        }
        if (this.mState == 0 && !isAlive()) {
            return 1;
        }
        updateLogic(i);
        return 0;
    }

    @Override // com.dchoc.idead.characters.CharacterObject, com.dchoc.idead.isometric.IsometricObject
    public void remove() {
        super.remove();
        resetTargetCrop();
        setAlerted(false);
    }

    protected void resetTargetCrop() {
        if (this.mTargetCrop != null) {
            this.mTargetCrop.disableAttack();
            this.mTargetCrop = null;
        }
    }

    public void respawn() {
        changeState(6);
    }

    @Override // com.dchoc.idead.isometric.IsometricObject
    public void setAlerted(boolean z) {
        if (!z || this.mAlerted) {
            this.mScene.setUpdateAlertedObjects();
        } else {
            this.mScene.addAlertedZombie(this);
        }
        super.setAlerted(z);
    }

    public void setFollowing(boolean z) {
        this.mFollowing = z;
        if (this.mFollowing) {
            return;
        }
        changeState(0);
    }

    public void setFreezed(boolean z) {
        this.mFreezed = z;
        if (this.mFreezed) {
            changeState(0);
        }
    }

    public void setSpawnID(int i) {
        this.mSpawnID = i;
    }

    public void tryHitPlayer() {
        this.mTryHitPlayer = true;
        if (this.mState != 2) {
            attack();
        }
    }

    protected void updateLogic(int i) {
        if (this.mState != 0 || this.mFreezed) {
            return;
        }
        this.mLogicTimer += i;
        PlayerCharacter player = this.mScene.getPlayer();
        int iCalculateDistance = IsometricUtils.calculateDistance(this, player);
        ZombieItem zombieItem = (ZombieItem) this.mItem;
        this.mLogicTimer += i;
        if (!TutorialFlow.isCompleted()) {
            if (this.mLogicTimer > this.mNextAction) {
                attack();
                this.mLogicTimer = 0;
                this.mNextAction = Math.abs(ToolkitHelpers.getRandomInt(5000, 10000));
                return;
            }
            return;
        }
        if (this.mTryHitPlayer) {
            if (zombieItem.isZombieBoss()) {
                if (zombieItem.isZombieBoss() && iCalculateDistance <= 2) {
                    player.hit();
                }
            } else if (iCalculateDistance <= 1) {
                player.hit();
            }
            this.mLogicTimer = 0;
            this.mTryHitPlayer = false;
            return;
        }
        if (this.mFollowing) {
            if (iCalculateDistance > 1) {
                moveTo(player.getX(), player.getY());
                return;
            }
            if (this.mLogicTimer > this.mNextAction) {
                if (player.getState() == 0 || player.getState() == 1) {
                    turnTo(player.getX(), player.getY());
                    tryHitPlayer();
                }
                this.mLogicTimer = 0;
                this.mNextAction = Math.abs(ToolkitHelpers.getRandomInt(5000, 10000));
                return;
            }
            return;
        }
        if (zombieItem.isZombieBoss()) {
            if (this.mLogicTimer > this.mNextAction) {
                turnTo(player.getX(), player.getY());
                tryHitPlayer();
                this.mLogicTimer = 0;
                this.mNextAction = Math.abs(ToolkitHelpers.getRandomInt(5000, 10000));
                return;
            }
            return;
        }
        if (this.mTargetFence != null) {
            if (this.mLogicTimer > this.mNextAction && tryAttackFences()) {
                this.mLogicTimer = 0;
                this.mNextAction = Math.abs(ToolkitHelpers.getRandomInt(5000, 10000));
            }
        } else if (this.mTargetCrop != null && this.mLogicTimer > this.mNextAction) {
            if (this.mTargetCrop.isDestroyed()) {
                resetTargetCrop();
            } else {
                this.mTargetCrop.fix(true);
                attack();
                this.mLogicTimer = 0;
                this.mNextAction = Math.abs(ToolkitHelpers.getRandomInt(5000, 10000));
            }
        }
        if (this.mLogicTimer > this.mNextAction) {
            if (canMove()) {
                IsometricTile neighborTile = IsometricUtils.getNeighborTile(this.mItem, this.mTile != null ? this.mTile.getColumn() : 0, this.mTile != null ? this.mTile.getRow() : 0);
                if (neighborTile != null) {
                    moveTo(neighborTile.getX(), neighborTile.getY());
                }
            }
            this.mLogicTimer = 0;
            this.mNextAction = Math.abs(ToolkitHelpers.getRandomInt(2000, 5000));
        }
    }
}
