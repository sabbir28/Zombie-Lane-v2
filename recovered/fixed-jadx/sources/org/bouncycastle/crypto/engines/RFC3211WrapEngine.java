package org.bouncycastle.crypto.engines;

import java.security.SecureRandom;
import org.bouncycastle.crypto.BlockCipher;
import org.bouncycastle.crypto.CipherParameters;
import org.bouncycastle.crypto.InvalidCipherTextException;
import org.bouncycastle.crypto.Wrapper;
import org.bouncycastle.crypto.modes.CBCBlockCipher;
import org.bouncycastle.crypto.params.ParametersWithIV;
import org.bouncycastle.crypto.params.ParametersWithRandom;

/* JADX INFO: loaded from: classes.dex */
public class RFC3211WrapEngine implements Wrapper {
    private CBCBlockCipher engine;
    private boolean forWrapping;
    private ParametersWithIV param;
    private SecureRandom rand;

    public RFC3211WrapEngine(BlockCipher blockCipher) {
        this.engine = new CBCBlockCipher(blockCipher);
    }

    @Override // org.bouncycastle.crypto.Wrapper
    public String getAlgorithmName() {
        return new StringBuffer().append(this.engine.getUnderlyingCipher().getAlgorithmName()).append("/RFC3211Wrap").toString();
    }

    @Override // org.bouncycastle.crypto.Wrapper
    public void init(boolean z, CipherParameters cipherParameters) {
        this.forWrapping = z;
        if (cipherParameters instanceof ParametersWithRandom) {
            ParametersWithRandom parametersWithRandom = (ParametersWithRandom) cipherParameters;
            this.rand = parametersWithRandom.getRandom();
            this.param = (ParametersWithIV) parametersWithRandom.getParameters();
        } else {
            if (z) {
                this.rand = new SecureRandom();
            }
            this.param = (ParametersWithIV) cipherParameters;
        }
    }

    @Override // org.bouncycastle.crypto.Wrapper
    public byte[] unwrap(byte[] bArr, int i, int i2) throws InvalidCipherTextException {
        if (this.forWrapping) {
            throw new IllegalStateException("not set for unwrapping");
        }
        int blockSize = this.engine.getBlockSize();
        if (i2 < blockSize * 2) {
            throw new InvalidCipherTextException("input too short");
        }
        byte[] bArr2 = new byte[i2];
        byte[] bArr3 = new byte[blockSize];
        System.arraycopy(bArr, i, bArr2, 0, i2);
        System.arraycopy(bArr, i, bArr3, 0, bArr3.length);
        this.engine.init(false, new ParametersWithIV(this.param.getParameters(), bArr3));
        for (int i3 = blockSize; i3 < bArr2.length; i3 += blockSize) {
            this.engine.processBlock(bArr2, i3, bArr2, i3);
        }
        System.arraycopy(bArr2, bArr2.length - bArr3.length, bArr3, 0, bArr3.length);
        this.engine.init(false, new ParametersWithIV(this.param.getParameters(), bArr3));
        this.engine.processBlock(bArr2, 0, bArr2, 0);
        this.engine.init(false, this.param);
        for (int i4 = 0; i4 < bArr2.length; i4 += blockSize) {
            this.engine.processBlock(bArr2, i4, bArr2, i4);
        }
        if ((bArr2[0] & 255) > bArr2.length - 4) {
            throw new InvalidCipherTextException("wrapped key corrupted");
        }
        byte[] bArr4 = new byte[bArr2[0] & 255];
        System.arraycopy(bArr2, 4, bArr4, 0, bArr2[0]);
        int i5 = 0;
        for (int i6 = 0; i6 != 3; i6++) {
            i5 |= ((byte) (bArr2[i6 + 1] ^ (-1))) ^ bArr4[i6];
        }
        if (i5 != 0) {
            throw new InvalidCipherTextException("wrapped key fails checksum");
        }
        return bArr4;
    }

    @Override // org.bouncycastle.crypto.Wrapper
    public byte[] wrap(byte[] bArr, int i, int i2) {
        if (!this.forWrapping) {
            throw new IllegalStateException("not set for wrapping");
        }
        this.engine.init(true, this.param);
        int blockSize = this.engine.getBlockSize();
        byte[] bArr2 = i2 + 4 < blockSize * 2 ? new byte[blockSize * 2] : new byte[(i2 + 4) % blockSize == 0 ? i2 + 4 : (((i2 + 4) / blockSize) + 1) * blockSize];
        bArr2[0] = (byte) i2;
        bArr2[1] = (byte) (bArr[i] ^ (-1));
        bArr2[2] = (byte) (bArr[i + 1] ^ (-1));
        bArr2[3] = (byte) (bArr[i + 2] ^ (-1));
        System.arraycopy(bArr, i, bArr2, 4, i2);
        for (int i3 = i2 + 4; i3 < bArr2.length; i3++) {
            bArr2[i3] = (byte) this.rand.nextInt();
        }
        for (int i4 = 0; i4 < bArr2.length; i4 += blockSize) {
            this.engine.processBlock(bArr2, i4, bArr2, i4);
        }
        for (int i5 = 0; i5 < bArr2.length; i5 += blockSize) {
            this.engine.processBlock(bArr2, i5, bArr2, i5);
        }
        return bArr2;
    }
}
