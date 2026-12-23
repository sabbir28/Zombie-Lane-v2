.class public Lorg/alljoyn/bus/AuthListener$PasswordRequest;
.super Lorg/alljoyn/bus/AuthListener$AuthRequest;
.source "AuthListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/alljoyn/bus/AuthListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PasswordRequest"
.end annotation


# instance fields
.field private isNew:Z

.field private isOneTime:Z


# direct methods
.method constructor <init>(Lorg/alljoyn/bus/AuthListener$Credentials;ZZ)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/alljoyn/bus/AuthListener$AuthRequest;-><init>(Lorg/alljoyn/bus/AuthListener$1;)V

    iput-object p1, p0, Lorg/alljoyn/bus/AuthListener$PasswordRequest;->credentials:Lorg/alljoyn/bus/AuthListener$Credentials;

    iput-boolean p2, p0, Lorg/alljoyn/bus/AuthListener$PasswordRequest;->isNew:Z

    iput-boolean p3, p0, Lorg/alljoyn/bus/AuthListener$PasswordRequest;->isOneTime:Z

    return-void
.end method


# virtual methods
.method public isNewPassword()Z
    .locals 1

    iget-boolean v0, p0, Lorg/alljoyn/bus/AuthListener$PasswordRequest;->isNew:Z

    return v0
.end method

.method public isOneTimePassword()Z
    .locals 1

    iget-boolean v0, p0, Lorg/alljoyn/bus/AuthListener$PasswordRequest;->isOneTime:Z

    return v0
.end method

.method public setPassword([C)V
    .locals 2

    iget-object v0, p0, Lorg/alljoyn/bus/AuthListener$PasswordRequest;->credentials:Lorg/alljoyn/bus/AuthListener$Credentials;

    invoke-static {p1}, Lorg/alljoyn/bus/BusAttachment;->encode([C)[B

    move-result-object v1

    iput-object v1, v0, Lorg/alljoyn/bus/AuthListener$Credentials;->password:[B

    return-void
.end method
