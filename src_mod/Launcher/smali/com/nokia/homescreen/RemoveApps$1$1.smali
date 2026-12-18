.class Lcom/nokia/homescreen/RemoveApps$1$1;
.super Ljava/lang/Object;
.source "RemoveApps.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/RemoveApps$1;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/nokia/homescreen/RemoveApps$1;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/RemoveApps$1;)V
    .locals 0

    .prologue
    .line 110
    iput-object p1, p0, Lcom/nokia/homescreen/RemoveApps$1$1;->this$1:Lcom/nokia/homescreen/RemoveApps$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "arg0"    # Landroid/content/DialogInterface;
    .param p2, "arg1"    # I

    .prologue
    .line 114
    iget-object v0, p0, Lcom/nokia/homescreen/RemoveApps$1$1;->this$1:Lcom/nokia/homescreen/RemoveApps$1;

    iget-object v0, v0, Lcom/nokia/homescreen/RemoveApps$1;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-virtual {v0}, Lcom/nokia/homescreen/RemoveApps;->gotoHome()V

    .line 115
    return-void
.end method
