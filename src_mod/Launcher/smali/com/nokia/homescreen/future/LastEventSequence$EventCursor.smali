.class public abstract Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;
.super Ljava/lang/Object;
.source "LastEventSequence.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/future/LastEventSequence;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "EventCursor"
.end annotation


# instance fields
.field protected mCursor:Landroid/database/Cursor;


# direct methods
.method public constructor <init>(Landroid/database/Cursor;)V
    .locals 0
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    .line 39
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .prologue
    .line 56
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 57
    return-void
.end method

.method abstract getBegin()J
.end method

.method abstract getDescription()Ljava/lang/String;
.end method

.method abstract getEnd()J
.end method

.method abstract getEventId()I
.end method

.method abstract getKey()J
.end method

.method abstract getLocation()Ljava/lang/String;
.end method

.method abstract getTitle()Ljava/lang/String;
.end method

.method public moveToFirst()Z
    .locals 1

    .prologue
    .line 60
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    return v0
.end method

.method public moveToNext()Z
    .locals 1

    .prologue
    .line 64
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    return v0
.end method
