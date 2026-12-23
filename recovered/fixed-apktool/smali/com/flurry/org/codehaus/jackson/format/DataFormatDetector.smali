.class public Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;
.super Ljava/lang/Object;
.source "DataFormatDetector.java"


# static fields
.field public static final DEFAULT_MAX_INPUT_LOOKAHEAD:I = 0x40


# instance fields
.field protected final _detectors:[Lcom/flurry/org/codehaus/jackson/JsonFactory;

.field protected final _maxInputLookahead:I

.field protected final _minimalMatch:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

.field protected final _optimalMatch:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;


# direct methods
.method public constructor <init>(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection",
            "<",
            "Lcom/flurry/org/codehaus/jackson/JsonFactory;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-interface {p1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;-><init>([Lcom/flurry/org/codehaus/jackson/JsonFactory;)V

    return-void
.end method

.method public varargs constructor <init>([Lcom/flurry/org/codehaus/jackson/JsonFactory;)V
    .locals 3

    sget-object v0, Lcom/flurry/org/codehaus/jackson/format/MatchStrength;->SOLID_MATCH:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    sget-object v1, Lcom/flurry/org/codehaus/jackson/format/MatchStrength;->WEAK_MATCH:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    const/16 v2, 0x40

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;-><init>([Lcom/flurry/org/codehaus/jackson/JsonFactory;Lcom/flurry/org/codehaus/jackson/format/MatchStrength;Lcom/flurry/org/codehaus/jackson/format/MatchStrength;I)V

    return-void
.end method

.method private constructor <init>([Lcom/flurry/org/codehaus/jackson/JsonFactory;Lcom/flurry/org/codehaus/jackson/format/MatchStrength;Lcom/flurry/org/codehaus/jackson/format/MatchStrength;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_detectors:[Lcom/flurry/org/codehaus/jackson/JsonFactory;

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_optimalMatch:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_minimalMatch:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    iput p4, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_maxInputLookahead:I

    return-void
.end method

.method private _findFormat(Lcom/flurry/org/codehaus/jackson/format/InputAccessor$Std;)Lcom/flurry/org/codehaus/jackson/format/DataFormatMatcher;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_detectors:[Lcom/flurry/org/codehaus/jackson/JsonFactory;

    array-length v5, v0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v5, :cond_3

    aget-object v3, v0, v4

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/format/InputAccessor$Std;->reset()V

    invoke-virtual {v3, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->hasFormat(Lcom/flurry/org/codehaus/jackson/format/InputAccessor;)Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/format/MatchStrength;->ordinal()I

    move-result v7

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_minimalMatch:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/format/MatchStrength;->ordinal()I

    move-result v8

    if-ge v7, v8, :cond_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/format/MatchStrength;->ordinal()I

    move-result v7

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/format/MatchStrength;->ordinal()I

    move-result v8

    if-ge v7, v8, :cond_0

    :cond_2
    move-object v1, v3

    move-object v2, v6

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/format/MatchStrength;->ordinal()I

    move-result v7

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_optimalMatch:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/format/MatchStrength;->ordinal()I

    move-result v8

    if-lt v7, v8, :cond_0

    :cond_3
    invoke-virtual {p1, v1, v2}, Lcom/flurry/org/codehaus/jackson/format/InputAccessor$Std;->createMatcher(Lcom/flurry/org/codehaus/jackson/JsonFactory;Lcom/flurry/org/codehaus/jackson/format/MatchStrength;)Lcom/flurry/org/codehaus/jackson/format/DataFormatMatcher;

    move-result-object v7

    return-object v7
.end method


# virtual methods
.method public findFormat(Ljava/io/InputStream;)Lcom/flurry/org/codehaus/jackson/format/DataFormatMatcher;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/format/InputAccessor$Std;

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_maxInputLookahead:I

    new-array v1, v1, [B

    invoke-direct {v0, p1, v1}, Lcom/flurry/org/codehaus/jackson/format/InputAccessor$Std;-><init>(Ljava/io/InputStream;[B)V

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_findFormat(Lcom/flurry/org/codehaus/jackson/format/InputAccessor$Std;)Lcom/flurry/org/codehaus/jackson/format/DataFormatMatcher;

    move-result-object v0

    return-object v0
.end method

.method public findFormat([B)Lcom/flurry/org/codehaus/jackson/format/DataFormatMatcher;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/format/InputAccessor$Std;

    invoke-direct {v0, p1}, Lcom/flurry/org/codehaus/jackson/format/InputAccessor$Std;-><init>([B)V

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_findFormat(Lcom/flurry/org/codehaus/jackson/format/InputAccessor$Std;)Lcom/flurry/org/codehaus/jackson/format/DataFormatMatcher;

    move-result-object v0

    return-object v0
.end method

.method public withMaxInputLookahead(I)Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;
    .locals 4

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_maxInputLookahead:I

    if-ne p1, v0, :cond_0

    :goto_0
    return-object p0

    :cond_0
    new-instance v0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_detectors:[Lcom/flurry/org/codehaus/jackson/JsonFactory;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_optimalMatch:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_minimalMatch:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;-><init>([Lcom/flurry/org/codehaus/jackson/JsonFactory;Lcom/flurry/org/codehaus/jackson/format/MatchStrength;Lcom/flurry/org/codehaus/jackson/format/MatchStrength;I)V

    move-object p0, v0

    goto :goto_0
.end method

.method public withMinimalMatch(Lcom/flurry/org/codehaus/jackson/format/MatchStrength;)Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;
    .locals 4

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_minimalMatch:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    if-ne p1, v0, :cond_0

    :goto_0
    return-object p0

    :cond_0
    new-instance v0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_detectors:[Lcom/flurry/org/codehaus/jackson/JsonFactory;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_optimalMatch:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_maxInputLookahead:I

    invoke-direct {v0, v1, v2, p1, v3}, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;-><init>([Lcom/flurry/org/codehaus/jackson/JsonFactory;Lcom/flurry/org/codehaus/jackson/format/MatchStrength;Lcom/flurry/org/codehaus/jackson/format/MatchStrength;I)V

    move-object p0, v0

    goto :goto_0
.end method

.method public withOptimalMatch(Lcom/flurry/org/codehaus/jackson/format/MatchStrength;)Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;
    .locals 4

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_optimalMatch:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    if-ne p1, v0, :cond_0

    :goto_0
    return-object p0

    :cond_0
    new-instance v0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_detectors:[Lcom/flurry/org/codehaus/jackson/JsonFactory;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_minimalMatch:Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;->_maxInputLookahead:I

    invoke-direct {v0, v1, p1, v2, v3}, Lcom/flurry/org/codehaus/jackson/format/DataFormatDetector;-><init>([Lcom/flurry/org/codehaus/jackson/JsonFactory;Lcom/flurry/org/codehaus/jackson/format/MatchStrength;Lcom/flurry/org/codehaus/jackson/format/MatchStrength;I)V

    move-object p0, v0

    goto :goto_0
.end method
