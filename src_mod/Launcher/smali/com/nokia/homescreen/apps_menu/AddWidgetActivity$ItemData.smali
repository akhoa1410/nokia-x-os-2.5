.class Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
.super Ljava/lang/Object;
.source "AddWidgetActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ItemData"
.end annotation


# instance fields
.field public cellHeight:I

.field public cellWidth:I

.field public iconUri:Landroid/net/Uri;

.field public label:Ljava/lang/String;

.field public provider:Ljava/lang/Object;

.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

.field public type:I


# direct methods
.method private constructor <init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;)V
    .locals 0

    .prologue
    .line 67
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;
    .param p2, "x1"    # Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;

    .prologue
    .line 67
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;-><init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;)V

    return-void
.end method
