.class Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;
.super Ljava/lang/Object;
.source "FastlaneProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "QueueItem"
.end annotation


# instance fields
.field public final identification:Ljava/lang/String;

.field public final operation:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;

.field public final uri:Landroid/net/Uri;

.field public final values:Landroid/content/ContentValues;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;Ljava/lang/String;Landroid/content/ContentValues;Landroid/net/Uri;)V
    .locals 0
    .param p2, "operation"    # Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;
    .param p3, "identification"    # Ljava/lang/String;
    .param p4, "values"    # Landroid/content/ContentValues;
    .param p5, "uri"    # Landroid/net/Uri;

    .prologue
    .line 312
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->this$0:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 313
    iput-object p2, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->operation:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    .line 314
    iput-object p3, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->identification:Ljava/lang/String;

    .line 315
    iput-object p4, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->values:Landroid/content/ContentValues;

    .line 316
    iput-object p5, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->uri:Landroid/net/Uri;

    .line 317
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3
    .param p1, "o"    # Ljava/lang/Object;

    .prologue
    .line 321
    if-ne p0, p1, :cond_0

    .line 322
    const/4 v1, 0x1

    .line 328
    :goto_0
    return v1

    .line 324
    :cond_0
    instance-of v1, p1, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;

    if-nez v1, :cond_1

    .line 325
    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    move-object v0, p1

    .line 327
    check-cast v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;

    .line 328
    .local v0, "lhs":Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->identification:Ljava/lang/String;

    iget-object v2, v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->identification:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0
.end method
