.class public final Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;
.super Ljava/lang/Object;
.source "CharsToNameCanonicalizer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;
    }
.end annotation


# static fields
.field protected static final DEFAULT_TABLE_SIZE:I = 0x40

.field static final MAX_ENTRIES_FOR_REUSE:I = 0x2ee0

.field protected static final MAX_TABLE_SIZE:I = 0x10000

.field static final sBootstrapSymbolTable:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;


# instance fields
.field protected _buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

.field protected final _canonicalize:Z

.field protected _dirty:Z

.field protected _indexMask:I

.field protected final _intern:Z

.field protected _parent:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

.field protected _size:I

.field protected _sizeThreshold:I

.field protected _symbols:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;-><init>()V

    sput-object v0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->sBootstrapSymbolTable:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_canonicalize:Z

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_intern:Z

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_dirty:Z

    const/16 v0, 0x40

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->initTables(I)V

    return-void
.end method

.method private constructor <init>(Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;ZZ[Ljava/lang/String;[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;I)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_parent:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    iput-boolean p2, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_canonicalize:Z

    iput-boolean p3, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_intern:Z

    iput-object p4, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    iput-object p5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    iput p6, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    array-length v0, p4

    shr-int/lit8 v1, v0, 0x2

    sub-int v1, v0, v1

    iput v1, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_sizeThreshold:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_indexMask:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_dirty:Z

    return-void
.end method

.method public static calcHash(Ljava/lang/String;)I
    .locals 5

    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    :goto_0
    if-ge v1, v2, :cond_0

    mul-int/lit8 v3, v0, 0x1f

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    add-int v0, v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static calcHash([CII)I
    .locals 4

    const/4 v2, 0x0

    aget-char v0, p0, v2

    const/4 v1, 0x1

    :goto_0
    if-ge v1, p2, :cond_0

    mul-int/lit8 v2, v0, 0x1f

    aget-char v3, p0, v1

    add-int v0, v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method private copyArrays()V
    .locals 5

    const/4 v4, 0x0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    array-length v2, v1

    new-array v3, v2, [Ljava/lang/String;

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    invoke-static {v1, v4, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    array-length v2, v0

    new-array v3, v2, [Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    invoke-static {v0, v4, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public static createRoot()Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->sBootstrapSymbolTable:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->makeOrphan()Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    move-result-object v0

    return-object v0
.end method

.method private initTables(I)V
    .locals 1

    new-array v0, p1, [Ljava/lang/String;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    shr-int/lit8 v0, p1, 0x1

    new-array v0, v0, [Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    add-int/lit8 v0, p1, -0x1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_indexMask:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    shr-int/lit8 v0, p1, 0x2

    sub-int v0, p1, v0

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_sizeThreshold:I

    return-void
.end method

.method private makeOrphan()Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;
    .locals 7

    const/4 v2, 0x1

    new-instance v0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    const/4 v1, 0x0

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    move v3, v2

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;-><init>(Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;ZZ[Ljava/lang/String;[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;I)V

    return-object v0
.end method

.method private declared-synchronized mergeChild(Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->size()I

    move-result v0

    const/16 v1, 0x2ee0

    if-le v0, v1, :cond_1

    const/16 v0, 0x40

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->initTables(I)V

    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_dirty:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :cond_1
    :try_start_1
    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->size()I

    move-result v0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->size()I

    move-result v1

    if-le v0, v1, :cond_0

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    iget v0, p1, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    iget v0, p1, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_sizeThreshold:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_sizeThreshold:I

    iget v0, p1, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_indexMask:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_indexMask:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private rehash()V
    .locals 13

    const/4 v11, 0x0

    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    array-length v8, v10

    add-int v5, v8, v8

    const/high16 v10, 0x10000

    if-le v5, v10, :cond_1

    const/4 v10, 0x0

    iput v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    invoke-static {v10, v11}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    invoke-static {v10, v11}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v10, 0x1

    iput-boolean v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_dirty:Z

    :cond_0
    return-void

    :cond_1
    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    new-array v10, v5, [Ljava/lang/String;

    iput-object v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    shr-int/lit8 v10, v5, 0x1

    new-array v10, v10, [Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    iput-object v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    add-int/lit8 v10, v5, -0x1

    iput v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_indexMask:I

    iget v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_sizeThreshold:I

    iget v11, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_sizeThreshold:I

    add-int/2addr v10, v11

    iput v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_sizeThreshold:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v8, :cond_4

    aget-object v9, v7, v3

    if-eqz v9, :cond_2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v9}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->calcHash(Ljava/lang/String;)I

    move-result v10

    iget v11, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_indexMask:I

    and-int v4, v10, v11

    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    aget-object v10, v10, v4

    if-nez v10, :cond_3

    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    aput-object v9, v10, v4

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    shr-int/lit8 v1, v4, 0x1

    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    new-instance v11, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    iget-object v12, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    aget-object v12, v12, v1

    invoke-direct {v11, v9, v12}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;-><init>(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;)V

    aput-object v11, v10, v1

    goto :goto_1

    :cond_4
    shr-int/lit8 v8, v8, 0x1

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v8, :cond_7

    aget-object v0, v6, v3

    :goto_3
    if-eqz v0, :cond_6

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;->getSymbol()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->calcHash(Ljava/lang/String;)I

    move-result v10

    iget v11, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_indexMask:I

    and-int v4, v10, v11

    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    aget-object v10, v10, v4

    if-nez v10, :cond_5

    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    aput-object v9, v10, v4

    :goto_4
    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;->getNext()Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    move-result-object v0

    goto :goto_3

    :cond_5
    shr-int/lit8 v1, v4, 0x1

    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    new-instance v11, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    iget-object v12, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    aget-object v12, v12, v1

    invoke-direct {v11, v9, v12}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;-><init>(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;)V

    aput-object v11, v10, v1

    goto :goto_4

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_7
    iget v10, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    if-eq v2, v10, :cond_0

    new-instance v10, Ljava/lang/Error;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Internal error on SymbolTable.rehash(): had "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " entries; now have "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "."

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v10
.end method


# virtual methods
.method public findSymbol([CIII)Ljava/lang/String;
    .locals 8

    const/4 v7, 0x1

    if-ge p3, v7, :cond_1

    const-string v4, ""

    :cond_0
    :goto_0
    return-object v4

    :cond_1
    iget-boolean v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_canonicalize:Z

    if-nez v5, :cond_2

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    goto :goto_0

    :cond_2
    iget v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_indexMask:I

    and-int/2addr p4, v5

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    aget-object v4, v5, p4

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-ne v5, p3, :cond_4

    const/4 v2, 0x0

    :cond_3
    invoke-virtual {v4, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    add-int v6, p2, v2

    aget-char v6, p1, v6

    if-eq v5, v6, :cond_8

    :goto_1
    if-eq v2, p3, :cond_0

    :cond_4
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    shr-int/lit8 v6, p4, 0x1

    aget-object v0, v5, v6

    if-eqz v0, :cond_5

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;->find([CII)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    :cond_5
    iget-boolean v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_dirty:Z

    if-nez v5, :cond_9

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->copyArrays()V

    iput-boolean v7, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_dirty:Z

    :cond_6
    :goto_2
    iget v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    iget-boolean v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_intern:Z

    if-eqz v5, :cond_7

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/InternCache;->instance:Lcom/flurry/org/codehaus/jackson/util/InternCache;

    invoke-virtual {v5, v3}, Lcom/flurry/org/codehaus/jackson/util/InternCache;->intern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_7
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    aget-object v5, v5, p4

    if-nez v5, :cond_a

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    aput-object v3, v5, p4

    :goto_3
    move-object v4, v3

    goto :goto_0

    :cond_8
    add-int/lit8 v2, v2, 0x1

    if-lt v2, p3, :cond_3

    goto :goto_1

    :cond_9
    iget v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_sizeThreshold:I

    if-lt v5, v6, :cond_6

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->rehash()V

    invoke-static {p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->calcHash([CII)I

    move-result v5

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_indexMask:I

    and-int p4, v5, v6

    goto :goto_2

    :cond_a
    shr-int/lit8 v1, p4, 0x1

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    new-instance v6, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    aget-object v7, v7, v1

    invoke-direct {v6, v3, v7}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;-><init>(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;)V

    aput-object v6, v5, v1

    goto :goto_3
.end method

.method public declared-synchronized makeChild(ZZ)Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;
    .locals 7

    monitor-enter p0

    :try_start_0
    new-instance v0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_symbols:[Ljava/lang/String;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_buckets:[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    move-object v1, p0

    move v2, p1

    move v3, p2

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;-><init>(Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;ZZ[Ljava/lang/String;[Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer$Bucket;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public maybeDirty()Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_dirty:Z

    return v0
.end method

.method public release()V
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->maybeDirty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_parent:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_parent:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    invoke-direct {v0, p0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->mergeChild(Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_dirty:Z

    goto :goto_0
.end method

.method public size()I
    .locals 1

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->_size:I

    return v0
.end method
