.class Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;
.super Ljava/lang/Object;
.source "AppsMenuContent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DatabaseItem"
.end annotation


# instance fields
.field public activity:Ljava/lang/String;

.field public id:I

.field public source:Ljava/lang/String;

.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

.field public valid:Z


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p2, "id"    # I
    .param p3, "source"    # Ljava/lang/String;
    .param p4, "activity"    # Ljava/lang/String;

    .prologue
    .line 1242
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .line 1243
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1240
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->valid:Z

    .line 1244
    iput p2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->id:I

    .line 1245
    iput-object p3, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->source:Ljava/lang/String;

    .line 1246
    iput-object p4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->activity:Ljava/lang/String;

    .line 1247
    return-void
.end method
