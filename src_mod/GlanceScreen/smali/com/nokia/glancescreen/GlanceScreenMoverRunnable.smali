.class public Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;
.super Ljava/lang/Object;
.source "GlanceScreenMoverRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private mContentView:Landroid/view/View;

.field private final mHandler:Landroid/os/Handler;

.field private mMinX:I

.field private mMinY:I

.field private mSaverView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/os/Handler;)V
    .locals 0
    .param p1, "handler"    # Landroid/os/Handler;

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mHandler:Landroid/os/Handler;

    .line 29
    return-void
.end method


# virtual methods
.method public randomizeLocation()V
    .locals 10

    .prologue
    .line 53
    iget-object v5, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mContentView:Landroid/view/View;

    if-eqz v5, :cond_0

    iget-object v5, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mSaverView:Landroid/view/View;

    if-nez v5, :cond_1

    .line 79
    :cond_0
    :goto_0
    return-void

    .line 56
    :cond_1
    iget-object v5, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mContentView:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    iget-object v6, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mSaverView:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v6

    sub-int/2addr v5, v6

    iget v6, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mMinX:I

    sub-int/2addr v5, v6

    int-to-float v3, v5

    .line 57
    .local v3, "xrange":F
    iget-object v5, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mContentView:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    iget-object v6, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mSaverView:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v6

    sub-int/2addr v5, v6

    iget v6, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mMinY:I

    sub-int/2addr v5, v6

    int-to-float v4, v5

    .line 58
    .local v4, "yrange":F
    const-string v5, "GlanceScreenMoverRunnable"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mContentView.getWidth(): "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mContentView:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " mContentView.getHeight(): "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mContentView:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    const-string v5, "GlanceScreenMoverRunnable"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mSaverView.getWidth(): "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mSaverView:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " mSaverView.getHeight(): "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mSaverView:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    const-string v5, "GlanceScreenMoverRunnable"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mMinX: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mMinX:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " mMinY: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mMinY:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    const-string v5, "GlanceScreenMoverRunnable"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "xrange: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " yrange: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    iget v5, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mMinX:I

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    float-to-double v8, v3

    mul-double/2addr v6, v8

    double-to-int v6, v6

    add-int v1, v5, v6

    .line 67
    .local v1, "nextx":I
    iget-object v5, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mSaverView:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    div-int/lit8 v0, v5, 0x4

    .line 68
    .local v0, "minYMovement":I
    int-to-float v5, v0

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v4, v6

    cmpl-float v5, v5, v6

    if-lez v5, :cond_2

    const/4 v0, 0x0

    .line 69
    :cond_2
    const-string v5, "GlanceScreenMoverRunnable"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "minYMovement: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    :cond_3
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v5

    float-to-double v7, v4

    mul-double/2addr v5, v7

    double-to-int v2, v5

    .line 72
    .local v2, "nexty":I
    iget v5, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mMinY:I

    add-int/2addr v5, v2

    iget-object v6, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mSaverView:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getY()F

    move-result v6

    float-to-int v6, v6

    sub-int/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-lt v5, v0, :cond_3

    .line 73
    iget v5, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mMinY:I

    add-int/2addr v2, v5

    .line 75
    const-string v5, "GlanceScreenMoverRunnable"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "nextx: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " nexty: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    iget-object v5, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mSaverView:Landroid/view/View;

    int-to-float v6, v1

    invoke-virtual {v5, v6}, Landroid/view/View;->setX(F)V

    .line 78
    iget-object v5, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mSaverView:Landroid/view/View;

    int-to-float v6, v2

    invoke-virtual {v5, v6}, Landroid/view/View;->setY(F)V

    goto/16 :goto_0
.end method

.method public registerViews(Landroid/view/View;Landroid/view/View;II)V
    .locals 0
    .param p1, "contentView"    # Landroid/view/View;
    .param p2, "saverView"    # Landroid/view/View;
    .param p3, "minX"    # I
    .param p4, "minY"    # I

    .prologue
    .line 32
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mContentView:Landroid/view/View;

    .line 33
    iput-object p2, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mSaverView:Landroid/view/View;

    .line 34
    iput p3, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mMinX:I

    .line 35
    iput p4, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mMinY:I

    .line 36
    return-void
.end method

.method public run()V
    .locals 3

    .prologue
    const-wide/32 v1, 0xea60

    .line 40
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mContentView:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mSaverView:Landroid/view/View;

    if-nez v0, :cond_1

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 42
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 50
    :goto_0
    return-void

    .line 46
    :cond_1
    invoke-virtual {p0}, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->randomizeLocation()V

    .line 48
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 49
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method
