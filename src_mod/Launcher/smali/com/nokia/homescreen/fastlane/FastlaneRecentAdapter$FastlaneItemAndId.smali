.class Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;
.super Ljava/lang/Object;
.source "FastlaneRecentAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FastlaneItemAndId"
.end annotation


# instance fields
.field protected dataSize:I

.field protected flItem:Lcom/nokia/fastlane/FastlaneItem;

.field protected id:J


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 310
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$1;

    .prologue
    .line 310
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;-><init>()V

    return-void
.end method
