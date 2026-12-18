.class Lcom/android/settings/FastlaneDetailedSettings$1;
.super Ljava/lang/Object;
.source "FastlaneDetailedSettings.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/FastlaneDetailedSettings;->sortByValues(Ljava/util/Map;)Ljava/util/Map;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/FastlaneDetailedSettings;

.field final synthetic val$map:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcom/android/settings/FastlaneDetailedSettings;Ljava/util/Map;)V
    .locals 0

    .prologue
    .line 155
    iput-object p1, p0, Lcom/android/settings/FastlaneDetailedSettings$1;->this$0:Lcom/android/settings/FastlaneDetailedSettings;

    iput-object p2, p0, Lcom/android/settings/FastlaneDetailedSettings$1;->val$map:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1
    .param p1, "x0"    # Ljava/lang/Object;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 155
    check-cast p1, Ljava/lang/String;

    .end local p1    # "x0":Ljava/lang/Object;
    check-cast p2, Ljava/lang/String;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/android/settings/FastlaneDetailedSettings$1;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public compare(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3
    .param p1, "lhs"    # Ljava/lang/String;
    .param p2, "rhs"    # Ljava/lang/String;

    .prologue
    .line 158
    iget-object v1, p0, Lcom/android/settings/FastlaneDetailedSettings$1;->val$map:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/android/settings/FastlaneDetailedSettings$1;->val$map:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    .line 160
    .local v0, "compare":I
    if-nez v0, :cond_0

    .line 161
    const/4 v0, 0x1

    .line 163
    .end local v0    # "compare":I
    :cond_0
    return v0
.end method
