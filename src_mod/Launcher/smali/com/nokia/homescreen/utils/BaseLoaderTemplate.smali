.class public abstract Lcom/nokia/homescreen/utils/BaseLoaderTemplate;
.super Landroid/support/v4/content/AsyncTaskLoader;
.source "BaseLoaderTemplate.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/support/v4/content/AsyncTaskLoader",
        "<TD;>;"
    }
.end annotation


# instance fields
.field private mData:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TD;"
        }
    .end annotation
.end field

.field private mIsLoaded:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 33
    .local p0, "this":Lcom/nokia/homescreen/utils/BaseLoaderTemplate;, "Lcom/nokia/homescreen/utils/BaseLoaderTemplate<TD;>;"
    invoke-direct {p0, p1}, Landroid/support/v4/content/AsyncTaskLoader;-><init>(Landroid/content/Context;)V

    .line 34
    return-void
.end method


# virtual methods
.method public deliverResult(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TD;)V"
        }
    .end annotation

    .prologue
    .line 38
    .local p0, "this":Lcom/nokia/homescreen/utils/BaseLoaderTemplate;, "Lcom/nokia/homescreen/utils/BaseLoaderTemplate<TD;>;"
    .local p1, "data":Ljava/lang/Object;, "TD;"
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->isReset()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 40
    if-eqz p1, :cond_0

    .line 41
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->releaseResources(Ljava/lang/Object;)V

    .line 59
    :cond_0
    :goto_0
    return-void

    .line 47
    :cond_1
    iget-object v0, p0, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->mData:Ljava/lang/Object;

    .line 48
    .local v0, "oldData":Ljava/lang/Object;, "TD;"
    iput-object p1, p0, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->mData:Ljava/lang/Object;

    .line 49
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->mIsLoaded:Z

    .line 50
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->isStarted()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 53
    invoke-super {p0, p1}, Landroid/support/v4/content/Loader;->deliverResult(Ljava/lang/Object;)V

    .line 56
    :cond_2
    if-eqz v0, :cond_0

    if-eq v0, p1, :cond_0

    .line 57
    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->releaseResources(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public onCanceled(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TD;)V"
        }
    .end annotation

    .prologue
    .line 105
    .local p0, "this":Lcom/nokia/homescreen/utils/BaseLoaderTemplate;, "Lcom/nokia/homescreen/utils/BaseLoaderTemplate<TD;>;"
    .local p1, "data":Ljava/lang/Object;, "TD;"
    invoke-super {p0, p1}, Landroid/support/v4/content/AsyncTaskLoader;->onCanceled(Ljava/lang/Object;)V

    .line 108
    if-eqz p1, :cond_0

    .line 109
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->releaseResources(Ljava/lang/Object;)V

    .line 111
    :cond_0
    return-void
.end method

.method protected onReset()V
    .locals 1

    .prologue
    .line 91
    .local p0, "this":Lcom/nokia/homescreen/utils/BaseLoaderTemplate;, "Lcom/nokia/homescreen/utils/BaseLoaderTemplate<TD;>;"
    invoke-virtual {p0}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->onStopLoading()V

    .line 93
    iget-object v0, p0, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->mData:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 94
    iget-object v0, p0, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->mData:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->releaseResources(Ljava/lang/Object;)V

    .line 95
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->mData:Ljava/lang/Object;

    .line 97
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->mIsLoaded:Z

    .line 99
    invoke-virtual {p0}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->unregisterObservers()V

    .line 100
    return-void
.end method

.method protected onStartLoading()V
    .locals 1

    .prologue
    .line 63
    .local p0, "this":Lcom/nokia/homescreen/utils/BaseLoaderTemplate;, "Lcom/nokia/homescreen/utils/BaseLoaderTemplate<TD;>;"
    iget-boolean v0, p0, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->mIsLoaded:Z

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->mData:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->deliverResult(Ljava/lang/Object;)V

    .line 68
    :cond_0
    invoke-virtual {p0}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->registerObservers()V

    .line 69
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->takeContentChanged()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;->mIsLoaded:Z

    if-nez v0, :cond_2

    .line 74
    :cond_1
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->forceLoad()V

    .line 76
    :cond_2
    return-void
.end method

.method protected onStopLoading()V
    .locals 0

    .prologue
    .line 82
    .local p0, "this":Lcom/nokia/homescreen/utils/BaseLoaderTemplate;, "Lcom/nokia/homescreen/utils/BaseLoaderTemplate<TD;>;"
    invoke-virtual {p0}, Landroid/support/v4/content/AsyncTaskLoader;->cancelLoad()Z

    .line 86
    return-void
.end method

.method protected registerObservers()V
    .locals 0

    .prologue
    .line 130
    .local p0, "this":Lcom/nokia/homescreen/utils/BaseLoaderTemplate;, "Lcom/nokia/homescreen/utils/BaseLoaderTemplate<TD;>;"
    return-void
.end method

.method protected releaseResources(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TD;)V"
        }
    .end annotation

    .prologue
    .line 122
    .local p0, "this":Lcom/nokia/homescreen/utils/BaseLoaderTemplate;, "Lcom/nokia/homescreen/utils/BaseLoaderTemplate<TD;>;"
    .local p1, "data":Ljava/lang/Object;, "TD;"
    return-void
.end method

.method protected unregisterObservers()V
    .locals 0

    .prologue
    .line 138
    .local p0, "this":Lcom/nokia/homescreen/utils/BaseLoaderTemplate;, "Lcom/nokia/homescreen/utils/BaseLoaderTemplate<TD;>;"
    return-void
.end method
