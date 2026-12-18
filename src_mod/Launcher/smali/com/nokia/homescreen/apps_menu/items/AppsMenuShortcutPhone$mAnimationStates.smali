.class final enum Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;
.super Ljava/lang/Enum;
.source "AppsMenuShortcutPhone.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "mAnimationStates"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

.field public static final enum STATE_END:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

.field public static final enum STATE_MAIN_TO_SECOND_SCREEN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

.field public static final enum STATE_NONE:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

.field public static final enum STATE_SECOND_TO_MAIN_SCREEN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

.field public static final enum STATE_START:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 44
    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    const-string v1, "STATE_NONE"

    invoke-direct {v0, v1, v2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_NONE:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    const-string v1, "STATE_START"

    invoke-direct {v0, v1, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_START:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    const-string v1, "STATE_MAIN_TO_SECOND_SCREEN"

    invoke-direct {v0, v1, v4}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_MAIN_TO_SECOND_SCREEN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    const-string v1, "STATE_SECOND_TO_MAIN_SCREEN"

    invoke-direct {v0, v1, v5}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_SECOND_TO_MAIN_SCREEN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    const-string v1, "STATE_END"

    invoke-direct {v0, v1, v6}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_END:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_NONE:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    aput-object v1, v0, v2

    sget-object v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_START:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    aput-object v1, v0, v3

    sget-object v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_MAIN_TO_SECOND_SCREEN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    aput-object v1, v0, v4

    sget-object v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_SECOND_TO_MAIN_SCREEN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    aput-object v1, v0, v5

    sget-object v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_END:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    aput-object v1, v0, v6

    sput-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->$VALUES:[Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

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
    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;
    .locals 1

    .prologue
    .line 44
    const-class v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    return-object v0
.end method

.method public static values()[Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;
    .locals 1

    .prologue
    .line 44
    sget-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->$VALUES:[Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    return-object v0
.end method
