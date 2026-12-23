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
                int i = resourceByteArray.readInt();
                int i2 = resourceByteArray.readInt();
                int[][] valueList = ToolkitHelpers.readValueList(resourceByteArray);
                int i3 = resourceByteArray.readInt();
                if (i > 0 && i <= 5) {
                    if (i2 == 145) {
                        int randomInt = ToolkitHelpers.getRandomInt(0, valueList.length - 1);
                        this.mRewardTypes[i - 1] = valueList[randomInt][0];
                        this.mRewardAmounts[i - 1] = valueList[randomInt][1];
                    } else {
                        this.mRewardTypes[i - 1] = i2;
                        this.mRewardAmounts[i - 1] = i3;
                    }
                }
            } catch (Exception e) {
                return;
            }
        }
    }

    public int getRewardAmount(int i) {
        return this.mRewardAmounts[i];
    }

    public int getRewardType(int i) {
        return this.mRewardTypes[i];
    }
}
