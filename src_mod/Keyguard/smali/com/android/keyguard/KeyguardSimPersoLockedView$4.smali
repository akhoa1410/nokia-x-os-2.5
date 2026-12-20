.class Lcom/android/keyguard/KeyguardSimPersoLockedView$4;
.super Ljava/lang/Object;
.source "KeyguardSimPersoLockedView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/KeyguardSimPersoLockedView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V
    .locals 0

    .prologue
    .line 237
    iput-object p1, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$4;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 240
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$4;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->access$200(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V

    .line 241
    return-void
.end method
