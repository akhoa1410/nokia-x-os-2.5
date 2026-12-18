.class public Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;
.super Ljava/lang/Object;
.source "AppsListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_list/AppsListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "IconViewHolder"
.end annotation


# instance fields
.field heldIcon:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

.field valid:Z


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/apps_list/AppsListAdapter;)V
    .locals 1

    .prologue
    .line 166
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;->this$0:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;->valid:Z

    return-void
.end method
