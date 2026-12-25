package com.dchoc.idead.player;

import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.ResourceIDs;
import com.dchoc.toolkit.Toolkit;

/* JADX INFO: loaded from: classes.dex */
public class VisitingRewards {
    private int mRewardCoins;
    private int mRewardDuctTape;
    private int mRewardEnergy;
    private int mRewardXp;

    public VisitingRewards() {
        DChocByteArray resourceByteArray = Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_VISITNEIGHBORREWARDS);
        try {
            resourceByteArray.readInt();
            int i = resourceByteArray.readInt();
            if (i > 0) {
                this.mRewardXp = i;
            }
            int i2 = resourceByteArray.readInt();
            if (i2 > 0) {
                this.mRewardCoins = i2;
            }
            if (resourceByteArray.readInt() > 0) {
                this.mRewardEnergy = 1;
            }
            if (resourceByteArray.readInt() > 0) {
                this.mRewardDuctTape = 1;
            }
        } catch (Exception e) {
        }
    }

    public int addRewards() {
        return this.mRewardDuctTape;
    }

    public int getCoinReward() {
        return this.mRewardCoins;
    }

    public int getDuctTapeReward() {
        return this.mRewardDuctTape;
    }

    public int getEnergyReward() {
        return this.mRewardEnergy;
    }

    public int getXpReward() {
        return this.mRewardXp;
    }
}
