.class public Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$NamesComparator;
.super Ljava/lang/Object;
.source "AddWidgetActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NamesComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;",
        ">;"
    }
.end annotation


# instance fields
.field private final mCollator:Ljava/text/Collator;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 297
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 298
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$NamesComparator;->mCollator:Ljava/text/Collator;

    return-void
.end method


# virtual methods
.method public final compare(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;)I
    .locals 3
    .param p1, "a"    # Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    .param p2, "b"    # Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    .prologue
    .line 302
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$NamesComparator;->mCollator:Ljava/text/Collator;

    iget-object v1, p1, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->label:Ljava/lang/String;

    iget-object v2, p2, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->label:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1
    .param p1, "x0"    # Ljava/lang/Object;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 297
    check-cast p1, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    .end local p1    # "x0":Ljava/lang/Object;
    check-cast p2, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$NamesComparator;->compare(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;)I

    move-result v0

    return v0
.end method
