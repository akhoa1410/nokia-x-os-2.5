.class Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "FutureAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FutureAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewHolder"
.end annotation


# instance fields
.field public final mButtonHolder:Landroid/view/View;

.field public final mDecline:Landroid/widget/TextView;

.field public final mIcon:Landroid/widget/ImageView;

.field public final mJoin:Landroid/widget/TextView;

.field public final mLine1:Landroid/widget/TextView;

.field public final mLine2:Landroid/widget/TextView;

.field public final mMaybe:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    const v0, 0x7f080014

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mIcon:Landroid/widget/ImageView;

    .line 67
    const v0, 0x7f080015

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mLine1:Landroid/widget/TextView;

    .line 68
    const v0, 0x7f080016

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mLine2:Landroid/widget/TextView;

    .line 69
    const v0, 0x7f080017

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mButtonHolder:Landroid/view/View;

    .line 70
    const v0, 0x7f080018

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mJoin:Landroid/widget/TextView;

    .line 71
    const v0, 0x7f080019

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mMaybe:Landroid/widget/TextView;

    .line 73
    const v0, 0x7f08001a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mDecline:Landroid/widget/TextView;

    .line 75
    return-void
.end method
