.class public Lcom/dchoc/spriteobject/ServerBundle;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IHTTPResponseListener;


# static fields
.field private static final DEBUG:Z = false

.field public static final SERVER_FILES_LOCALPATH_PREFIX:Ljava/lang/String;

.field public static final USE_BUNDLE_VERSION:Z = true

.field public static smHTTPRequestMade:Z


# instance fields
.field private mBundleAssets:[Ljava/lang/String;

.field private mBundleID:I

.field private mBundleVersion:Ljava/lang/String;

.field private mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

.field private mFailed:Z

.field private mFileBundlePath:Ljava/lang/String;

.field private mInLoading:Z

.field private mInformedListeners:Z

.field private mListeners:Ljava/util/Vector;

.field private mLoadedAssets:Z

.field private mLoadingIndex:I

.field public mURL:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "flat--serverassets--"

    sput-object v0, Lcom/dchoc/spriteobject/ServerBundle;->SERVER_FILES_LOCALPATH_PREFIX:Ljava/lang/String;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/spriteobject/ServerBundle;->smHTTPRequestMade:Z

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;[Ljava/lang/String;)V
    .locals 3

    const/4 v2, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mFailed:Z

    iput-boolean v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadedAssets:Z

    invoke-static {}, Lcom/dchoc/iphonewrappers/SettingsWrapper;->getAssetServerURL()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mURL:Ljava/lang/String;

    iput p1, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleID:I

    iput-object p3, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleAssets:[Ljava/lang/String;

    iput-object p2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleVersion:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/dchoc/spriteobject/ServerBundle;->SERVER_FILES_LOCALPATH_PREFIX:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "bundle_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "--"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "--"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mFileBundlePath:Ljava/lang/String;

    iput v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    return-void
.end method

.method private loadFile(I)Z
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/dchoc/spriteobject/ServerBundle;->mFileBundlePath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleAssets:[Ljava/lang/String;

    iget v4, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/iphonewrappers/FileWrapper;->fileExists(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mInLoading:Z

    iget v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    iget p1, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    iget v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    iget-object v3, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleAssets:[Ljava/lang/String;

    array-length v3, v3

    if-ne v2, v3, :cond_1

    :goto_0
    return v0

    :cond_1
    move v2, v1

    :goto_1
    if-nez v2, :cond_0

    iput-boolean v1, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadedAssets:Z

    const-string v0, "/"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/dchoc/spriteobject/ServerBundle;->mURL:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "bundle_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleID:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleVersion:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleAssets:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ServerBundle loadFile"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    new-instance v2, Lcom/dchoc/toolkit/DChocHTTPConnection;

    invoke-direct {v2}, Lcom/dchoc/toolkit/DChocHTTPConnection;-><init>()V

    iput-object v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

    iget-object v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

    invoke-virtual {v2, p0}, Lcom/dchoc/toolkit/DChocHTTPConnection;->setResponseListener(Lcom/dchoc/toolkit/IHTTPResponseListener;)V

    new-instance v2, Lcom/dchoc/toolkit/HTTPRequest;

    invoke-direct {v2, v0}, Lcom/dchoc/toolkit/HTTPRequest;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

    invoke-virtual {v0, v2}, Lcom/dchoc/toolkit/DChocHTTPConnection;->sendRequest(Lcom/dchoc/toolkit/HTTPRequest;)V

    iput-boolean v1, p0, Lcom/dchoc/spriteobject/ServerBundle;->mInLoading:Z

    sput-boolean v1, Lcom/dchoc/spriteobject/ServerBundle;->smHTTPRequestMade:Z

    move v0, v1

    goto :goto_0

    :cond_2
    move v2, v0

    goto :goto_1
.end method

.method private loadNext()Z
    .locals 6

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/ServerBundle;->loaded()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mFailed:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bundle loading failed, id: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleID:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mListeners:Ljava/util/Vector;

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadedAssets:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mFailed:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleID:I

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/dchoc/spriteobject/DavinciUtilities;->setBundleState(II)V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mListeners:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/spriteobject/ServerAssetListener;

    iget v5, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleID:I

    iget-boolean v1, p0, Lcom/dchoc/spriteobject/ServerBundle;->mFailed:Z

    if-nez v1, :cond_2

    move v1, v2

    :goto_1
    invoke-interface {v0, v5, v1}, Lcom/dchoc/spriteobject/ServerAssetListener;->assetBundleLoaded(IZ)V

    goto :goto_0

    :cond_2
    move v1, v3

    goto :goto_1

    :cond_3
    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mFailed:Z

    if-nez v0, :cond_6

    iput-boolean v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mInformedListeners:Z

    iget-object v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mListeners:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mListeners:Ljava/util/Vector;

    :cond_4
    :goto_2
    iget-boolean v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadedAssets:Z

    :cond_5
    :goto_3
    return v2

    :cond_6
    iput-boolean v3, p0, Lcom/dchoc/spriteobject/ServerBundle;->mFailed:Z

    iput v3, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    goto :goto_2

    :cond_7
    iget v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    invoke-direct {p0, v0}, Lcom/dchoc/spriteobject/ServerBundle;->loadFile(I)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-direct {p0}, Lcom/dchoc/spriteobject/ServerBundle;->loadNext()Z

    move-result v2

    goto :goto_3
.end method


# virtual methods
.method public addListener(Lcom/dchoc/spriteobject/ServerAssetListener;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mListeners:Ljava/util/Vector;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mListeners:Ljava/util/Vector;

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mListeners:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mInformedListeners:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleID:I

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/dchoc/spriteobject/ServerAssetListener;->assetBundleLoaded(IZ)V

    :cond_1
    return-void
.end method

.method public getID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleID:I

    return v0
.end method

.method public loadBundle()Z
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/spriteobject/ServerBundle;->loadNext()Z

    move-result v0

    return v0
.end method

.method public loaded()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    iget-object v1, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleAssets:[Ljava/lang/String;

    array-length v1, v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public percentageDataReceived(I)V
    .locals 0

    return-void
.end method

.method public responseCodeReceived(I)V
    .locals 0

    return-void
.end method

.method public responseReceived(Lcom/dchoc/toolkit/HTTPResponse;)V
    .locals 6

    const/4 v5, 0x1

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "ServerBundle response Received"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/dchoc/toolkit/HTTPResponse;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "... and it was OK"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/dchoc/toolkit/HTTPResponse;->getData()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mFileBundlePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleAssets:[Ljava/lang/String;

    iget v3, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/dchoc/iphonewrappers/FileWrapper;->fileExists(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/dchoc/spriteobject/ServerBundle;->mFileBundlePath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleAssets:[Ljava/lang/String;

    iget v4, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v0

    invoke-static {v1, v0}, Lcom/dchoc/iphonewrappers/FileWrapper;->saveFile(Ljava/lang/String;[B)Z

    :cond_0
    iget v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    iget-object v1, p0, Lcom/dchoc/spriteobject/ServerBundle;->mBundleAssets:[Ljava/lang/String;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/HTTPResponse;->getData()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-static {v0, v5}, Lcom/dchoc/spriteobject/DavinciUtilities;->readTextureBundleData(Lcom/dchoc/toolkit/IByteArray;Z)I

    :cond_1
    :goto_0
    iget v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mLoadingIndex:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/ServerBundle;->mInLoading:Z

    invoke-direct {p0}, Lcom/dchoc/spriteobject/ServerBundle;->loadNext()Z

    return-void

    :cond_2
    iput-boolean v5, p0, Lcom/dchoc/spriteobject/ServerBundle;->mFailed:Z

    goto :goto_0
.end method
