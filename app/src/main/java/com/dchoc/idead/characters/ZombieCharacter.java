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

/**
 * Represents a Zombie character in the isometric scene, handling AI states,
 * movement, player aggro, crop/fence attacks, and combat hits.
 */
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
        boolean isNeighborValid = !(gameEngine.isVisitingNeighbor() && gameEngine.getNeighbor().getType() == 2514);
        return isNeighborValid && !isZombieBoss() && !this.mFreezed;
    }

    private boolean canMove() {
        GameEngine gameEngine = GameEngine.getInstance();
        boolean isNeighborValid = !(gameEngine.isVisitingNeighbor() && gameEngine.getNeighbor().getType() == 2514);
        return isNeighborValid && !isZombieBoss() && !this.mFreezed;
    }

    private boolean tryAttackCrops(boolean applyChance) {
        if (this.mTile != null) {
            int column = this.mTile.getColumn();
            int row = this.mTile.getRow();
            for (int i = -1; i < 1; i++) {
                for (int j = -1; j < 1; j++) {
                    IsometricTile tile = this.mScene.getTile(column + i, row + j);
                    if (tile != null && tile.hasCrop()) {
                        FarmingObject crop = tile.getCrop();
                        if (!crop.isDestroyed() && ((FarmingItem) crop.getItem()).canWither() &&
                            (!applyChance || ToolkitHelpers.getRandomInt(0, 100) < 40)) {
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
                for (int j = -1; j < 1; j++) {
                    IsometricTile tile = this.mScene.getTile(column + i, row + j);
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

    @Override // com.dchoc.idead.characters.CharacterObject
    protected void changeState(int newState) {
        if (this.mState == newState && newState != 0) {
            return;
        }
        int animationId;
        if (this.mState == 1) {
            resetSpeed();
        }
        switch (newState) {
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
                        animationId = 7;
                    } else {
                        int damageType = this.mHitWeapon.getDamageType();
                        if (damageType == 2110) {
                            animationId = 8;
                        } else if (damageType == 2108) {
                            animationId = 9;
                        } else if (damageType == 2112) {
                            animationId = 10;
                        } else {
                            animationId = 7;
                        }
                    }
                    this.mAnimations.changeAnimation(((ZombieAnimations) this.mAnimations).hasAnimation(animationId) ? animationId : 7, false);
                    if (this.mAlerted) {
                        this.mAlerted = false;
                        this.mScene.setUpdateAlertedObjects();
                    }
                } else {
                    if (this.mHitWeapon == null) {
                        animationId = 3;
                    } else {
                        int damageType = this.mHitWeapon.getDamageType();
                        if (damageType == 2110) {
                            animationId = 4;
                        } else if (damageType == 2108) {
                            animationId = 5;
                        } else if (damageType == 2112) {
                            animationId = 6;
                        } else {
                            animationId = 3;
                        }
                    }
                    this.mAnimations.changeAnimation(((ZombieAnimations) this.mAnimations).hasAnimation(animationId) ? animationId : 3, false);
                }
                break;
            case 6:
                this.mAnimations.changeAnimation(11, false);
                break;
        }
        this.mState = newState;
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
    public void eventRecieved(int eventId) {
        super.eventRecieved(eventId);
        ZombieItem zombieItem = (ZombieItem) this.mItem;
        switch (eventId) {
            case 4:
                if (isFollowing()) {
                    setAlerted(false);
                    setFollowing(false);
                    tryAttackFences();
                }
                break;
            case 6:
                int distanceToPlayer = IsometricUtils.calculateDistance(this, this.mScene.getPlayer());
                if (!isZombieBoss() && isAlerted() && distanceToPlayer >= 8) {
                    setAlerted(false);
                    if (isFollowing()) {
                        setFollowing(false);
                    }
                    break;
                } else if (!isZombieBoss() && isFollowing()) {
                    PlayerCharacter player = this.mScene.getPlayer();
                    if (distanceToPlayer <= 1) {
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
                } else if (!isZombieBoss() && distanceToPlayer <= 3) {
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

    public void init(float x, float y, ZombieItem zombieItem) {
        super.init(x, y, zombieItem, Tuner.getZombieSpeed(), zombieItem.getMaxHealth());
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
    public int logicUpdate(int elapsedTime) {
        int baseLogicUpdate = super.logicUpdate(elapsedTime);
        if (baseLogicUpdate != 0) {
            return baseLogicUpdate;
        }
        if (this.mState == 0 && !isAlive()) {
            return 1;
        }
        updateLogic(elapsedTime);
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
    public void setAlerted(boolean alertState) {
        if (!alertState || this.mAlerted) {
            this.mScene.setUpdateAlertedObjects();
        } else {
            this.mScene.addAlertedZombie(this);
        }
        super.setAlerted(alertState);
    }

    public void setFollowing(boolean followingState) {
        this.mFollowing = followingState;
        if (this.mFollowing) {
            return;
        }
        changeState(0);
    }

    public void setFreezed(boolean frozenState) {
        this.mFreezed = frozenState;
        if (this.mFreezed) {
            changeState(0);
        }
    }

    public void setSpawnID(int spawnID) {
        this.mSpawnID = spawnID;
    }

    public void tryHitPlayer() {
        this.mTryHitPlayer = true;
        if (this.mState != 2) {
            attack();
        }
    }

    protected void updateLogic(int elapsedTime) {
        if (this.mState != 0 || this.mFreezed) {
            return;
        }

        // Single correct increment of logic timer (fixed duplicate increment bug)
        this.mLogicTimer += elapsedTime;

        PlayerCharacter player = this.mScene.getPlayer();
        int distanceToPlayer = IsometricUtils.calculateDistance(this, player);
        ZombieItem zombieItem = (ZombieItem) this.mItem;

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
                if (distanceToPlayer <= 2) {
                    player.hit();
                }
            } else if (distanceToPlayer <= 1) {
                player.hit();
            }
            this.mLogicTimer = 0;
            this.mTryHitPlayer = false;
            return;
        }

        if (this.mFollowing) {
            if (distanceToPlayer > 1) {
                if (this.mState == 0) {
                    moveTo(player.getX(), player.getY());
                }
                return;
            }
            if (this.mLogicTimer > this.mNextAction) {
                turnTo(player.getX(), player.getY());
                tryHitPlayer();
                this.mLogicTimer = 0;
                this.mNextAction = Math.abs(ToolkitHelpers.getRandomInt(1500, 3000));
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
