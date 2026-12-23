.class public Lorg/alljoyn/bus/AuthListener$CertificateRequest;
.super Lorg/alljoyn/bus/AuthListener$AuthRequest;
.source "AuthListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/alljoyn/bus/AuthListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CertificateRequest"
.end annotation


# direct methods
.method constructor <init>(Lorg/alljoyn/bus/AuthListener$Credentials;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/alljoyn/bus/AuthListener$AuthRequest;-><init>(Lorg/alljoyn/bus/AuthListener$1;)V

    iput-object p1, p0, Lorg/alljoyn/bus/AuthListener$CertificateRequest;->credentials:Lorg/alljoyn/bus/AuthListener$Credentials;

    return-void
.end method


# virtual methods
.method public setCertificateChain(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lorg/alljoyn/bus/AuthListener$CertificateRequest;->credentials:Lorg/alljoyn/bus/AuthListener$Credentials;

    iput-object p1, v0, Lorg/alljoyn/bus/AuthListener$Credentials;->certificateChain:Ljava/lang/String;

    return-void
.end method
