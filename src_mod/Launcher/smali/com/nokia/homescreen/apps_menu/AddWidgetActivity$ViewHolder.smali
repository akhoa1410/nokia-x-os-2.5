.class public Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;
.super Ljava/lang/Object;
.source "AddWidgetActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ViewHolder"
.end annotation


# instance fields
.field public iconView:Landroid/widget/ImageView;

.field public item:I

.field public labelView:Landroid/widget/TextView;

.field public sizeView:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;)V
    .locals 1

    .prologue
    .line 154
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    const/4 v0, -0x1

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->item:I

    return-void
.end method
