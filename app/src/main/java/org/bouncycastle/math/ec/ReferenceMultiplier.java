package org.bouncycastle.math.ec;

import java.math.BigInteger;

/* JADX INFO: loaded from: classes.dex */
class ReferenceMultiplier implements ECMultiplier {
    ReferenceMultiplier() {
    }

    @Override // org.bouncycastle.math.ec.ECMultiplier
    public ECPoint multiply(ECPoint eCPoint, BigInteger bigInteger, PreCompInfo preCompInfo) {
        ECPoint infinity = eCPoint.getCurve().getInfinity();
        int iBitLength = bigInteger.bitLength();
        ECPoint eCPointAdd = infinity;
        for (int i = 0; i < iBitLength; i++) {
            if (bigInteger.testBit(i)) {
                eCPointAdd = eCPointAdd.add(eCPoint);
            }
            eCPoint = eCPoint.twice();
        }
        return eCPointAdd;
    }
}
