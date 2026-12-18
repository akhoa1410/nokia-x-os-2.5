.class final Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder$1;
.super Ljava/lang/Object;
.source "FutureAdapter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder",
        "<*>;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder",
            "<*>;",
            "Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder",
            "<*>;)I"
        }
    .end annotation

    .prologue
    .line 83
    .local p1, "lhs":Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;, "Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder<*>;"
    .local p2, "rhs":Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;, "Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder<*>;"
    invoke-virtual {p1}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->getStart()J

    move-result-wide v0

    .line 84
    .local v0, "lt":J
    invoke-virtual {p2}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->getStart()J

    move-result-wide v2

    .line 85
    .local v2, "rt":J
    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v4, 0x0

    :goto_0
    return v4

    :cond_0
    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    const/4 v4, -0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x1

    goto :goto_0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1
    .param p1, "x0"    # Ljava/lang/Object;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 79
    check-cast p1, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;

    .end local p1    # "x0":Ljava/lang/Object;
    check-cast p2, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder$1;->compare(Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;)I

    move-result v0

    return v0
.end method
