package org.bouncycastle.crypto.engines;

import java.math.BigInteger;
import java.util.Vector;
import org.bouncycastle.crypto.AsymmetricBlockCipher;
import org.bouncycastle.crypto.CipherParameters;
import org.bouncycastle.crypto.DataLengthException;
import org.bouncycastle.crypto.InvalidCipherTextException;
import org.bouncycastle.crypto.params.NaccacheSternKeyParameters;
import org.bouncycastle.crypto.params.NaccacheSternPrivateKeyParameters;
import org.bouncycastle.crypto.params.ParametersWithRandom;
import org.bouncycastle.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class NaccacheSternEngine implements AsymmetricBlockCipher {
    private boolean forEncryption;
    private NaccacheSternKeyParameters key;
    private static BigInteger ZERO = BigInteger.valueOf(0);
    private static BigInteger ONE = BigInteger.valueOf(1);
    private Vector[] lookup = null;
    private boolean debug = false;

    private static BigInteger chineseRemainder(Vector vector, Vector vector2) {
        int i = 0;
        BigInteger bigInteger = ZERO;
        BigInteger bigIntegerMultiply = ONE;
        for (int i2 = 0; i2 < vector2.size(); i2++) {
            bigIntegerMultiply = bigIntegerMultiply.multiply((BigInteger) vector2.elementAt(i2));
        }
        BigInteger bigInteger2 = bigInteger;
        while (i < vector2.size()) {
            BigInteger bigInteger3 = (BigInteger) vector2.elementAt(i);
            BigInteger bigIntegerDivide = bigIntegerMultiply.divide(bigInteger3);
            BigInteger bigIntegerAdd = bigInteger2.add(bigIntegerDivide.multiply(bigIntegerDivide.modInverse(bigInteger3)).multiply((BigInteger) vector.elementAt(i)));
            i++;
            bigInteger2 = bigIntegerAdd;
        }
        return bigInteger2.mod(bigIntegerMultiply);
    }

    public byte[] addCryptedBlocks(byte[] bArr, byte[] bArr2) throws InvalidCipherTextException {
        if (this.forEncryption) {
            if (bArr.length > getOutputBlockSize() || bArr2.length > getOutputBlockSize()) {
                throw new InvalidCipherTextException("BlockLength too large for simple addition.\n");
            }
        } else if (bArr.length > getInputBlockSize() || bArr2.length > getInputBlockSize()) {
            throw new InvalidCipherTextException("BlockLength too large for simple addition.\n");
        }
        BigInteger bigInteger = new BigInteger(1, bArr);
        BigInteger bigInteger2 = new BigInteger(1, bArr2);
        BigInteger bigIntegerMod = bigInteger.multiply(bigInteger2).mod(this.key.getModulus());
        if (this.debug) {
            System.out.println(new StringBuffer().append("c(m1) as BigInteger:....... ").append(bigInteger).toString());
            System.out.println(new StringBuffer().append("c(m2) as BigInteger:....... ").append(bigInteger2).toString());
            System.out.println(new StringBuffer().append("c(m1)*c(m2)%n = c(m1+m2)%n: ").append(bigIntegerMod).toString());
        }
        byte[] byteArray = this.key.getModulus().toByteArray();
        Arrays.fill(byteArray, (byte) 0);
        System.arraycopy(bigIntegerMod.toByteArray(), 0, byteArray, byteArray.length - bigIntegerMod.toByteArray().length, bigIntegerMod.toByteArray().length);
        return byteArray;
    }

    public byte[] encrypt(BigInteger bigInteger) {
        byte[] byteArray = this.key.getModulus().toByteArray();
        Arrays.fill(byteArray, (byte) 0);
        byte[] byteArray2 = this.key.getG().modPow(bigInteger, this.key.getModulus()).toByteArray();
        System.arraycopy(byteArray2, 0, byteArray, byteArray.length - byteArray2.length, byteArray2.length);
        if (this.debug) {
            System.out.println(new StringBuffer().append("Encrypted value is:  ").append(new BigInteger(byteArray)).toString());
        }
        return byteArray;
    }

    @Override // org.bouncycastle.crypto.AsymmetricBlockCipher
    public int getInputBlockSize() {
        return this.forEncryption ? ((this.key.getLowerSigmaBound() + 7) / 8) - 1 : this.key.getModulus().toByteArray().length;
    }

    @Override // org.bouncycastle.crypto.AsymmetricBlockCipher
    public int getOutputBlockSize() {
        return this.forEncryption ? this.key.getModulus().toByteArray().length : ((this.key.getLowerSigmaBound() + 7) / 8) - 1;
    }

    @Override // org.bouncycastle.crypto.AsymmetricBlockCipher
    public void init(boolean z, CipherParameters cipherParameters) {
        this.forEncryption = z;
        this.key = (NaccacheSternKeyParameters) (cipherParameters instanceof ParametersWithRandom ? ((ParametersWithRandom) cipherParameters).getParameters() : cipherParameters);
        if (this.forEncryption) {
            return;
        }
        if (this.debug) {
            System.out.println("Constructing lookup Array");
        }
        NaccacheSternPrivateKeyParameters naccacheSternPrivateKeyParameters = (NaccacheSternPrivateKeyParameters) this.key;
        Vector smallPrimes = naccacheSternPrivateKeyParameters.getSmallPrimes();
        this.lookup = new Vector[smallPrimes.size()];
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 >= smallPrimes.size()) {
                return;
            }
            BigInteger bigInteger = (BigInteger) smallPrimes.elementAt(i2);
            int iIntValue = bigInteger.intValue();
            this.lookup[i2] = new Vector();
            this.lookup[i2].addElement(ONE);
            if (this.debug) {
                System.out.println(new StringBuffer().append("Constructing lookup ArrayList for ").append(iIntValue).toString());
            }
            BigInteger bigIntegerAdd = ZERO;
            for (int i3 = 1; i3 < iIntValue; i3++) {
                bigIntegerAdd = bigIntegerAdd.add(naccacheSternPrivateKeyParameters.getPhi_n());
                this.lookup[i2].addElement(naccacheSternPrivateKeyParameters.getG().modPow(bigIntegerAdd.divide(bigInteger), naccacheSternPrivateKeyParameters.getModulus()));
            }
            i = i2 + 1;
        }
    }

    @Override // org.bouncycastle.crypto.AsymmetricBlockCipher
    public byte[] processBlock(byte[] bArr, int i, int i2) throws InvalidCipherTextException {
        if (this.key == null) {
            throw new IllegalStateException("NaccacheStern engine not initialised");
        }
        if (i2 > getInputBlockSize() + 1) {
            throw new DataLengthException("input too large for Naccache-Stern cipher.\n");
        }
        if (!this.forEncryption && i2 < getInputBlockSize()) {
            throw new InvalidCipherTextException("BlockLength does not match modulus for Naccache-Stern cipher.\n");
        }
        if (i != 0 || i2 != bArr.length) {
            byte[] bArr2 = new byte[i2];
            System.arraycopy(bArr, i, bArr2, 0, i2);
            bArr = bArr2;
        }
        BigInteger bigInteger = new BigInteger(1, bArr);
        if (this.debug) {
            System.out.println(new StringBuffer().append("input as BigInteger: ").append(bigInteger).toString());
        }
        if (this.forEncryption) {
            return encrypt(bigInteger);
        }
        Vector vector = new Vector();
        NaccacheSternPrivateKeyParameters naccacheSternPrivateKeyParameters = (NaccacheSternPrivateKeyParameters) this.key;
        Vector smallPrimes = naccacheSternPrivateKeyParameters.getSmallPrimes();
        for (int i3 = 0; i3 < smallPrimes.size(); i3++) {
            BigInteger bigIntegerModPow = bigInteger.modPow(naccacheSternPrivateKeyParameters.getPhi_n().divide((BigInteger) smallPrimes.elementAt(i3)), naccacheSternPrivateKeyParameters.getModulus());
            Vector vector2 = this.lookup[i3];
            if (this.lookup[i3].size() != ((BigInteger) smallPrimes.elementAt(i3)).intValue()) {
                if (this.debug) {
                    System.out.println(new StringBuffer().append("Prime is ").append(smallPrimes.elementAt(i3)).append(", lookup table has size ").append(vector2.size()).toString());
                }
                throw new InvalidCipherTextException(new StringBuffer().append("Error in lookup Array for ").append(((BigInteger) smallPrimes.elementAt(i3)).intValue()).append(": Size mismatch. Expected ArrayList with length ").append(((BigInteger) smallPrimes.elementAt(i3)).intValue()).append(" but found ArrayList of length ").append(this.lookup[i3].size()).toString());
            }
            int iIndexOf = vector2.indexOf(bigIntegerModPow);
            if (iIndexOf == -1) {
                if (this.debug) {
                    System.out.println(new StringBuffer().append("Actual prime is ").append(smallPrimes.elementAt(i3)).toString());
                    System.out.println(new StringBuffer().append("Decrypted value is ").append(bigIntegerModPow).toString());
                    System.out.println(new StringBuffer().append("LookupList for ").append(smallPrimes.elementAt(i3)).append(" with size ").append(this.lookup[i3].size()).append(" is: ").toString());
                    for (int i4 = 0; i4 < this.lookup[i3].size(); i4++) {
                        System.out.println(this.lookup[i3].elementAt(i4));
                    }
                }
                throw new InvalidCipherTextException("Lookup failed");
            }
            vector.addElement(BigInteger.valueOf(iIndexOf));
        }
        return chineseRemainder(vector, smallPrimes).toByteArray();
    }

    public byte[] processData(byte[] bArr) throws InvalidCipherTextException {
        byte[] bArrProcessBlock;
        if (this.debug) {
            System.out.println();
        }
        if (bArr.length <= getInputBlockSize()) {
            if (this.debug) {
                System.out.println("data size is less then input block size, processing directly");
            }
            return processBlock(bArr, 0, bArr.length);
        }
        int inputBlockSize = getInputBlockSize();
        int outputBlockSize = getOutputBlockSize();
        if (this.debug) {
            System.out.println(new StringBuffer().append("Input blocksize is:  ").append(inputBlockSize).append(" bytes").toString());
            System.out.println(new StringBuffer().append("Output blocksize is: ").append(outputBlockSize).append(" bytes").toString());
            System.out.println(new StringBuffer().append("Data has length:.... ").append(bArr.length).append(" bytes").toString());
        }
        byte[] bArr2 = new byte[outputBlockSize * ((bArr.length / inputBlockSize) + 1)];
        int length = 0;
        int length2 = 0;
        while (length2 < bArr.length) {
            if (length2 + inputBlockSize < bArr.length) {
                bArrProcessBlock = processBlock(bArr, length2, inputBlockSize);
                length2 += inputBlockSize;
            } else {
                bArrProcessBlock = processBlock(bArr, length2, bArr.length - length2);
                length2 += bArr.length - length2;
            }
            if (this.debug) {
                System.out.println(new StringBuffer().append("new datapos is ").append(length2).toString());
            }
            if (bArrProcessBlock == null) {
                if (this.debug) {
                    System.out.println("cipher returned null");
                }
                throw new InvalidCipherTextException("cipher returned null");
            }
            System.arraycopy(bArrProcessBlock, 0, bArr2, length, bArrProcessBlock.length);
            length += bArrProcessBlock.length;
        }
        byte[] bArr3 = new byte[length];
        System.arraycopy(bArr2, 0, bArr3, 0, length);
        if (this.debug) {
            System.out.println(new StringBuffer().append("returning ").append(bArr3.length).append(" bytes").toString());
        }
        return bArr3;
    }

    public void setDebug(boolean z) {
        this.debug = z;
    }
}
