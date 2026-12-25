package com.dchoc.windows;

import com.dchoc.DCiDead;
import com.dchoc.hud.HUDAutoTextField;
import com.dchoc.hud.HUDButton;
import com.dchoc.hud.HUDRewardsPanel;
import com.dchoc.hud.RoundRectangle;
import com.dchoc.idead.animation.AnimationsManager;
import com.dchoc.spriteobject.SpriteObject;
import com.dchoc.toolkit.ResourceIDs;
import com.dchoc.toolkit.Toolkit;

/* JADX INFO: loaded from: classes.dex */
public final class WindowVisitNeighbor extends Window {
    protected static final int COLLISION_ID_BACKGROUND_RECTANGLE = 7;
    protected static final int COLLISION_ID_BUTTON = 6;
    protected static final int COLLISION_ID_HEADER = 5;
    protected static final int COLLISION_ID_REWARDS = 12;
    protected static final int COLLISION_ID_REWARDS_TEXT = 2;
    private static final int[] ICON_ANIM = {ResourceIDs.ANM_COLLECTABLES_XP, ResourceIDs.ANM_COLLECTIBLES_COINS, ResourceIDs.ANM_COLLECTABLES_ENERGY, ResourceIDs.ANM_ICONS_BUILDING_DUCT_TAPE};
    private HUDButton mButtonOk;
    private RoundRectangle mRectangleBG;
    private HUDRewardsPanel mRewardIconsPanel;
    private HUDAutoTextField mRewardsText;
    private HUDAutoTextField mTitleText;

    public WindowVisitNeighbor() {
        this.mBackground = AnimationsManager.loadShared(ResourceIDs.ANM_WOOD_03);
        this.mCollisions = AnimationsManager.loadShared(ResourceIDs.ANM_MENU_VISIT_NEIGHBOR_COLLISIONS);
        initCollisions();
        this.mRectangleBG = new RoundRectangle(0);
        this.mRectangleBG.setSizes(getCollisionBox(7));
        this.mTitleText = new HUDAutoTextField(getCollisionBox(5));
        this.mTitleText.setText(Toolkit.getText(1716), DCiDead.getFont(5));
        this.mTitleText.setCentered(true, true);
        this.mRewardsText = new HUDAutoTextField(getCollisionBox(2));
        this.mRewardsText.setCentered(true, true);
        SpriteObject[] spriteObjectArr = new SpriteObject[ICON_ANIM.length];
        for (int i = 0; i < spriteObjectArr.length; i++) {
            spriteObjectArr[i] = AnimationsManager.loadShared(ICON_ANIM[i]);
        }
        spriteObjectArr[1].setAnimationFrame(3);
        this.mRewardIconsPanel = new HUDRewardsPanel(getCollisionBox(12), spriteObjectArr, DCiDead.getFont(3));
        this.mButtonOk = new HUDButton(HUDButton.BUTTON_WINDOW_MISSION_COMPLETE_CLOSE, this.mCollisions.getCollisionBox(6), 2);
        this.mButtonOk.setText(54);
        this.mObjects.addObject(this.mTitleText);
        this.mObjects.addObject(this.mRectangleBG);
        this.mObjects.addObject(this.mRewardsText);
        this.mObjects.addObject(this.mRewardIconsPanel);
        this.mObjects.addObject(this.mButtonOk);
    }

    @Override // com.dchoc.windows.Window, com.dchoc.hud.HUDObject
    public void draw() {
        super.draw();
    }

    public void setNeighborName(String str) {
        this.mRewardsText.setText(Toolkit.replaceParameters(Toolkit.getText(1719), new String[]{str}), DCiDead.getFont(4));
    }

    public void setRewards(int i, int i2, int i3, int i4) {
        this.mRewardIconsPanel.startAddingIcons();
        if (i > 0) {
            this.mRewardIconsPanel.addIcon(0, "+" + i + " " + Toolkit.getText(1667));
        }
        if (i2 > 0) {
            this.mRewardIconsPanel.addIcon(1, "+" + i2 + " " + Toolkit.getText(1666));
        }
        if (i3 > 0) {
            this.mRewardIconsPanel.addIcon(2, "+" + i3 + " " + Toolkit.getText(1668));
        }
        if (i4 > 0) {
            this.mRewardIconsPanel.addIcon(3, "+" + i4 + " " + Toolkit.getText(413));
        }
        this.mRewardIconsPanel.endAddingIcons();
    }
}
