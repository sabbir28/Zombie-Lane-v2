.class public interface abstract Lcom/dchoc/idead/social/ISocialListener;
.super Ljava/lang/Object;


# static fields
.field public static final RESPONSE_ERROR:I = 0x1

.field public static final RESPONSE_OK:I = 0x0

.field public static final TYPE_FACEBOOK:I = 0x1

.field public static final TYPE_GAME_CENTER:I = 0x0

.field public static final TYPE_TWITTER:I = 0x2


# virtual methods
.method public abstract connect(II)V
.end method

.method public abstract getAppFriends(ILjava/util/Vector;I)V
.end method

.method public abstract getFriends(ILjava/util/Vector;I)V
.end method

.method public abstract postToFeed(II)V
.end method
