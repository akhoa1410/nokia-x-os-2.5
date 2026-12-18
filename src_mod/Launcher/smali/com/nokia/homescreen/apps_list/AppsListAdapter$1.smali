.class Lcom/nokia/homescreen/apps_list/AppsListAdapter$1;
.super Landroid/util/LruCache;
.source "AppsListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_list/AppsListAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Lcom/nokia/homescreen/apps_menu/AppsMenuContent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache",
        "<",
        "Ljava/lang/Integer;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_list/AppsListAdapter;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_list/AppsListAdapter;I)V
    .locals 0
    .param p2, "x0"    # I

    .prologue
    .line 55
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$1;->this$0:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-direct {p0, p2}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected sizeOf(Ljava/lang/Integer;Landroid/graphics/Bitmap;)I
    .locals 1
    .param p1, "id"    # Ljava/lang/Integer;
    .param p2, "item"    # Landroid/graphics/Bitmap;

    .prologue
    .line 58
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result v0

    return v0
.end method

.method protected bridge synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1
    .param p1, "x0"    # Ljava/lang/Object;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 55
    check-cast p1, Ljava/lang/Integer;

    .end local p1    # "x0":Ljava/lang/Object;
    check-cast p2, Landroid/graphics/Bitmap;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/nokia/homescreen/apps_list/AppsListAdapter$1;->sizeOf(Ljava/lang/Integer;Landroid/graphics/Bitmap;)I

    move-result v0

    return v0
.end method
