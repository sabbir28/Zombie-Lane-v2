package com.dchoc.idead.animation;

import com.dchoc.idead.GameEngineUtils;
import com.dchoc.idead.characters.NeighborCharacter;
import com.dchoc.idead.characters.PlayerCharacter;
import com.dchoc.idead.isometric.IsometricObject;
import com.dchoc.idead.items.AvatarItem;
import com.dchoc.idead.items.Item;
import com.dchoc.idead.items.ItemManager;
import com.dchoc.idead.items.PlayerItem;
import com.dchoc.idead.items.WeaponItem;
import com.dchoc.idead.player.AvatarDescription;
import com.dchoc.opengl.OGL;
import com.dchoc.spriteobject.SpriteObject;
import com.dchoc.toolkit.ToolkitHelpers;
import java.util.Vector;

/**
 * Manages player character animations, equipped apparel/items rendering order,
 * weapon swing/sound synchronization, and animation frame tracking.
 */
public class PlayerAnimations extends CharacterAnimations {
    private int mCurrentWeaponFrame;
    private int mGender;
    private Vector mItems;
    private WeaponItem mWeapon;

    public PlayerAnimations(int initialAnimation) {
        super(initialAnimation);
        this.mItems = new Vector(13);
    }

    /**
     * Draws the player's equipped weapon during attacks and handles weapon sound effects
     * and collision/action marks based on animation frames.
     */
    private void drawWeapon(float posX, float posY, WeaponItem weaponItem, int elapsedTime) {
        boolean shouldPlaySound;
        boolean shouldClearMarks;
        PlayerCharacter playerCharacter = (PlayerCharacter) this.mObject;

        // Render base weapon item
        drawItem(posX, posY, weaponItem, elapsedTime);

        SpriteObject[] weaponAnimations = weaponItem.getAnimations();
        if (weaponAnimations == null) {
            return;
        }

        if (playerCharacter.isAttacking()) {
            int baseAnimationIndex = this.mAnimation;
            // Handle gender-specific animation layout offsets (e.g. gender 1922 uses the second half of animations)
            int targetAnimationIndex = playerCharacter.getAvatar().getGender() == 1922
                    ? (weaponAnimations.length >> 1) + baseAnimationIndex
                    : baseAnimationIndex;

            if (isValidAnimation(targetAnimationIndex, weaponAnimations)) {
                SpriteObject currentWeaponAnim = weaponAnimations[targetAnimationIndex];
                int currentFrameIndex = currentWeaponAnim.getCurrentFrameIndex();

                if (this.mCurrentWeaponFrame != currentFrameIndex) {
                    // Collision box 11 triggers weapon audio effect
                    if (currentWeaponAnim.getCollisionBox(11) != null) {
                        weaponItem.playWeaponSound();
                        shouldPlaySound = false;
                    } else {
                        shouldPlaySound = true;
                    }

                    // Collision box 10 triggers action mark
                    if (currentWeaponAnim.getCollisionBox(10) != null) {
                        this.mAnimationMarks[1] = true;
                        shouldClearMarks = false;
                    } else {
                        shouldClearMarks = shouldPlaySound;
                    }

                    if (shouldClearMarks) {
                        clearMarks();
                    }
                } else {
                    clearMarks();
                }
                this.mCurrentWeaponFrame = currentFrameIndex;
            }
        }
    }

    /**
     * Loads animations for all items equipped on the player avatar.
     */
    private void loadItems() {
        PlayerCharacter playerCharacter = (PlayerCharacter) this.mObject;
        AvatarDescription avatar = playerCharacter.getAvatar();
        Vector avatarItems = avatar.getItems();

        this.mItems.removeAllElements();
        for (int itemIndex = 0; itemIndex < avatarItems.size(); itemIndex++) {
            Item item = (Item) avatarItems.elementAt(itemIndex);
            item.loadAnimations();
            this.mItems.addElement(item);
        }

        this.mWeapon = playerCharacter.isAttacking() ? playerCharacter.getAttackWeapon() : avatar.getWeapon();
        if (this.mWeapon != null) {
            this.mWeapon.loadAnimations();
        }
    }

