.class Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
.super Ljava/lang/Object;
.source "MenuGridView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Position"
.end annotation


# instance fields
.field public mItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

.field public mPosition:I

.field final synthetic this$1:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ILcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 0
    .param p2, "position"    # I
    .param p3, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 954
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;->this$1:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 955
    iput p2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;->mPosition:I

    .line 956
    iput-object p3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;->mItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 957
    return-void
.end method
