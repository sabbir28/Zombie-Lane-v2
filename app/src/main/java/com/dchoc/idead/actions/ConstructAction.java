package com.dchoc.idead.actions;

import com.dchoc.DCiDead;
import com.dchoc.R;
import com.dchoc.amagicbox.Constants;
import com.dchoc.idead.GameEngine;
import com.dchoc.idead.characters.PlayerCharacter;
import com.dchoc.idead.isometric.IsometricObject;
import com.dchoc.idead.items.ConstructionItem;
import com.dchoc.idead.items.Item;
import com.dchoc.idead.missions.MissionManager;
import com.dchoc.idead.objects.ConstructionObject;
import com.dchoc.idead.player.PlayerProfile;
import com.dchoc.idead.tracking.CRMEvents;
import com.dchoc.idead.tutorial.TutorialFlow;
import com.dchoc.iphonewrappers.iWrapper;
import com.dchoc.toolkit.Toolkit;
import com.flurry.android.FlurryAgent;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public class ConstructAction extends Action {
    public static final int STATE_COMPLETED = 2;
    public static final int STATE_CONSTRUCT = 0;
    public static final int STATE_CONSTRUCTED = 1;
    private ConstructionObject mConstruction;
    private int mState;

    public ConstructAction() {
        super(3);
    }

    @Override // com.dchoc.idead.actions.Action
    protected void addReward(float f, float f2, Item item) {
        if (item == null || item.getType() != 147) {
            return;
        }
        ConstructionItem constructionItem = (ConstructionItem) item;
        if (constructionItem.getClickRewardXp() > 0) {
            this.mScene.getLootRewards().addXp(f, f2, constructionItem.getClickRewardXp());
        }
    }

    @Override // com.dchoc.idead.actions.Action
    public void cancel() {
        closeTooltip();
        this.mConstruction.setHighlighted(false);
        if (this.mStarted) {
            this.mActor.stop();
        }
    }

    public void changeState(int i) {
        switch (i) {
            case 0:
                this.mActor.turnTo(this.mConstruction.getX(), this.mConstruction.getY());
                this.mActor.repair();
                break;
            case 2:
                if (!hasMoreActions(this.mConstruction)) {
                    this.mConstruction.setHighlighted(false);
                }
                break;
        }
        this.mState = i;
    }

    @Override // com.dchoc.idead.actions.Action
    public boolean consumeCost(int i) {
        if (this.mActor.isNeighbor()) {
            return false;
        }
        ConstructionItem constructionItem = (ConstructionItem) this.mConstruction.getItem();
        if (constructionItem.getStonePerClick() > PlayerProfile.getStone()) {
            stop(Toolkit.getText(1705));
            iWrapper.playSoundFx(R.raw.sound_file_50);
            return false;
        }
        if (constructionItem.getCoinsPerClick() > PlayerProfile.getCoins()) {
            stop(Toolkit.getText(1706));
            iWrapper.playSoundFx(R.raw.sound_file_50);
            return false;
        }
        setFlurryParam("Build Object");
        if (!super.consumeCost(i)) {
            return false;
        }
        if (constructionItem.getStonePerClick() > 0) {
            PlayerProfile.removeStone(constructionItem.getStonePerClick());
        }
        if (constructionItem.getCoinsPerClick() > 0) {
            PlayerProfile.removeCoins(constructionItem.getCoinsPerClick());
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            linkedHashMap.clear();
            linkedHashMap.put("Build Object - " + constructionItem.getCoinsPerClick() + " Coins", "Level - " + PlayerProfile.getLevel());
            FlurryAgent.logEvent("Spend Coins", linkedHashMap);
            LinkedHashMap linkedHashMap2 = new LinkedHashMap();
            linkedHashMap2.put(Constants.EventParameter.PRODUCT, CRMEvents.COINS);
            linkedHashMap2.put(Constants.EventParameter.GAME_CURRENCY_DELTA, "" + constructionItem.getCoinsPerClick());
            linkedHashMap2.put(Constants.EventParameter.GAME_CURRENCY_BALANCE, "" + PlayerProfile.getCoins());
            linkedHashMap2.put(Constants.EventParameter.USER_ACTION, Constants.UserAction.CONFIRMED.getId());
            linkedHashMap2.put(Constants.EventParameter.PARAM_1, "Level:" + PlayerProfile.getLevel());
            DCiDead.aMBInstance.trackEvent(Constants.EventGroup.ECONOMY.getId(), Constants.EventType.SPEND_GC.getId(), linkedHashMap2);
        }
        getEvent().setParams(25, constructionItem.getID(), -1);
        return true;
    }

    @Override // com.dchoc.idead.actions.Action
    public void init(PlayerCharacter playerCharacter, IsometricObject isometricObject) {
        super.init(playerCharacter, isometricObject);
        this.mConstruction = (ConstructionObject) isometricObject;
    }

    @Override // com.dchoc.idead.actions.Action
    public boolean isCompleted() {
        return this.mState == 2;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // com.dchoc.idead.actions.Action
    public int logicUpdate(int i) {
        super.logicUpdate(i);
        switch (this.mState) {
            case 0:
                if (this.mActor.getState() == 0) {
                    changeState(1);
                }
                return 0;
            case 1:
                this.mConstruction.increaseClicks(1);
                if (!hasMoreActions(this.mConstruction)) {
                    this.mConstruction.setHighlighted(false);
                }
                updateCounters();
                addReward(this.mConstruction.getScreenX(), this.mConstruction.getScreenY(), this.mConstruction.getItem());
                changeState(2);
                return 0;
            default:
                return 0;
        }
    }

    @Override // com.dchoc.idead.actions.Action
    public void prepare() {
        super.prepare();
        this.mConstruction.setHighlighted(true);
    }

    @Override // com.dchoc.idead.actions.Action
    public void start() {
        super.start();
        if (!TutorialFlow.isCompleted()) {
            stop(Toolkit.getText(1711));
            return;
        }
        if (this.mConstruction == null || this.mConstruction.getState() >= 1) {
            stop(Toolkit.getText(1711));
            return;
        }
        ConstructionItem constructionItem = (ConstructionItem) this.mConstruction.getItem();
        if (constructionItem.isLockedByLevel() || constructionItem.isLockedByMission()) {
            stop(Toolkit.getText(1711));
            return;
        }
        if (this.mConstruction.isAlerted()) {
            stop(Toolkit.getText(1710));
        } else if (GameEngine.getInstance().isVisitingNeighbor()) {
            stop(Toolkit.getText(1711));
        } else if (consumeCost(1)) {
            changeState(0);
        }
    }

    @Override // com.dchoc.idead.actions.Action
    public void stop(String str) {
        super.stop(str);
        changeState(2);
    }

    protected void updateCounters() {
        if (this.mActor.isNeighbor()) {
            return;
        }
        MissionManager.updateCounter(2493, ((ConstructionItem) this.mConstruction.getItem()).getID(), 1);
        MissionManager.updateCounter(2493, 80, 1);
    }
}
