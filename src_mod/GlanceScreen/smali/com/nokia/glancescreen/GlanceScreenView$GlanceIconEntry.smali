.class Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;
.super Ljava/lang/Object;
.source "GlanceScreenView.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/glancescreen/GlanceScreenView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GlanceIconEntry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable",
        "<",
        "Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;",
        ">;"
    }
.end annotation


# instance fields
.field public mIcon:I

.field public mIconLevel:I

.field public mPkg:Ljava/lang/String;

.field public mWhen:J


# direct methods
.method public constructor <init>(Ljava/lang/String;IJI)V
    .locals 0
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "icon"    # I
    .param p3, "when"    # J
    .param p5, "level"    # I

    .prologue
    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 201
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mPkg:Ljava/lang/String;

    .line 202
    iput p2, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIcon:I

    .line 203
    iput-wide p3, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mWhen:J

    .line 204
    iput p5, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIconLevel:I

    .line 205
    return-void
.end method


# virtual methods
.method public compareTo(Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;)I
    .locals 5
    .param p1, "another"    # Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;

    .prologue
    const/4 v0, 0x0

    .line 224
    if-ne p0, p1, :cond_1

    .line 227
    :cond_0
    :goto_0
    return v0

    .line 225
    :cond_1
    iget-wide v1, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mWhen:J

    iget-wide v3, p1, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mWhen:J

    cmp-long v1, v1, v3

    if-eqz v1, :cond_0

    .line 226
    iget-wide v0, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mWhen:J

    iget-wide v2, p1, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mWhen:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    .line 227
    :cond_2
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 1
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 194
    check-cast p1, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->compareTo(Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;)I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 208
    if-ne p0, p1, :cond_1

    .line 217
    :cond_0
    :goto_0
    return v1

    .line 209
    :cond_1
    instance-of v3, p1, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;

    if-nez v3, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    move-object v0, p1

    .line 211
    check-cast v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;

    .line 212
    .local v0, "another":Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mPkg:Ljava/lang/String;

    if-nez v3, :cond_4

    iget-object v3, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mPkg:Ljava/lang/String;

    if-nez v3, :cond_4

    .line 213
    iget v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIcon:I

    iget v4, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIcon:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIconLevel:I

    iget v4, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIconLevel:I

    if-eq v3, v4, :cond_0

    :cond_3
    move v1, v2

    goto :goto_0

    .line 216
    :cond_4
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mPkg:Ljava/lang/String;

    if-eqz v3, :cond_5

    iget-object v3, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mPkg:Ljava/lang/String;

    if-nez v3, :cond_6

    :cond_5
    move v1, v2

    goto :goto_0

    .line 217
    :cond_6
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mPkg:Ljava/lang/String;

    iget-object v4, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mPkg:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    iget v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIcon:I

    iget v4, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIcon:I

    if-ne v3, v4, :cond_7

    iget v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIconLevel:I

    iget v4, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIconLevel:I

    if-eq v3, v4, :cond_0

    :cond_7
    move v1, v2

    goto :goto_0
.end method

.method public hashCode()I
    .locals 7

    .prologue
    .line 232
    const/4 v0, 0x7

    .line 233
    .local v0, "hash":I
    iget v1, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIconLevel:I

    add-int/lit16 v0, v1, 0xd9

    .line 234
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIcon:I

    add-int v0, v1, v2

    .line 235
    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mWhen:J

    iget-wide v4, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mWhen:J

    const/16 v6, 0x20

    ushr-long/2addr v4, v6

    xor-long/2addr v2, v4

    long-to-int v2, v2

    add-int v0, v1, v2

    .line 236
    mul-int/lit8 v2, v0, 0x1f

    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mPkg:Ljava/lang/String;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    :goto_0
    add-int v0, v2, v1

    .line 237
    return v0

    .line 236
    :cond_0
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mPkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    goto :goto_0
.end method
