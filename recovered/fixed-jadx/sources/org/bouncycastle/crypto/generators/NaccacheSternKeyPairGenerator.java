package org.bouncycastle.crypto.generators;

import java.math.BigInteger;
import java.security.SecureRandom;
import java.util.Vector;
import org.bouncycastle.crypto.AsymmetricCipherKeyPair;
import org.bouncycastle.crypto.AsymmetricCipherKeyPairGenerator;
import org.bouncycastle.crypto.KeyGenerationParameters;
import org.bouncycastle.crypto.params.NaccacheSternKeyGenerationParameters;
import org.bouncycastle.crypto.params.NaccacheSternKeyParameters;
import org.bouncycastle.crypto.params.NaccacheSternPrivateKeyParameters;

/* JADX INFO: loaded from: classes.dex */
public class NaccacheSternKeyPairGenerator implements AsymmetricCipherKeyPairGenerator {
    private NaccacheSternKeyGenerationParameters param;
    private static int[] smallPrimes = {3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113, 127, 131, 137, 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337, 347, 349, 353, 359, 367, 373, 379, 383, 389, 397, 401, 409, 419, 421, 431, 433, 439, 443, 449, 457, 461, 463, 467, 479, 487, 491, 499, 503, 509, 521, 523, 541, 547, 557};
    private static final BigInteger ONE = BigInteger.valueOf(1);

    private static Vector findFirstPrimes(int i) {
        Vector vector = new Vector(i);
        for (int i2 = 0; i2 != i; i2++) {
            vector.addElement(BigInteger.valueOf(smallPrimes[i2]));
        }
        return vector;
    }

    private static BigInteger generatePrime(int i, int i2, SecureRandom secureRandom) {
        BigInteger bigInteger = new BigInteger(i, i2, secureRandom);
        while (bigInteger.bitLength() != i) {
            bigInteger = new BigInteger(i, i2, secureRandom);
        }
        return bigInteger;
    }

    private static int getInt(SecureRandom secureRandom, int i) {
        int iNextInt;
        int i2;
        if (((-i) & i) == i) {
            return (int) ((((long) i) * ((long) (secureRandom.nextInt() & Integer.MAX_VALUE))) >> 31);
        }
        do {
            iNextInt = secureRandom.nextInt() & Integer.MAX_VALUE;
            i2 = iNextInt % i;
        } while ((iNextInt - i2) + (i - 1) < 0);
        return i2;
    }

    private static Vector permuteList(Vector vector, SecureRandom secureRandom) {
        Vector vector2 = new Vector();
        Vector vector3 = new Vector();
        for (int i = 0; i < vector.size(); i++) {
            vector3.addElement(vector.elementAt(i));
        }
        vector2.addElement(vector3.elementAt(0));
        vector3.removeElementAt(0);
        while (vector3.size() != 0) {
            vector2.insertElementAt(vector3.elementAt(0), getInt(secureRandom, vector2.size() + 1));
            vector3.removeElementAt(0);
        }
        return vector2;
    }

