.class final enum Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;
.super Ljava/lang/Enum;
.source "AppsMenuShortcutPhone.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "mAnimationDirection"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

.field public static final enum DIRECTION_IN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

.field public static final enum DIRECTION_OUT:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 45
    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    const-string v1, "DIRECTION_OUT"

    invoke-direct {v0, v1, v2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->DIRECTION_OUT:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    const-string v1, "DIRECTION_IN"

    invoke-direct {v0, v1, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->DIRECTION_IN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->DIRECTION_OUT:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    aput-object v1, v0, v2

    sget-object v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->DIRECTION_IN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    aput-object v1, v0, v3

    sput-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->$VALUES:[Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 45
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;
    .locals 1

    .prologue
    .line 45
    const-class v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    return-object v0
.end method

.method public static values()[Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;
    .locals 1

    .prologue
    .line 45
    sget-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->$VALUES:[Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    return-object v0
.end method
