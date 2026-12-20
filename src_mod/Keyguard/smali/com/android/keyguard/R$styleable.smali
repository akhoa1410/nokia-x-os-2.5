.class public final Lcom/android/keyguard/R$styleable;
.super Ljava/lang/Object;
.source "R.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final KeyguardSecurityViewFlipper_Layout:[I

.field public static final NumPadKey:[I

.field public static final PagedView:[I

.field public static final SwipeChallengeLayout_Layout:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x2

    .line 8359
    new-array v0, v1, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/keyguard/R$styleable;->KeyguardSecurityViewFlipper_Layout:[I

    .line 8406
    new-array v0, v1, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/android/keyguard/R$styleable;->NumPadKey:[I

    .line 8448
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lcom/android/keyguard/R$styleable;->PagedView:[I

    .line 8515
    new-array v0, v1, [I

    fill-array-data v0, :array_3

    sput-object v0, Lcom/android/keyguard/R$styleable;->SwipeChallengeLayout_Layout:[I

    return-void

    .line 8359
    nop

    :array_0
    .array-data 4
        0x7f010005
        0x7f010006
    .end array-data

    .line 8406
    :array_1
    .array-data 4
        0x7f010007
        0x7f010008
    .end array-data

    .line 8448
    :array_2
    .array-data 4
        0x7f010001
        0x7f010002
        0x7f010003
    .end array-data

    .line 8515
    :array_3
    .array-data 4
        0x7f010004
        0x7f010005
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