    /**
     * Unloads animations for all equipped items and weapons.
     */
    private void unloadItems() {
        if (this.mWeapon != null) {
            this.mWeapon.unloadAnimations();
        }
        for (int itemIndex = 0; itemIndex < this.mItems.size(); itemIndex++) {
            ((Item) this.mItems.elementAt(itemIndex)).unloadAnimations();
        }
    }

    /**
     * Synchronizes cached items with the current avatar description (handling newly equipped or unequipped items).
     */
    private void updateItems() {
        PlayerCharacter playerCharacter = (PlayerCharacter) this.mObject;
        AvatarDescription avatar = playerCharacter.getAvatar();
        Vector avatarItems = avatar.getItems();

        // Remove cached items no longer equipped
        int index = 0;
        while (index < this.mItems.size()) {
            Item cachedItem = (Item) this.mItems.elementAt(index);
            if (!avatarItems.contains(cachedItem)) {
                cachedItem.unloadAnimations();
                ToolkitHelpers.fastRemove(index, this.mItems);
                // Do not increment index since fastRemove swaps the last element into this position
            } else {
                index++;
            }
        }

        // Add newly equipped items
        for (int itemIndex = 0; itemIndex < avatarItems.size(); itemIndex++) {
            Item newItem = (Item) avatarItems.elementAt(itemIndex);
            if (!this.mItems.contains(newItem)) {
                newItem.loadAnimations();
                this.mItems.addElement(newItem);
            }
        }

        // Update active weapon reference
        WeaponItem currentAttackWeapon = playerCharacter.isAttacking() ? playerCharacter.getAttackWeapon() : avatar.getWeapon();
        if (this.mWeapon != currentAttackWeapon) {
            if (this.mWeapon != null) {
                this.mWeapon.unloadAnimations();
            }
            if (currentAttackWeapon != null) {
                currentAttackWeapon.loadAnimations();
            }
            this.mWeapon = currentAttackWeapon;
        }
    }

    @Override // com.dchoc.idead.animation.CharacterAnimations, com.dchoc.idead.animation.Animations
    public void changeAnimation(int animationIndex, boolean looping) {
        super.changeAnimation(animationIndex, looping);
        this.mCurrentWeaponFrame = 0;
    }

    @Override // com.dchoc.idead.animation.CharacterAnimations, com.dchoc.idead.animation.Animations
    public void doDraw(float posX, float posY) {
        PlayerCharacter playerCharacter = (PlayerCharacter) this.mObject;
        PlayerItem playerItem = (PlayerItem) this.mObject.getItem();
        AvatarDescription avatar = playerCharacter.getAvatar();

        // Ensure player item matches avatar gender
        if (playerItem.getGender() != avatar.getGender()) {
            playerItem = ItemManager.getPlayer(avatar.getGender());
            loadAnimations(playerItem);
            this.mObject.setItem(playerItem);
        }

        updateItems();
        int elapsedTime = getElapsedTime();
        AvatarItem specialItem = avatar.getItem(2123);
        int flipDirection = (this.mDirection == 3) ? 1 : 0;

        // Render avatar layers according to defined drawing order
        for (int orderIndex = 0; orderIndex < AvatarItem.DRAWING_ORDER.length; orderIndex++) {
            int drawingOrderType = AvatarItem.DRAWING_ORDER[orderIndex];

            if (2122 == drawingOrderType) {
                if (specialItem != null && specialItem.getColorModification() != -8355712) {
                    OGL.pushParameters();
                    OGL.setColorModification(specialItem.getColorModification());
                    applyFriendAlphaIfNeeded();
                }

                if (isValidAnimation(this.mAnimation, this.mAnimations)) {
                    this.mAnimations[this.mAnimation].draw(posX, posY, flipDirection);
                }

                if (specialItem != null && specialItem.getColorModification() != -8355712) {
                    applyFriendAlphaIfNeeded();
                    OGL.popParameters();
                }
            } else if (2121 == drawingOrderType) {
                if (specialItem != null && specialItem.getColorModification() != -8355712) {
                    OGL.pushParameters();
                    OGL.setColorModification(specialItem.getColorModification());
                    applyFriendAlphaIfNeeded();
                }

                SpriteObject[] torsoAnimations = playerItem.getTorsoAnimations();
                if (isValidAnimation(this.mAnimation, torsoAnimations)) {
                    torsoAnimations[this.mAnimation].setElapsedTime(elapsedTime);
                    torsoAnimations[this.mAnimation].draw(posX, posY, flipDirection);
                }

                if (specialItem != null && specialItem.getColorModification() != -8355712) {
                    applyFriendAlphaIfNeeded();
                    OGL.popParameters();
                }
            }

            AvatarItem avatarItem = avatar.getItem(drawingOrderType);
            if (avatarItem != null && avatarItem.getGender() == avatar.getGender()) {
                drawItem(posX, posY, avatarItem, elapsedTime);
            }
        }

        if (avatar.getGender() == 43) {
            return;
        }

        // Render fallback or active weapon
        if ((playerCharacter.getState() == 5 || playerCharacter.getState() == 7) && (this.mWeapon == null || this.mWeapon.getID() != 49)) {
            WeaponItem fallbackWeapon = ItemManager.getWeapon(49);
            fallbackWeapon.loadAnimations();
            drawWeapon(posX, posY, fallbackWeapon, elapsedTime);
        }

        if (this.mWeapon != null) {
            drawWeapon(posX, posY, this.mWeapon, elapsedTime);
        }
    }

