.class public Lcom/nokia/homescreen/apps_list/AppsListItem;
.super Landroid/widget/LinearLayout;
.source "AppsListItem.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mData:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 26
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 27
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 28
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListItem;->mContext:Landroid/content/Context;

    .line 30
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_list/AppsListItem;->createView()V

    .line 31
    return-void
.end method

.method private createView()V
    .locals 3

    .prologue
    .line 42
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListItem;->mContext:Landroid/content/Context;

    const-string v2, "layout_inflater"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 43
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v1, 0x7f030018

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 44
    return-void
.end method


# virtual methods
.method public getData()Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 1

    .prologue
    .line 38
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListItem;->mData:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    return-object v0
.end method

.method public setData(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 0
    .param p1, "data"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 34
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListItem;->mData:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 35
    return-void
.end method
