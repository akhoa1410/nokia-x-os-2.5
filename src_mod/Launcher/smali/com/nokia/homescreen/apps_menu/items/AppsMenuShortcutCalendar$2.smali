.class Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar$2;
.super Ljava/lang/Object;
.source "AppsMenuShortcutCalendar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;)V
    .locals 0

    .prologue
    .line 49
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar$2;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 53
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar$2;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->updateDate()V

    .line 54
    return-void
.end method
