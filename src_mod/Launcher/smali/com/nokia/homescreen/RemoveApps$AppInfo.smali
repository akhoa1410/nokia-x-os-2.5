.class public Lcom/nokia/homescreen/RemoveApps$AppInfo;
.super Ljava/lang/Object;
.source "RemoveApps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/RemoveApps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AppInfo"
.end annotation


# instance fields
.field appInfo:Landroid/content/pm/ApplicationInfo;

.field isChecked:Z

.field final synthetic this$0:Lcom/nokia/homescreen/RemoveApps;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/RemoveApps;)V
    .locals 0

    .prologue
    .line 307
    iput-object p1, p0, Lcom/nokia/homescreen/RemoveApps$AppInfo;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