    @Override // org.bouncycastle.crypto.AsymmetricCipherKeyPairGenerator
    public AsymmetricCipherKeyPair generateKeyPair() {
        BigInteger bigIntegerGeneratePrime;
        BigInteger bigIntegerAdd;
        BigInteger bigIntegerGeneratePrime2;
        BigInteger bigIntegerAdd2;
        BigInteger bigIntegerMod;
        boolean z;
        BigInteger bigInteger;
        int strength = this.param.getStrength();
        SecureRandom random = this.param.getRandom();
        int certainty = this.param.getCertainty();
        boolean zIsDebug = this.param.isDebug();
        if (zIsDebug) {
            System.out.println(new StringBuffer().append("Fetching first ").append(this.param.getCntSmallPrimes()).append(" primes.").toString());
        }
        Vector vectorPermuteList = permuteList(findFirstPrimes(this.param.getCntSmallPrimes()), random);
        BigInteger bigInteger2 = ONE;
        BigInteger bigIntegerMultiply = ONE;
        int i = 0;
        BigInteger bigIntegerMultiply2 = bigInteger2;
        while (true) {
            int i2 = i;
            if (i2 >= vectorPermuteList.size() / 2) {
                break;
            }
            bigIntegerMultiply2 = bigIntegerMultiply2.multiply((BigInteger) vectorPermuteList.elementAt(i2));
            i = i2 + 1;
        }
        int size = vectorPermuteList.size() / 2;
        while (true) {
            int i3 = size;
            if (i3 >= vectorPermuteList.size()) {
                break;
            }
            bigIntegerMultiply = bigIntegerMultiply.multiply((BigInteger) vectorPermuteList.elementAt(i3));
            size = i3 + 1;
        }
        BigInteger bigIntegerMultiply3 = bigIntegerMultiply2.multiply(bigIntegerMultiply);
        int iBitLength = (strength - bigIntegerMultiply3.bitLength()) - 48;
        BigInteger bigIntegerGeneratePrime3 = generatePrime((iBitLength / 2) + 1, certainty, random);
        BigInteger bigIntegerGeneratePrime4 = generatePrime((iBitLength / 2) + 1, certainty, random);
        long j = 0;
        if (zIsDebug) {
            System.out.println("generating p and q");
        }
        BigInteger bigIntegerShiftLeft = bigIntegerGeneratePrime3.multiply(bigIntegerMultiply2).shiftLeft(1);
        BigInteger bigIntegerShiftLeft2 = bigIntegerGeneratePrime4.multiply(bigIntegerMultiply).shiftLeft(1);
        while (true) {
            j++;
            bigIntegerGeneratePrime = generatePrime(24, certainty, random);
            bigIntegerAdd = bigIntegerGeneratePrime.multiply(bigIntegerShiftLeft).add(ONE);
            if (bigIntegerAdd.isProbablePrime(certainty)) {
                while (true) {
                    bigIntegerGeneratePrime2 = generatePrime(24, certainty, random);
                    if (!bigIntegerGeneratePrime.equals(bigIntegerGeneratePrime2)) {
                        bigIntegerAdd2 = bigIntegerGeneratePrime2.multiply(bigIntegerShiftLeft2).add(ONE);
                        if (bigIntegerAdd2.isProbablePrime(certainty)) {
                            break;
                        }
                    }
                }
                if (!bigIntegerMultiply3.gcd(bigIntegerGeneratePrime.multiply(bigIntegerGeneratePrime2)).equals(ONE)) {
                    continue;
                } else {
                    if (bigIntegerAdd.multiply(bigIntegerAdd2).bitLength() >= strength) {
                        break;
                    }
                    if (zIsDebug) {
                        System.out.println(new StringBuffer().append("key size too small. Should be ").append(strength).append(" but is actually ").append(bigIntegerAdd.multiply(bigIntegerAdd2).bitLength()).toString());
                    }
                }
            }
        }
        if (zIsDebug) {
            System.out.println(new StringBuffer().append("needed ").append(j).append(" tries to generate p and q.").toString());
        }
        BigInteger bigIntegerMultiply4 = bigIntegerAdd.multiply(bigIntegerAdd2);
        BigInteger bigIntegerMultiply5 = bigIntegerAdd.subtract(ONE).multiply(bigIntegerAdd2.subtract(ONE));
        long j2 = 0;
        if (zIsDebug) {
            System.out.println("generating g");
        }
        while (true) {
            Vector vector = new Vector();
            j2 = j2;
            for (int i4 = 0; i4 != vectorPermuteList.size(); i4++) {
                BigInteger bigIntegerDivide = bigIntegerMultiply5.divide((BigInteger) vectorPermuteList.elementAt(i4));
                do {
                    j2++;
                    bigInteger = new BigInteger(strength, certainty, random);
                } while (bigInteger.modPow(bigIntegerDivide, bigIntegerMultiply4).equals(ONE));
                vector.addElement(bigInteger);
            }
            bigIntegerMod = ONE;
            int i5 = 0;
            while (true) {
                int i6 = i5;
                if (i6 >= vectorPermuteList.size()) {
                    break;
                }
                bigIntegerMod = bigIntegerMod.multiply(((BigInteger) vector.elementAt(i6)).modPow(bigIntegerMultiply3.divide((BigInteger) vectorPermuteList.elementAt(i6)), bigIntegerMultiply4)).mod(bigIntegerMultiply4);
                i5 = i6 + 1;
            }
            int i7 = 0;
            while (true) {
                int i8 = i7;
                if (i8 >= vectorPermuteList.size()) {
                    z = false;
                    break;
                }
                if (bigIntegerMod.modPow(bigIntegerMultiply5.divide((BigInteger) vectorPermuteList.elementAt(i8)), bigIntegerMultiply4).equals(ONE)) {
                    if (zIsDebug) {
                        System.out.println(new StringBuffer().append("g has order phi(n)/").append(vectorPermuteList.elementAt(i8)).append("\n g: ").append(bigIntegerMod).toString());
                    }
                    z = true;
                    break;
                }
                i7 = i8 + 1;
            }
            if (!z) {
                if (!bigIntegerMod.modPow(bigIntegerMultiply5.divide(BigInteger.valueOf(4L)), bigIntegerMultiply4).equals(ONE)) {
                    if (!bigIntegerMod.modPow(bigIntegerMultiply5.divide(bigIntegerGeneratePrime), bigIntegerMultiply4).equals(ONE)) {
                        if (!bigIntegerMod.modPow(bigIntegerMultiply5.divide(bigIntegerGeneratePrime2), bigIntegerMultiply4).equals(ONE)) {
                            if (!bigIntegerMod.modPow(bigIntegerMultiply5.divide(bigIntegerGeneratePrime3), bigIntegerMultiply4).equals(ONE)) {
                                if (!bigIntegerMod.modPow(bigIntegerMultiply5.divide(bigIntegerGeneratePrime4), bigIntegerMultiply4).equals(ONE)) {
                                    break;
                                }
                                if (zIsDebug) {
                                    System.out.println(new StringBuffer().append("g has order phi(n)/b\n g: ").append(bigIntegerMod).toString());
                                }
                            } else if (zIsDebug) {
                                System.out.println(new StringBuffer().append("g has order phi(n)/a\n g: ").append(bigIntegerMod).toString());
                            }
                        } else if (zIsDebug) {
                            System.out.println(new StringBuffer().append("g has order phi(n)/q'\n g: ").append(bigIntegerMod).toString());
                        }
                    } else if (zIsDebug) {
                        System.out.println(new StringBuffer().append("g has order phi(n)/p'\n g: ").append(bigIntegerMod).toString());
                    }
                } else if (zIsDebug) {
                    System.out.println(new StringBuffer().append("g has order phi(n)/4\n g:").append(bigIntegerMod).toString());
                }
            }
        }
        if (zIsDebug) {
            System.out.println(new StringBuffer().append("needed ").append(j2).append(" tries to generate g").toString());
            System.out.println();
            System.out.println("found new NaccacheStern cipher variables:");
            System.out.println(new StringBuffer().append("smallPrimes: ").append(vectorPermuteList).toString());
            System.out.println(new StringBuffer().append("sigma:...... ").append(bigIntegerMultiply3).append(" (").append(bigIntegerMultiply3.bitLength()).append(" bits)").toString());
            System.out.println(new StringBuffer().append("a:.......... ").append(bigIntegerGeneratePrime3).toString());
            System.out.println(new StringBuffer().append("b:.......... ").append(bigIntegerGeneratePrime4).toString());
            System.out.println(new StringBuffer().append("p':......... ").append(bigIntegerGeneratePrime).toString());
            System.out.println(new StringBuffer().append("q':......... ").append(bigIntegerGeneratePrime2).toString());
            System.out.println(new StringBuffer().append("p:.......... ").append(bigIntegerAdd).toString());
            System.out.println(new StringBuffer().append("q:.......... ").append(bigIntegerAdd2).toString());
            System.out.println(new StringBuffer().append("n:.......... ").append(bigIntegerMultiply4).toString());
            System.out.println(new StringBuffer().append("phi(n):..... ").append(bigIntegerMultiply5).toString());
            System.out.println(new StringBuffer().append("g:.......... ").append(bigIntegerMod).toString());
            System.out.println();
        }
        return new AsymmetricCipherKeyPair(new NaccacheSternKeyParameters(false, bigIntegerMod, bigIntegerMultiply4, bigIntegerMultiply3.bitLength()), new NaccacheSternPrivateKeyParameters(bigIntegerMod, bigIntegerMultiply4, bigIntegerMultiply3.bitLength(), vectorPermuteList, bigIntegerMultiply5));
    }

    @Override // org.bouncycastle.crypto.AsymmetricCipherKeyPairGenerator
    public void init(KeyGenerationParameters keyGenerationParameters) {
        this.param = (NaccacheSternKeyGenerationParameters) keyGenerationParameters;
    }
}
