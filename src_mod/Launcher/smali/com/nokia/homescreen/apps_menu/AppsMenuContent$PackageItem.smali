.class Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;
.super Ljava/lang/Object;
.source "AppsMenuContent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PackageItem"
.end annotation


# instance fields
.field public activity:Ljava/lang/String;

.field public color:I

.field public name:Ljava/lang/String;

.field public source:Ljava/lang/String;

.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0
    .param p2, "source"    # Ljava/lang/String;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "activity"    # Ljava/lang/String;
    .param p5, "color"    # I

    .prologue
    .line 1256
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .line 1257
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1258
    iput-object p2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;->source:Ljava/lang/String;

    .line 1259
    iput-object p3, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;->name:Ljava/lang/String;

    .line 1260
    iput-object p4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;->activity:Ljava/lang/String;

    .line 1261
    iput p5, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;->color:I

    .line 1262
    return-void
.end method
