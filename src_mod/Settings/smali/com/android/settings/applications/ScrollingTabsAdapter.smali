.class public Lcom/android/settings/applications/ScrollingTabsAdapter;
.super Ljava/lang/Object;
.source "ScrollingTabsAdapter.java"

# interfaces
.implements Lcom/android/settings/applications/TabAdapter;


# static fields
.field private static final iconRes:[I


# instance fields
.field private final activity:Landroid/app/Activity;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 24
    const/4 v0, 0x5

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/settings/applications/ScrollingTabsAdapter;->iconRes:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f0200b0
        0x7f0200b2
        0x7f0200b1
        0x7f0200ae
        0x7f0200af
    .end array-data
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .param p1, "act"    # Landroid/app/Activity;

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/android/settings/applications/ScrollingTabsAdapter;->activity:Landroid/app/Activity;

    .line 29
    return-void
.end method


# virtual methods
.method public getView(I)Landroid/view/View;
    .locals 4
    .param p1, "position"    # I

    .prologue
    .line 33
    iget-object v2, p0, Lcom/android/settings/applications/ScrollingTabsAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    .line 34
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v2, 0x7f040088

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageButton;

    .line 36
    .local v1, "tab":Landroid/widget/ImageButton;
    sget-object v2, Lcom/android/settings/applications/ScrollingTabsAdapter;->iconRes:[I

    array-length v2, v2

    if-ge p1, v2, :cond_0

    .line 37
    sget-object v2, Lcom/android/settings/applications/ScrollingTabsAdapter;->iconRes:[I

    aget v2, v2, p1

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 40
    :cond_0
    return-object v1
.end method
