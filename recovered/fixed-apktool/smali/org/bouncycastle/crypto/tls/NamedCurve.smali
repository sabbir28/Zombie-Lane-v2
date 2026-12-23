.class public Lorg/bouncycastle/crypto/tls/NamedCurve;
.super Ljava/lang/Object;


# static fields
.field public static final arbitrary_explicit_char2_curves:I = 0xff02

.field public static final arbitrary_explicit_prime_curves:I = 0xff01

.field private static final curveNames:[Ljava/lang/String;

.field public static final secp160k1:I = 0xf

.field public static final secp160r1:I = 0x10

.field public static final secp160r2:I = 0x11

.field public static final secp192k1:I = 0x12

.field public static final secp192r1:I = 0x13

.field public static final secp224k1:I = 0x14

.field public static final secp224r1:I = 0x15

.field public static final secp256k1:I = 0x16

.field public static final secp256r1:I = 0x17

.field public static final secp384r1:I = 0x18

.field public static final secp521r1:I = 0x19

.field public static final sect163k1:I = 0x1

.field public static final sect163r1:I = 0x2

.field public static final sect163r2:I = 0x3

.field public static final sect193r1:I = 0x4

.field public static final sect193r2:I = 0x5

.field public static final sect233k1:I = 0x6

.field public static final sect233r1:I = 0x7

.field public static final sect239k1:I = 0x8

.field public static final sect283k1:I = 0x9

.field public static final sect283r1:I = 0xa

.field public static final sect409k1:I = 0xb

.field public static final sect409r1:I = 0xc

.field public static final sect571k1:I = 0xd

.field public static final sect571r1:I = 0xe


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x19

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string/jumbo v2, "sect163k1"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string/jumbo v2, "sect163r1"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string/jumbo v2, "sect163r2"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string/jumbo v2, "sect193r1"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string/jumbo v2, "sect193r2"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string/jumbo v2, "sect233k1"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string/jumbo v2, "sect233r1"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string/jumbo v2, "sect239k1"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string/jumbo v2, "sect283k1"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string/jumbo v2, "sect283r1"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string/jumbo v2, "sect409k1"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string/jumbo v2, "sect409r1"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string/jumbo v2, "sect571k1"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string/jumbo v2, "sect571r1"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string/jumbo v2, "secp160k1"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string/jumbo v2, "secp160r1"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string/jumbo v2, "secp160r2"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string/jumbo v2, "secp192k1"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string/jumbo v2, "secp192r1"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string/jumbo v2, "secp224k1"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string/jumbo v2, "secp224r1"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string/jumbo v2, "secp256k1"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string/jumbo v2, "secp256r1"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string/jumbo v2, "secp384r1"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string/jumbo v2, "secp521r1"

    aput-object v2, v0, v1

    sput-object v0, Lorg/bouncycastle/crypto/tls/NamedCurve;->curveNames:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static getECParameters(I)Lorg/bouncycastle/crypto/params/ECDomainParameters;
    .locals 6

    const/4 v0, 0x0

    add-int/lit8 v1, p0, -0x1

    if-ltz v1, :cond_0

    sget-object v2, Lorg/bouncycastle/crypto/tls/NamedCurve;->curveNames:[Ljava/lang/String;

    array-length v2, v2

    if-lt v1, v2, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    sget-object v2, Lorg/bouncycastle/crypto/tls/NamedCurve;->curveNames:[Ljava/lang/String;

    aget-object v1, v2, v1

    invoke-static {v1}, Lorg/bouncycastle/asn1/sec/SECNamedCurves;->getByName(Ljava/lang/String;)Lorg/bouncycastle/asn1/x9/X9ECParameters;

    move-result-object v5

    if-eqz v5, :cond_0

    new-instance v0, Lorg/bouncycastle/crypto/params/ECDomainParameters;

    invoke-virtual {v5}, Lorg/bouncycastle/asn1/x9/X9ECParameters;->getCurve()Lorg/bouncycastle/math/ec/ECCurve;

    move-result-object v1

    invoke-virtual {v5}, Lorg/bouncycastle/asn1/x9/X9ECParameters;->getG()Lorg/bouncycastle/math/ec/ECPoint;

    move-result-object v2

    invoke-virtual {v5}, Lorg/bouncycastle/asn1/x9/X9ECParameters;->getN()Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v5}, Lorg/bouncycastle/asn1/x9/X9ECParameters;->getH()Ljava/math/BigInteger;

    move-result-object v4

    invoke-virtual {v5}, Lorg/bouncycastle/asn1/x9/X9ECParameters;->getSeed()[B

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/crypto/params/ECDomainParameters;-><init>(Lorg/bouncycastle/math/ec/ECCurve;Lorg/bouncycastle/math/ec/ECPoint;Ljava/math/BigInteger;Ljava/math/BigInteger;[B)V

    goto :goto_0
.end method
