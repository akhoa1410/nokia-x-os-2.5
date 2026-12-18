.class Lcom/nokia/homescreen/ApplicationAdapter;
.super Landroid/widget/ArrayAdapter;
.source "RemoveAppsAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Lcom/nokia/homescreen/RemoveApps$AppInfo;",
        ">;"
    }
.end annotation


# instance fields
.field private appsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/RemoveApps$AppInfo;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;

.field private packageManager:Landroid/content/pm/PackageManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/List;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "textViewResourceId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/RemoveApps$AppInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 33
    .local p3, "appsList":Ljava/util/List;, "Ljava/util/List<Lcom/nokia/homescreen/RemoveApps$AppInfo;>;"
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 34
    iput-object p1, p0, Lcom/nokia/homescreen/ApplicationAdapter;->context:Landroid/content/Context;

    .line 35
    iput-object p3, p0, Lcom/nokia/homescreen/ApplicationAdapter;->appsList:Ljava/util/List;

    .line 36
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/ApplicationAdapter;->packageManager:Landroid/content/pm/PackageManager;

    .line 37
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 46
    iget-object v0, p0, Lcom/nokia/homescreen/ApplicationAdapter;->appsList:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/ApplicationAdapter;->appsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getItem(I)Lcom/nokia/homescreen/RemoveApps$AppInfo;
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 51
    iget-object v0, p0, Lcom/nokia/homescreen/ApplicationAdapter;->appsList:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/ApplicationAdapter;->appsList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/RemoveApps$AppInfo;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "x0"    # I

    .prologue
    .line 27
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/ApplicationAdapter;->getItem(I)Lcom/nokia/homescreen/RemoveApps$AppInfo;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2
    .param p1, "position"    # I

    .prologue
    .line 56
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 10
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 61
    move-object v7, p2

    .line 62
    .local v7, "view":Landroid/view/View;
    if-nez v7, :cond_0

    .line 63
    iget-object v8, p0, Lcom/nokia/homescreen/ApplicationAdapter;->context:Landroid/content/Context;

    const-string v9, "layout_inflater"

    invoke-virtual {v8, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/LayoutInflater;

    .line 64
    .local v6, "layoutInflater":Landroid/view/LayoutInflater;
    const v8, 0x7f03000e

    const/4 v9, 0x0

    invoke-virtual {v6, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    .line 67
    .end local v6    # "layoutInflater":Landroid/view/LayoutInflater;
    :cond_0
    iget-object v8, p0, Lcom/nokia/homescreen/ApplicationAdapter;->appsList:Ljava/util/List;

    invoke-interface {v8, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/RemoveApps$AppInfo;

    .line 68
    .local v2, "data":Lcom/nokia/homescreen/RemoveApps$AppInfo;
    if-eqz v2, :cond_4

    .line 69
    const v8, 0x7f080023

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 70
    .local v0, "appName":Landroid/widget/TextView;
    const v8, 0x7f080022

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 71
    .local v4, "iconview":Landroid/widget/ImageView;
    const v8, 0x7f080024

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 73
    .local v1, "checkBox":Landroid/widget/CheckBox;
    if-eqz v0, :cond_2

    .line 74
    iget-object v8, v2, Lcom/nokia/homescreen/RemoveApps$AppInfo;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v9, p0, Lcom/nokia/homescreen/ApplicationAdapter;->packageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v8, v9}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 75
    .local v5, "label":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 76
    iget-object v8, v2, Lcom/nokia/homescreen/RemoveApps$AppInfo;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v5, v8, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    .line 78
    :cond_1
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    .end local v5    # "label":Ljava/lang/String;
    :cond_2
    if-eqz v4, :cond_3

    .line 81
    iget-object v8, v2, Lcom/nokia/homescreen/RemoveApps$AppInfo;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v9, p0, Lcom/nokia/homescreen/ApplicationAdapter;->packageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v8, v9}, Landroid/content/pm/PackageItemInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 82
    .local v3, "icon":Landroid/graphics/drawable/Drawable;
    if-eqz v3, :cond_3

    .line 83
    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 86
    .end local v3    # "icon":Landroid/graphics/drawable/Drawable;
    :cond_3
    if-eqz v1, :cond_4

    .line 87
    iget-boolean v8, v2, Lcom/nokia/homescreen/RemoveApps$AppInfo;->isChecked:Z

    invoke-virtual {v1, v8}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 90
    .end local v0    # "appName":Landroid/widget/TextView;
    .end local v1    # "checkBox":Landroid/widget/CheckBox;
    .end local v4    # "iconview":Landroid/widget/ImageView;
    :cond_4
    return-object v7
.end method

.method public setData(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/RemoveApps$AppInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 40
    .local p1, "appsList":Ljava/util/List;, "Ljava/util/List<Lcom/nokia/homescreen/RemoveApps$AppInfo;>;"
    iput-object p1, p0, Lcom/nokia/homescreen/ApplicationAdapter;->appsList:Ljava/util/List;

    .line 41
    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 42
    return-void
.end method
