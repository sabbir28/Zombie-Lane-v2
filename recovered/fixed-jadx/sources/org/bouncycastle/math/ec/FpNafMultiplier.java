package org.bouncycastle.math.ec;

import java.math.BigInteger;

/* JADX INFO: loaded from: classes.dex */
class FpNafMultiplier implements ECMultiplier {
    FpNafMultiplier() {
    }

    @Override // org.bouncycastle.math.ec.ECMultiplier
    public ECPoint multiply(ECPoint eCPoint, BigInteger bigInteger, PreCompInfo preCompInfo) {
        BigInteger bigIntegerMultiply = bigInteger.multiply(BigInteger.valueOf(3L));
        ECPoint eCPointNegate = eCPoint.negate();
        ECPoint eCPointAdd = eCPoint;
        for (int iBitLength = bigIntegerMultiply.bitLength() - 2; iBitLength > 0; iBitLength--) {
            ECPoint eCPointTwice = eCPointAdd.twice();
            boolean zTestBit = bigIntegerMultiply.testBit(iBitLength);
            eCPointAdd = zTestBit != bigInteger.testBit(iBitLength) ? eCPointTwice.add(zTestBit ? eCPoint : eCPointNegate) : eCPointTwice;
        }
        return eCPointAdd;
    }
}
