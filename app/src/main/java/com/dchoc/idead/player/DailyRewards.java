package com.dchoc.idead.player;

import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.ResourceIDs;
import com.dchoc.toolkit.Toolkit;
import com.dchoc.toolkit.ToolkitHelpers;

/* JADX INFO: loaded from: classes.dex */
public class DailyRewards {
    public static final int NUMBER_OF_DAYS = 5;
    public int[] mRewardAmounts = new int[5];
    public int[] mRewardTypes = new int[5];

    public DailyRewards() {
        DChocByteArray resourceByteArray = Toolkit.getResourceByteArray(ResourceIDs.RID_CSV_BINARY_DAILYREWARDS);
        while (true) {
            try {
                int day = resourceByteArray.readInt();
                int rewardType = resourceByteArray.readInt();
                int[][] valueList = ToolkitHelpers.readValueList(resourceByteArray);
                int rewardAmount = resourceByteArray.readInt();
                if (day > 0 && day <= 5) {
                    if (rewardType == 145) {
                        int randomIndex = ToolkitHelpers.getRandomInt(0, valueList.length - 1);
                        this.mRewardTypes[day - 1] = valueList[randomIndex][0];
                        this.mRewardAmounts[day - 1] = valueList[randomIndex][1];
                    } else {
                        this.mRewardTypes[day - 1] = rewardType;
                        this.mRewardAmounts[day - 1] = rewardAmount;
                    }
                }
            } catch (Exception e) {
                return;
            }
        }
    }

    public int getRewardAmount(int dayIndex) {
        return this.mRewardAmounts[dayIndex];
    }

    public int getRewardType(int dayIndex) {
        return this.mRewardTypes[dayIndex];
    }
}
