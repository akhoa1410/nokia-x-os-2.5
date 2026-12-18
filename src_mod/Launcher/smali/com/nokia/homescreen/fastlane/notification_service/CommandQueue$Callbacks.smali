.class public interface abstract Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;
.super Ljava/lang/Object;
.source "CommandQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callbacks"
.end annotation


# virtual methods
.method public abstract notificationAdded(Landroid/service/notification/StatusBarNotification;)V
.end method

.method public abstract notificationRemoved(Landroid/service/notification/StatusBarNotification;)V
.end method
