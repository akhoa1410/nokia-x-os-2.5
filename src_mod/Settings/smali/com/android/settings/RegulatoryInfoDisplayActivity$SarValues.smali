.class Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;
.super Ljava/lang/Object;
.source "RegulatoryInfoDisplayActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/RegulatoryInfoDisplayActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SarValues"
.end annotation


# instance fields
.field private mMaxSarIcnirp:Ljava/lang/String;

.field private mMaxSarIndia:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/settings/RegulatoryInfoDisplayActivity;


# direct methods
.method private constructor <init>(Lcom/android/settings/RegulatoryInfoDisplayActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p2, "maxSarIcnirp"    # Ljava/lang/String;
    .param p3, "maxSarIndia"    # Ljava/lang/String;

    .prologue
    .line 117
    iput-object p1, p0, Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;->this$0:Lcom/android/settings/RegulatoryInfoDisplayActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    iput-object p2, p0, Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;->mMaxSarIcnirp:Ljava/lang/String;

    .line 119
    iput-object p3, p0, Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;->mMaxSarIndia:Ljava/lang/String;

    .line 120
    return-void
.end method

.method synthetic constructor <init>(Lcom/android/settings/RegulatoryInfoDisplayActivity;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/RegulatoryInfoDisplayActivity$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/android/settings/RegulatoryInfoDisplayActivity;
    .param p2, "x1"    # Ljava/lang/String;
    .param p3, "x2"    # Ljava/lang/String;
    .param p4, "x3"    # Lcom/android/settings/RegulatoryInfoDisplayActivity$1;

    .prologue
    .line 113
    invoke-direct {p0, p1, p2, p3}, Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;-><init>(Lcom/android/settings/RegulatoryInfoDisplayActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;

    .prologue
    .line 113
    iget-object v0, p0, Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;->mMaxSarIcnirp:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;

    .prologue
    .line 113
    iget-object v0, p0, Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;->mMaxSarIndia:Ljava/lang/String;

    return-object v0
.end method
