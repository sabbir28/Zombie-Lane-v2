.class Lcom/dchoc/DCiDead$AlljoynHandler$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/DCiDead$AlljoynHandler;->createPopupWindow(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/DCiDead$AlljoynHandler;

.field final synthetic val$popupWindow:Landroid/widget/PopupWindow;


# direct methods
.method constructor <init>(Lcom/dchoc/DCiDead$AlljoynHandler;Landroid/widget/PopupWindow;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/DCiDead$AlljoynHandler$4;->this$0:Lcom/dchoc/DCiDead$AlljoynHandler;

    iput-object p2, p0, Lcom/dchoc/DCiDead$AlljoynHandler$4;->val$popupWindow:Landroid/widget/PopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler$4;->val$popupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method
