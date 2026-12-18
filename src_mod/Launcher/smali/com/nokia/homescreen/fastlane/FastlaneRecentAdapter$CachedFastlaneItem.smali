.class Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;
.super Ljava/lang/Object;
.source "FastlaneRecentAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CachedFastlaneItem"
.end annotation


# instance fields
.field protected category:I

.field protected contentIntent:Landroid/app/PendingIntent;

.field protected dataSize:I

.field protected id:J

.field protected itemCachingSucceeded:Z

.field protected itemView:Landroid/view/View;


# direct methods
.method private constructor <init>()V
    .locals 1

    .prologue
    .line 316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 321
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->itemCachingSucceeded:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$1;

    .prologue
    .line 316
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;-><init>()V

    return-void
.end method
