package org.bouncycastle.crypto.engines;

import java.math.BigInteger;
import org.bouncycastle.crypto.BasicAgreement;
import org.bouncycastle.crypto.BufferedBlockCipher;
import org.bouncycastle.crypto.CipherParameters;
import org.bouncycastle.crypto.DerivationFunction;
import org.bouncycastle.crypto.InvalidCipherTextException;
import org.bouncycastle.crypto.Mac;
import org.bouncycastle.crypto.params.IESParameters;
import org.bouncycastle.crypto.params.IESWithCipherParameters;
import org.bouncycastle.crypto.params.KDFParameters;
import org.bouncycastle.crypto.params.KeyParameter;

/* JADX INFO: loaded from: classes.dex */
public class IESEngine {
    BasicAgreement agree;
    BufferedBlockCipher cipher;
    boolean forEncryption;
    DerivationFunction kdf;
    Mac mac;
    byte[] macBuf;
    IESParameters param;
    CipherParameters privParam;
    CipherParameters pubParam;

    public IESEngine(BasicAgreement basicAgreement, DerivationFunction derivationFunction, Mac mac) {
        this.agree = basicAgreement;
        this.kdf = derivationFunction;
        this.mac = mac;
        this.macBuf = new byte[mac.getMacSize()];
        this.cipher = null;
    }

    public IESEngine(BasicAgreement basicAgreement, DerivationFunction derivationFunction, Mac mac, BufferedBlockCipher bufferedBlockCipher) {
        this.agree = basicAgreement;
        this.kdf = derivationFunction;
        this.mac = mac;
        this.macBuf = new byte[mac.getMacSize()];
        this.cipher = bufferedBlockCipher;
    }

    private byte[] decryptBlock(byte[] bArr, int i, int i2, byte[] bArr2) throws InvalidCipherTextException {
        byte[] bArr3;
        KeyParameter keyParameter;
        KDFParameters kDFParameters = new KDFParameters(bArr2, this.param.getDerivationV());
        int macKeySize = this.param.getMacKeySize();
        this.kdf.init(kDFParameters);
        int macSize = i2 - this.mac.getMacSize();
        if (this.cipher == null) {
            byte[] bArrGenerateKdfBytes = generateKdfBytes(kDFParameters, (macKeySize / 8) + macSize);
            bArr3 = new byte[macSize];
            for (int i3 = 0; i3 != macSize; i3++) {
                bArr3[i3] = (byte) (bArr[i + i3] ^ bArrGenerateKdfBytes[i3]);
            }
            keyParameter = new KeyParameter(bArrGenerateKdfBytes, macSize, macKeySize / 8);
        } else {
            int cipherKeySize = ((IESWithCipherParameters) this.param).getCipherKeySize();
            byte[] bArrGenerateKdfBytes2 = generateKdfBytes(kDFParameters, (cipherKeySize / 8) + (macKeySize / 8));
            this.cipher.init(false, new KeyParameter(bArrGenerateKdfBytes2, 0, cipherKeySize / 8));
            byte[] bArr4 = new byte[this.cipher.getOutputSize(macSize)];
            int iProcessBytes = this.cipher.processBytes(bArr, i, macSize, bArr4, 0);
            int iDoFinal = iProcessBytes + this.cipher.doFinal(bArr4, iProcessBytes);
            bArr3 = new byte[iDoFinal];
            System.arraycopy(bArr4, 0, bArr3, 0, iDoFinal);
            keyParameter = new KeyParameter(bArrGenerateKdfBytes2, cipherKeySize / 8, macKeySize / 8);
        }
        byte[] encodingV = this.param.getEncodingV();
        this.mac.init(keyParameter);
        this.mac.update(bArr, i, macSize);
        this.mac.update(encodingV, 0, encodingV.length);
        this.mac.doFinal(this.macBuf, 0);
        int i4 = i + macSize;
        for (int i5 = 0; i5 < this.macBuf.length; i5++) {
            if (this.macBuf[i5] != bArr[i4 + i5]) {
                throw new InvalidCipherTextException("Mac codes failed to equal.");
            }
        }
        return bArr3;
    }

    private byte[] encryptBlock(byte[] bArr, int i, int i2, byte[] bArr2) throws InvalidCipherTextException {
        byte[] bArr3;
        KeyParameter keyParameter;
        KDFParameters kDFParameters = new KDFParameters(bArr2, this.param.getDerivationV());
        int macKeySize = this.param.getMacKeySize();
        if (this.cipher == null) {
            byte[] bArrGenerateKdfBytes = generateKdfBytes(kDFParameters, (macKeySize / 8) + i2);
            bArr3 = new byte[this.mac.getMacSize() + i2];
            for (int i3 = 0; i3 != i2; i3++) {
                bArr3[i3] = (byte) (bArr[i + i3] ^ bArrGenerateKdfBytes[i3]);
            }
            keyParameter = new KeyParameter(bArrGenerateKdfBytes, i2, macKeySize / 8);
        } else {
            int cipherKeySize = ((IESWithCipherParameters) this.param).getCipherKeySize();
            byte[] bArrGenerateKdfBytes2 = generateKdfBytes(kDFParameters, (cipherKeySize / 8) + (macKeySize / 8));
            this.cipher.init(true, new KeyParameter(bArrGenerateKdfBytes2, 0, cipherKeySize / 8));
            byte[] bArr4 = new byte[this.cipher.getOutputSize(i2)];
            int iProcessBytes = this.cipher.processBytes(bArr, i, i2, bArr4, 0);
            i2 = iProcessBytes + this.cipher.doFinal(bArr4, iProcessBytes);
            bArr3 = new byte[this.mac.getMacSize() + i2];
            System.arraycopy(bArr4, 0, bArr3, 0, i2);
            keyParameter = new KeyParameter(bArrGenerateKdfBytes2, cipherKeySize / 8, macKeySize / 8);
        }
        byte[] encodingV = this.param.getEncodingV();
        this.mac.init(keyParameter);
        this.mac.update(bArr3, 0, i2);
        this.mac.update(encodingV, 0, encodingV.length);
        this.mac.doFinal(bArr3, i2);
        return bArr3;
    }

    private byte[] generateKdfBytes(KDFParameters kDFParameters, int i) {
        byte[] bArr = new byte[i];
        this.kdf.init(kDFParameters);
        this.kdf.generateBytes(bArr, 0, bArr.length);
        return bArr;
    }

    public void init(boolean z, CipherParameters cipherParameters, CipherParameters cipherParameters2, CipherParameters cipherParameters3) {
        this.forEncryption = z;
        this.privParam = cipherParameters;
        this.pubParam = cipherParameters2;
        this.param = (IESParameters) cipherParameters3;
    }

    public byte[] processBlock(byte[] bArr, int i, int i2) throws InvalidCipherTextException {
        this.agree.init(this.privParam);
        BigInteger bigIntegerCalculateAgreement = this.agree.calculateAgreement(this.pubParam);
        return this.forEncryption ? encryptBlock(bArr, i, i2, bigIntegerCalculateAgreement.toByteArray()) : decryptBlock(bArr, i, i2, bigIntegerCalculateAgreement.toByteArray());
    }
}
