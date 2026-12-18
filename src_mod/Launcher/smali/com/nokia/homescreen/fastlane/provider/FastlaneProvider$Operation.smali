.class final enum Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;
.super Ljava/lang/Enum;
.source "FastlaneProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Operation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

.field public static final enum DELETE:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

.field public static final enum INSERT:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 333
    new-instance v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    const-string v1, "INSERT"

    invoke-direct {v0, v1, v2}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;->INSERT:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    new-instance v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    const-string v1, "DELETE"

    invoke-direct {v0, v1, v3}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;->DELETE:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    .line 332
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    sget-object v1, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;->INSERT:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    aput-object v1, v0, v2

    sget-object v1, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;->DELETE:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    aput-object v1, v0, v3

    sput-object v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;->$VALUES:[Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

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
    .line 332
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;
    .locals 1

    .prologue
    .line 332
    const-class v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    return-object v0
.end method

.method public static values()[Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;
    .locals 1

    .prologue
    .line 332
    sget-object v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;->$VALUES:[Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    return-object v0
.end method
