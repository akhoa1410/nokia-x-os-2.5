.class Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$1;
.super Landroid/util/LruCache;
.source "FastlaneRecentAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache",
        "<",
        "Ljava/lang/Long;",
        "Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;I)V
    .locals 0
    .param p2, "x0"    # I

    .prologue
    .line 75
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$1;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-direct {p0, p2}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected sizeOf(Ljava/lang/Long;Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;)I
    .locals 1
    .param p1, "id"    # Ljava/lang/Long;
    .param p2, "item"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;

    .prologue
    .line 78
    iget v0, p2, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->dataSize:I

    return v0
.end method

.method protected bridge synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1
    .param p1, "x0"    # Ljava/lang/Object;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 75
    check-cast p1, Ljava/lang/Long;

    .end local p1    # "x0":Ljava/lang/Object;
    check-cast p2, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$1;->sizeOf(Ljava/lang/Long;Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;)I

    move-result v0

    return v0
.end method
