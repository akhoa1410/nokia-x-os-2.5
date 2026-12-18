.class Lcom/nokia/homescreen/HomescreenViewPager$1;
.super Ljava/lang/Thread;
.source "HomescreenViewPager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/HomescreenViewPager;->setWallpaperDimension()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/HomescreenViewPager;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/HomescreenViewPager;Ljava/lang/String;)V
    .locals 0
    .param p2, "x0"    # Ljava/lang/String;

    .prologue
    .line 63
    iput-object p1, p0, Lcom/nokia/homescreen/HomescreenViewPager$1;->this$0:Lcom/nokia/homescreen/HomescreenViewPager;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 66
    iget-object v0, p0, Lcom/nokia/homescreen/HomescreenViewPager$1;->this$0:Lcom/nokia/homescreen/HomescreenViewPager;

    invoke-static {v0}, Lcom/nokia/homescreen/HomescreenViewPager;->access$000(Lcom/nokia/homescreen/HomescreenViewPager;)Landroid/app/WallpaperManager;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/HomescreenViewPager$1;->this$0:Lcom/nokia/homescreen/HomescreenViewPager;

    iget v1, v1, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperWidth:I

    iget-object v2, p0, Lcom/nokia/homescreen/HomescreenViewPager$1;->this$0:Lcom/nokia/homescreen/HomescreenViewPager;

    iget v2, v2, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperHeight:I

    invoke-virtual {v0, v1, v2}, Landroid/app/WallpaperManager;->suggestDesiredDimensions(II)V

    .line 67
    return-void
.end method
