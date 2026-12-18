.class Lcom/nokia/homescreen/future/LastEventSequence$EventData;
.super Ljava/lang/Object;
.source "LastEventSequence.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/future/LastEventSequence;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "EventData"
.end annotation


# instance fields
.field begin:J

.field description:Ljava/lang/String;

.field end:J

.field eventId:I

.field key:J

.field location:Ljava/lang/String;

.field needDelete:Z

.field needUpdate:Z

.field title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;)V
    .locals 2
    .param p1, "cw"    # Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;

    .prologue
    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    invoke-virtual {p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getKey()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->key:J

    .line 81
    invoke-virtual {p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getTitle()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->title:Ljava/lang/String;

    .line 82
    invoke-virtual {p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getBegin()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->begin:J

    .line 83
    invoke-virtual {p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getEnd()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->end:J

    .line 84
    invoke-virtual {p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getDescription()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->description:Ljava/lang/String;

    .line 85
    invoke-virtual {p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getEventId()I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->eventId:I

    .line 86
    invoke-virtual {p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getLocation()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->location:Ljava/lang/String;

    .line 87
    return-void
.end method


# virtual methods
.method checkUpdate(Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;)V
    .locals 8
    .param p1, "cw"    # Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;

    .prologue
    const/4 v7, 0x1

    .line 90
    invoke-virtual {p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getEnd()J

    move-result-wide v1

    .line 91
    .local v1, "newEnd":J
    iget-wide v5, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->end:J

    cmp-long v5, v5, v1

    if-eqz v5, :cond_0

    .line 92
    iput-wide v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->end:J

    .line 93
    iput-boolean v7, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->needUpdate:Z

    .line 95
    :cond_0
    invoke-virtual {p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getTitle()Ljava/lang/String;

    move-result-object v4

    .line 96
    .local v4, "newTitle":Ljava/lang/String;
    iget-object v5, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->title:Ljava/lang/String;

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->title:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 97
    :goto_0
    iput-object v4, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->title:Ljava/lang/String;

    .line 98
    iput-boolean v7, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->needUpdate:Z

    .line 100
    :cond_1
    invoke-virtual {p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getDescription()Ljava/lang/String;

    move-result-object v0

    .line 101
    .local v0, "newDescription":Ljava/lang/String;
    iget-object v5, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->description:Ljava/lang/String;

    if-eqz v5, :cond_5

    iget-object v5, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->description:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 103
    :goto_1
    iput-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->description:Ljava/lang/String;

    .line 104
    iput-boolean v7, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->needUpdate:Z

    .line 106
    :cond_2
    invoke-virtual {p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getLocation()Ljava/lang/String;

    move-result-object v3

    .line 107
    .local v3, "newLocation":Ljava/lang/String;
    iget-object v5, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->location:Ljava/lang/String;

    if-eqz v5, :cond_6

    iget-object v5, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->location:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 109
    :goto_2
    iput-object v3, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->location:Ljava/lang/String;

    .line 110
    iput-boolean v7, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->needUpdate:Z

    .line 112
    :cond_3
    return-void

    .line 96
    .end local v0    # "newDescription":Ljava/lang/String;
    .end local v3    # "newLocation":Ljava/lang/String;
    :cond_4
    if-eqz v4, :cond_1

    goto :goto_0

    .line 101
    .restart local v0    # "newDescription":Ljava/lang/String;
    :cond_5
    if-eqz v0, :cond_2

    goto :goto_1

    .line 107
    .restart local v3    # "newLocation":Ljava/lang/String;
    :cond_6
    if-eqz v3, :cond_3

    goto :goto_2
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .prologue
    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Event[Title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " eventId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->eventId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " begin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->begin:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " end="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->end:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " description="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " location="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->location:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
