.class public abstract Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;
.super Ljava/lang/Object;
.source "FutureAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FutureAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ItemHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final sComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator",
            "<",
            "Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder",
            "<*>;>;"
        }
    .end annotation
.end field


# instance fields
.field private mData:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 79
    new-instance v0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder$1;

    invoke-direct {v0}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder$1;-><init>()V

    sput-object v0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->sComparator:Ljava/util/Comparator;

    return-void
.end method

.method constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 90
    .local p0, "this":Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;, "Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder<TT;>;"
    .local p1, "data":Ljava/lang/Object;, "TT;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->mData:Ljava/lang/Object;

    .line 92
    return-void
.end method


# virtual methods
.method getData()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .prologue
    .line 101
    .local p0, "this":Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;, "Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder<TT;>;"
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->mData:Ljava/lang/Object;

    return-object v0
.end method

.method abstract getStart()J
.end method

.method abstract onItemClick(Landroid/content/Context;)V
.end method

.method abstract refreshView(Landroid/content/Context;Landroid/view/View;)V
.end method