    /**
     * Renders a generic item or apparel piece with color modification and alpha blending support.
     */
    protected void drawItem(float posX, float posY, Item item, int elapsedTime) {
        SpriteObject[] itemAnimations = item.getAnimations();
        if (itemAnimations == null) {
            return;
        }

        int targetAnimationIndex = this.mAnimation;
        int colorModification = -8355712; // Default no-modification color

        int itemType = item.getType();
        if (itemType == 1911) {
            targetAnimationIndex = this.mAnimation;
            colorModification = ((AvatarItem) item).getColorModification();
        } else if (itemType == 1907) {
            PlayerCharacter playerCharacter = (PlayerCharacter) this.mObject;
            AvatarDescription avatar = playerCharacter.getAvatar();
            int animationIndex = (playerCharacter.getState() == 13) ? getAnimationIndex(3) : this.mAnimation;

            if (avatar.getGender() == 1922) {
                targetAnimationIndex = (itemAnimations.length >> 1) + animationIndex;
            } else {
                targetAnimationIndex = animationIndex;
            }
        }

        int flipDirection = (this.mDirection == 3) ? 1 : 0;

        if (isValidAnimation(targetAnimationIndex, itemAnimations)) {
            SpriteObject spriteAnim = itemAnimations[targetAnimationIndex];
            spriteAnim.setElapsedTime(elapsedTime);

            boolean applyColorMod = (colorModification != -8355712);
            if (applyColorMod) {
                OGL.pushParameters();
                OGL.setColorModification(colorModification);
                applyFriendAlphaIfNeeded();
            }

            spriteAnim.draw(posX, posY, flipDirection);

            if (applyColorMod) {
                applyFriendAlphaIfNeeded();
                OGL.popParameters();
            }
        }
    }

    private void applyFriendAlphaIfNeeded() {
        if ((this.mObject instanceof NeighborCharacter) &&
                !GameEngineUtils.isAtNeigborsPlace() &&
                ((NeighborCharacter) this.mObject).getProfile().isWifiFriend()) {
            OGL.setAlpha(0.4f);
        }
    }

    @Override // com.dchoc.idead.animation.CharacterAnimations, com.dchoc.idead.animation.Animations
    public void init(IsometricObject isometricObject) {
        super.init(isometricObject);
        loadItems();
        this.mCurrentWeaponFrame = 0;
    }

    @Override // com.dchoc.idead.animation.Animations
    public void remove() {
        super.remove();
        unloadItems();
    }
}
