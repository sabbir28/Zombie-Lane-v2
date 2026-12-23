.class Lcom/dchoc/toolkit/M3GRenderingPlatform$State;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/toolkit/M3GRenderingPlatform;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "State"
.end annotation


# instance fields
.field public blurHeight:I

.field public blurWidth:I

.field public color:I

.field public colorModification:I

.field public context:Ljavax/microedition/lcdui/Graphics;

.field public filterMode:I

.field public pivotX:I

.field public pivotY:I

.field public renderMode:I

.field public rotation:I

.field public scaleX:I

.field public scaleY:I

.field final synthetic this$0:Lcom/dchoc/toolkit/M3GRenderingPlatform;

.field public transparentColorKey:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/M3GRenderingPlatform;)V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    iput-object p1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->this$0:Lcom/dchoc/toolkit/M3GRenderingPlatform;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->context:Ljavax/microedition/lcdui/Graphics;

    iput v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->pivotX:I

    iput v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->pivotY:I

    iput v2, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->scaleX:I

    iput v2, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->scaleY:I

    iput v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->rotation:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->color:I

    iput v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->transparentColorKey:I

    iput v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->colorModification:I

    iput v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->renderMode:I

    iput v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->filterMode:I

    iput v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->blurWidth:I

    iput v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->blurHeight:I

    return-void
.end method


# virtual methods
.method public copy(Lcom/dchoc/toolkit/M3GRenderingPlatform$State;)V
    .locals 1

    iget-object v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->context:Ljavax/microedition/lcdui/Graphics;

    iput-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->context:Ljavax/microedition/lcdui/Graphics;

    iget v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->pivotX:I

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->pivotX:I

    iget v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->pivotY:I

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->pivotY:I

    iget v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->scaleX:I

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->scaleX:I

    iget v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->scaleY:I

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->scaleY:I

    iget v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->rotation:I

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->rotation:I

    iget v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->color:I

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->color:I

    iget v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->transparentColorKey:I

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->transparentColorKey:I

    iget v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->colorModification:I

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->colorModification:I

    iget v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->renderMode:I

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->renderMode:I

    iget v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->filterMode:I

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->filterMode:I

    iget v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->blurWidth:I

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->blurWidth:I

    iget v0, p1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->blurHeight:I

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->blurHeight:I

    return-void
.end method
