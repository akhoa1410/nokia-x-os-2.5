.class Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;
.super Ljava/lang/Object;
.source "WidgetsManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/widgets/WidgetsManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "WidgetProperties"
.end annotation


# instance fields
.field public pinned:Z

.field public posX:I

.field public posY:I

.field public provider:Landroid/appwidget/AppWidgetProviderInfo;

.field public row:I

.field public useOverride:Z

.field public view:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

.field public widgetId:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .prologue
    .line 247
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 257
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->pinned:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/widgets/WidgetsManager$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/widgets/WidgetsManager$1;

    .prologue
    .line 247
    invoke-direct {p0}, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;-><init>()V

    return-void
.end method
