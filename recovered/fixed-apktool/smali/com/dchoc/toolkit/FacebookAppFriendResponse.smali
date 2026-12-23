.class public Lcom/dchoc/toolkit/FacebookAppFriendResponse;
.super Lcom/dchoc/toolkit/FacebookResponse;


# instance fields
.field private appFriends:[Lcom/dchoc/toolkit/UserProfile;


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;I[Lcom/dchoc/toolkit/UserProfile;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/dchoc/toolkit/FacebookResponse;-><init>(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;I)V

    iput-object p3, p0, Lcom/dchoc/toolkit/FacebookAppFriendResponse;->appFriends:[Lcom/dchoc/toolkit/UserProfile;

    return-void
.end method


# virtual methods
.method public getFriends()[Lcom/dchoc/toolkit/UserProfile;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/FacebookAppFriendResponse;->appFriends:[Lcom/dchoc/toolkit/UserProfile;

    return-object v0
.end method
