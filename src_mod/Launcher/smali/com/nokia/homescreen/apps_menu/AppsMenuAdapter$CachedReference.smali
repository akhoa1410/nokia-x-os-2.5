.class Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;
.super Ljava/lang/ref/WeakReference;
.source "AppsMenuAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CachedReference"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/ref/WeakReference",
        "<TT;>;"
    }
.end annotation


# instance fields
.field private mInvalid:Z


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 53
    .local p0, "this":Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;, "Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference<TT;>;"
    .local p1, "itm":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 54
    return-void
.end method


# virtual methods
.method public isInvalid()Z
    .locals 1

    .prologue
    .line 61
    .local p0, "this":Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;, "Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference<TT;>;"
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;->mInvalid:Z

    return v0
.end method

.method public setInvalid()V
    .locals 1

    .prologue
    .line 57
    .local p0, "this":Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;, "Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference<TT;>;"
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;->mInvalid:Z

    .line 58
    return-void
.end method
