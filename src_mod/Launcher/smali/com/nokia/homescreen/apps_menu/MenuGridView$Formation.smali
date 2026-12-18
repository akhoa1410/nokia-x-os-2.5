.class Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
.super Ljava/lang/Object;
.source "MenuGridView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/MenuGridView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Formation"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    }
.end annotation


# instance fields
.field private mBaseline:I

.field private mHeight:I

.field private mIndex:I

.field private final mItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;"
        }
    .end annotation
.end field

.field private mPositions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;",
            ">;"
        }
    .end annotation
.end field

.field private prevFormation:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

.field private tempRow:Z

.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 946
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 942
    iput v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    .line 943
    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tempRow:Z

    .line 947
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    .line 948
    return-void
.end method

.method static synthetic access$1002(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;I)I
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .param p1, "x1"    # I

    .prologue
    .line 937
    iput p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    return p1
.end method

.method static synthetic access$1102(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;I)I
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .param p1, "x1"    # I

    .prologue
    .line 937
    iput p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mIndex:I

    return p1
.end method

.method static synthetic access$1200(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .prologue
    .line 937
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tempRow:Z

    return v0
.end method

.method static synthetic access$1202(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .param p1, "x1"    # Z

    .prologue
    .line 937
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tempRow:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)Ljava/util/ArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .prologue
    .line 937
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    return-object v0
.end method

.method private arrangeItemsFromPositions(Landroid/graphics/Rect;)V
    .locals 8
    .param p1, "areaOfNew"    # Landroid/graphics/Rect;

    .prologue
    .line 1222
    const/4 v1, 0x0

    .line 1223
    .local v1, "height":I
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mPositions:Ljava/util/ArrayList;

    if-eqz v5, :cond_4

    .line 1224
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 1225
    if-eqz p1, :cond_0

    .line 1228
    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    const-string v5, ""

    invoke-direct {v0, v5}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Ljava/lang/String;)V

    .line 1229
    .local v0, "empty":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v5

    iput v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 1230
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v5

    iput v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 1231
    iget v5, p1, Landroid/graphics/Rect;->left:I

    iput v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 1232
    iget v5, p1, Landroid/graphics/Rect;->top:I

    iput v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 1233
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1234
    iget v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v6, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int v1, v5, v6

    .line 1237
    .end local v0    # "empty":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_0
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mPositions:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v2, v5, :cond_3

    .line 1238
    invoke-direct {p0, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getItemInPosition(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v3

    .line 1239
    .local v3, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v3, :cond_2

    .line 1240
    invoke-direct {p0, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->foundEmptySpace(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Landroid/graphics/Point;

    move-result-object v4

    .line 1241
    .local v4, "space":Landroid/graphics/Point;
    iget v5, v4, Landroid/graphics/Point;->x:I

    iput v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 1242
    iget v5, v4, Landroid/graphics/Point;->y:I

    iput v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 1243
    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v6, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int/2addr v5, v6

    if-le v5, v1, :cond_1

    .line 1244
    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v6, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int v1, v5, v6

    .line 1246
    :cond_1
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1237
    .end local v4    # "space":Landroid/graphics/Point;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1248
    :cond_2
    const-string v5, "MenuGridView"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "arrangeItemsFromPositions, no item in position "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 1251
    .end local v3    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_3
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$4100(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v5

    mul-int/2addr v5, v1

    iput v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    .line 1252
    if-eqz p1, :cond_4

    .line 1254
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1257
    .end local v2    # "i":I
    :cond_4
    return-void
.end method

.method private foundEmptySpace(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Landroid/graphics/Point;
    .locals 7
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v6}, Lcom/nokia/homescreen/views/ContentView;->getColumns()I

    move-result v6

    .line 1063
    const/4 v0, 0x0

    .line 1064
    .local v0, "emptyPlace":Landroid/graphics/Point;
    const/4 v3, 0x0

    .line 1065
    .local v3, "spaceFound":Z
    const/4 v2, 0x0

    .line 1066
    .local v2, "row":I
    :goto_0
    if-nez v3, :cond_2

    .line 1067
    const/4 v1, 0x0

    .local v1, "n":I
    :goto_1
    if-ge v1, v6, :cond_0

    .line 1068
    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget v5, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-direct {p0, v1, v2, v4, v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->itemInArea(IIII)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v4

    if-nez v4, :cond_1

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v4, v1

    if-gt v4, v6, :cond_1

    .line 1070
    new-instance v0, Landroid/graphics/Point;

    .end local v0    # "emptyPlace":Landroid/graphics/Point;
    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    .line 1071
    .restart local v0    # "emptyPlace":Landroid/graphics/Point;
    const/4 v3, 0x1

    .line 1075
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1067
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1077
    .end local v1    # "n":I
    :cond_2
    return-object v0
.end method

.method private getItemInPos(II)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 3
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 1270
    const/4 v1, 0x0

    .local v1, "n":I
    :goto_0
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1271
    invoke-virtual {p0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->get(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    .line 1272
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget v2, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    if-ne v2, p1, :cond_0

    iget v2, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    if-ne v2, p2, :cond_0

    .line 1276
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :goto_1
    return-object v0

    .line 1270
    .restart local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1276
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method private getItemInPosition(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 3
    .param p1, "pos"    # I

    .prologue
    .line 1211
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mPositions:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 1212
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mPositions:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;

    .line 1213
    .local v1, "ret":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    iget v2, v1, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;->mPosition:I

    if-ne v2, p1, :cond_0

    .line 1214
    iget-object v2, v1, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;->mItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 1217
    .end local v1    # "ret":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    :goto_1
    return-object v2

    .line 1211
    .restart local v1    # "ret":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1217
    .end local v1    # "ret":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    :cond_1
    const/4 v2, 0x0

    goto :goto_1
.end method

.method private getItemPosition(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)I
    .locals 4
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 1201
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mPositions:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 1202
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mPositions:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;

    .line 1203
    .local v1, "pos":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    if-eqz v1, :cond_0

    iget-object v2, v1, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;->mItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;->mItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v2, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    if-ne v2, v3, :cond_0

    .line 1204
    iget v2, v1, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;->mPosition:I

    .line 1207
    .end local v1    # "pos":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    :goto_1
    return v2

    .line 1201
    .restart local v1    # "pos":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1207
    .end local v1    # "pos":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    :cond_1
    const/4 v2, -0x1

    goto :goto_1
.end method

.method private itemInArea(IIII)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 6
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .prologue
    .line 1280
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->itemInArea(IIIILcom/nokia/homescreen/apps_menu/items/ItemStructure;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    return-object v0
.end method

.method private itemInArea(IIIILcom/nokia/homescreen/apps_menu/items/ItemStructure;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 9
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I
    .param p5, "exclude"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 1284
    new-instance v3, Landroid/graphics/Rect;

    add-int v4, p1, p3

    add-int v5, p2, p4

    invoke-direct {v3, p1, p2, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1285
    .local v3, "rect":Landroid/graphics/Rect;
    const/4 v2, 0x0

    .local v2, "n":I
    :goto_0
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_3

    .line 1286
    invoke-virtual {p0, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->get(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    .line 1287
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz p5, :cond_0

    iget v4, p5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    iget v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    if-eq v4, v5, :cond_2

    .line 1288
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    iget v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v6, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v7, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v6, v7

    iget v7, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v8, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int/2addr v7, v8

    invoke-direct {v1, v4, v5, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1290
    .local v1, "itemRect":Landroid/graphics/Rect;
    invoke-static {v3, v1}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3, v1}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v1, v3}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1297
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v1    # "itemRect":Landroid/graphics/Rect;
    :cond_1
    :goto_1
    return-object v0

    .line 1285
    .restart local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1297
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_3
    const/4 v0, 0x0

    goto :goto_1
.end method

.method private snapPositionToGrid(II)I
    .locals 4
    .param p1, "pos"    # I
    .param p2, "length"    # I

    .prologue
    .line 1261
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$4200(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v2

    mul-int/2addr v2, p2

    div-int/lit8 v2, v2, 0x2

    sub-int v2, p1, v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$4300(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v3

    int-to-float v3, v3

    div-float v0, v2, v3

    .line 1262
    .local v0, "floatPos":F
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 1263
    .local v1, "retVal":I
    if-gez v1, :cond_0

    .line 1264
    const/4 v1, 0x0

    .line 1266
    :cond_0
    return v1
.end method


# virtual methods
.method public add(ILcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 2
    .param p1, "index"    # I
    .param p2, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 1024
    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gt p1, v0, :cond_0

    .line 1025
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1026
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3202(Lcom/nokia/homescreen/apps_menu/MenuGridView;Z)Z

    .line 1028
    :cond_0
    return-void
.end method

.method public add(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 1
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 1020
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->add(ILcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 1021
    return-void
.end method

.method public arrange(I)V
    .locals 14
    .param p1, "baseline"    # I

    .prologue
    .line 1083
    iput p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mBaseline:I

    .line 1084
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 1085
    .local v9, "overLappingOnes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tempRow:Z

    if-nez v0, :cond_6

    .line 1086
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v10

    .line 1087
    .local v10, "size":I
    const/4 v6, 0x0

    .line 1089
    .local v6, "height":I
    const/4 v8, 0x0

    .local v8, "n":I
    :goto_0
    if-ge v8, v10, :cond_2

    .line 1090
    invoke-virtual {p0, v8}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->get(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v5

    .line 1091
    .local v5, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget v1, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v2, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v3, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget v4, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->itemInArea(IIIILcom/nokia/homescreen/apps_menu/items/ItemStructure;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    if-nez v0, :cond_1

    iget v0, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v1, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v1}, Lcom/nokia/homescreen/views/ContentView;->getColumns()I

    move-result v1

    if-gt v0, v1, :cond_1

    .line 1092
    iget v0, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v1, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int/2addr v0, v1

    if-le v0, v6, :cond_0

    .line 1093
    iget v0, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v1, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int v6, v0, v1

    .line 1095
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3500(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Landroid/util/SparseArray;

    move-result-object v0

    iget v1, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    new-instance v2, Landroid/graphics/Point;

    iget v3, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3300(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v4

    mul-int/2addr v3, v4

    iget v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mBaseline:I

    iget v12, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget-object v13, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v13}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3400(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v13

    mul-int/2addr v12, v13

    add-int/2addr v4, v12

    invoke-direct {v2, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1089
    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 1098
    :cond_1
    const-string v0, "MenuGridView"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Formation:arrange in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " item id "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " overlaps others!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1099
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1103
    .end local v5    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_2
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_2
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v7, v0, :cond_3

    .line 1104
    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 1105
    .restart local v5    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1103
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 1108
    .end local v5    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_3
    const/4 v7, 0x0

    :goto_3
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v7, v0, :cond_5

    .line 1112
    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 1113
    .restart local v5    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    invoke-direct {p0, v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->foundEmptySpace(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Landroid/graphics/Point;

    move-result-object v11

    .line 1114
    .local v11, "space":Landroid/graphics/Point;
    iget v0, v11, Landroid/graphics/Point;->x:I

    iput v0, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 1115
    iget v0, v11, Landroid/graphics/Point;->y:I

    iput v0, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 1116
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1117
    iget v0, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v1, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int/2addr v0, v1

    if-le v0, v6, :cond_4

    .line 1118
    iget v0, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v1, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int v6, v0, v1

    .line 1120
    :cond_4
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3800(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Landroid/util/SparseArray;

    move-result-object v0

    iget v1, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    new-instance v2, Landroid/graphics/Point;

    iget v3, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3600(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v4

    mul-int/2addr v3, v4

    iget v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mBaseline:I

    iget v12, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget-object v13, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v13}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3700(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v13

    mul-int/2addr v12, v13

    add-int/2addr v4, v12

    invoke-direct {v2, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1108
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 1122
    .end local v5    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v11    # "space":Landroid/graphics/Point;
    :cond_5
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    if-nez v0, :cond_6

    .line 1123
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3900(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v0

    mul-int/2addr v0, v6

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    .line 1126
    .end local v6    # "height":I
    .end local v7    # "i":I
    .end local v8    # "n":I
    .end local v10    # "size":I
    :cond_6
    return-void
.end method

.method public checkFreeSpace(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;IILandroid/graphics/Point;Z)I
    .locals 5
    .param p1, "newItem"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "insertPoint"    # Landroid/graphics/Point;
    .param p5, "force"    # Z

    .prologue
    .line 1305
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getBaseline()I

    move-result v3

    sub-int/2addr p3, v3

    .line 1307
    iget-boolean v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tempRow:Z

    if-eqz v3, :cond_1

    if-ltz p3, :cond_0

    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    add-int/lit8 v3, v3, 0x18

    if-le p3, v3, :cond_1

    .line 1308
    :cond_0
    const/4 p3, 0x0

    .line 1310
    :cond_1
    if-nez p5, :cond_3

    iget-boolean v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tempRow:Z

    if-nez v3, :cond_3

    .line 1311
    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    if-le p3, v3, :cond_2

    .line 1313
    const/4 v3, 0x2

    .line 1339
    :goto_0
    return v3

    .line 1314
    :cond_2
    const/16 v3, 0x18

    if-ge p3, v3, :cond_3

    .line 1316
    const/4 v3, 0x3

    goto :goto_0

    .line 1320
    :cond_3
    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    invoke-direct {p0, p2, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->snapPositionToGrid(II)I

    move-result v1

    .line 1321
    .local v1, "posX":I
    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-direct {p0, p3, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->snapPositionToGrid(II)I

    move-result v2

    .line 1323
    .local v2, "posY":I
    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v3, v1

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v4}, Lcom/nokia/homescreen/views/ContentView;->getColumns()I

    move-result v4

    if-le v3, v4, :cond_4

    .line 1325
    sub-int/2addr v3, v4

    sub-int/2addr v1, v3

    if-gez v1, :cond_4

    const/4 v1, 0x0

    .line 1329
    :cond_4
    iget-boolean v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tempRow:Z

    if-nez v3, :cond_5

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->itemInArea(IIII)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 1331
    new-instance v0, Landroid/graphics/Rect;

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v3, v1

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int/2addr v4, v2

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1332
    .local v0, "area":Landroid/graphics/Rect;
    invoke-direct {p0, v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->arrangeItemsFromPositions(Landroid/graphics/Rect;)V

    .line 1334
    .end local v0    # "area":Landroid/graphics/Rect;
    :cond_5
    if-eqz p4, :cond_6

    .line 1335
    iput v1, p4, Landroid/graphics/Point;->x:I

    .line 1336
    iput v2, p4, Landroid/graphics/Point;->y:I

    .line 1339
    :cond_6
    const/4 v3, 0x1

    goto :goto_0
.end method

.method public get(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 1
    .param p1, "pos"    # I

    .prologue
    .line 1031
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getBaseline()I
    .locals 1

    .prologue
    .line 1011
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mBaseline:I

    return v0
.end method

.method public getHeight()I
    .locals 1

    .prologue
    .line 1162
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    add-int/lit8 v0, v0, 0x18

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getIndex()I
    .locals 1

    .prologue
    .line 1007
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mIndex:I

    return v0
.end method

.method public initPositions()V
    .locals 10

    .prologue
    const/4 v9, -0x1

    .line 1168
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mPositions:Ljava/util/ArrayList;

    .line 1169
    const/4 v1, 0x0

    .local v1, "n":I
    :goto_0
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v1, v6, :cond_0

    .line 1170
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mPositions:Ljava/util/ArrayList;

    new-instance v7, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;

    const/4 v8, 0x0

    invoke-direct {v7, p0, v9, v8}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;-><init>(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ILcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1169
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1172
    :cond_0
    const/4 v3, 0x0

    .line 1173
    .local v3, "position":I
    const/4 v5, 0x0

    .local v5, "y":I
    :goto_1
    iget v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v7}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$4000(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v7

    div-int/2addr v6, v7

    if-ge v5, v6, :cond_3

    .line 1174
    const/4 v4, 0x0

    .local v4, "x":I
    :goto_2
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v6}, Lcom/nokia/homescreen/views/ContentView;->getColumns()I

    move-result v6

    if-ge v4, v6, :cond_2

    .line 1175
    invoke-direct {p0, v4, v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getItemInPos(II)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    .line 1176
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v0, :cond_1

    .line 1177
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mPositions:Ljava/util/ArrayList;

    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;

    .line 1178
    .local v2, "pos":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    iput-object v0, v2, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;->mItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 1179
    iput v3, v2, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;->mPosition:I

    .line 1180
    add-int/lit8 v3, v3, 0x1

    .line 1174
    .end local v2    # "pos":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 1173
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1185
    .end local v4    # "x":I
    :cond_3
    const/4 v1, 0x0

    :goto_3
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v1, v6, :cond_5

    .line 1186
    invoke-virtual {p0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->get(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    .line 1187
    .restart local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v0, :cond_4

    .line 1188
    invoke-direct {p0, v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getItemPosition(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)I

    move-result v6

    if-ne v6, v9, :cond_4

    .line 1190
    const-string v6, "MenuGridView"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "initPositions, item "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " had no position"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1191
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mPositions:Ljava/util/ArrayList;

    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;

    .line 1192
    .restart local v2    # "pos":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    iput-object v0, v2, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;->mItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 1193
    iput v3, v2, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;->mPosition:I

    .line 1194
    add-int/lit8 v3, v3, 0x1

    .line 1185
    .end local v2    # "pos":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation$Position;
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 1198
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_5
    return-void
.end method

.method public insert(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;IIZ)I
    .locals 11
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "force"    # Z

    .prologue
    const/4 v9, 0x3

    const/4 v5, 0x1

    const/4 v10, 0x0

    .line 1370
    if-nez p4, :cond_1

    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tempRow:Z

    if-eqz v0, :cond_1

    .line 1371
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getBaseline()I

    move-result v0

    sub-int v8, p3, v0

    .line 1372
    .local v8, "tempY":I
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$4400(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v1

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    sub-int v7, v8, v0

    .line 1373
    .local v7, "itemTopY":I
    if-gez v7, :cond_0

    move v5, v9

    .line 1405
    .end local v7    # "itemTopY":I
    .end local v8    # "tempY":I
    :goto_0
    return v5

    .line 1376
    .restart local v7    # "itemTopY":I
    .restart local v8    # "tempY":I
    :cond_0
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$4500(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v1

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    add-int v6, v8, v0

    .line 1377
    .local v6, "itemBottomY":I
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getHeight()I

    move-result v0

    if-le v6, v0, :cond_1

    .line 1378
    const/4 v5, 0x2

    goto :goto_0

    .line 1382
    .end local v6    # "itemBottomY":I
    .end local v7    # "itemTopY":I
    .end local v8    # "tempY":I
    :cond_1
    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    .local v4, "pos":Landroid/graphics/Point;
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 1383
    invoke-virtual/range {v0 .. v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->checkFreeSpace(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;IILandroid/graphics/Point;Z)I

    .line 1384
    iget v0, v4, Landroid/graphics/Point;->x:I

    iput v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 1385
    iget v0, v4, Landroid/graphics/Point;->y:I

    iput v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 1386
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mIndex:I

    iput v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 1387
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tempRow:Z

    if-eqz v0, :cond_2

    .line 1390
    iput-boolean v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tempRow:Z

    .line 1391
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2302(Lcom/nokia/homescreen/apps_menu/MenuGridView;I)I

    .line 1392
    iput v10, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 1393
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v1}, Lcom/nokia/homescreen/views/ContentView;->getColumns()I

    move-result v1

    if-le v0, v1, :cond_2

    .line 1395
    sub-int/2addr v0, v1

    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    sub-int/2addr v1, v0

    if-gez v1, :cond_fix_ins

    const/4 v1, 0x0

    :cond_fix_ins
    iput v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 1398
    :cond_2
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1401
    iput v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    .line 1402
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->prevFormation:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 1403
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->removeEmptyRows()V

    .line 1404
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0, v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3202(Lcom/nokia/homescreen/apps_menu/MenuGridView;Z)Z

    goto :goto_0
.end method

.method public insertToTop(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;I)V
    .locals 6
    .param p1, "newItem"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "x"    # I

    .prologue
    const/4 v5, 0x0

    .line 1345
    const/4 v1, 0x0

    .local v1, "n":I
    :goto_0
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 1346
    invoke-virtual {p0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->get(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    .line 1347
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget v2, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int/2addr v2, v3

    iput v2, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 1345
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1349
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_0
    iput v5, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 1350
    iget v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    invoke-direct {p0, p2, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->snapPositionToGrid(II)I

    move-result v2

    iput v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 1351
    iget v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mIndex:I

    iput v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 1353
    iget v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v3}, Lcom/nokia/homescreen/views/ContentView;->getColumns()I

    move-result v3

    if-le v2, v3, :cond_1

    .line 1355
    sub-int/2addr v2, v3

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    sub-int/2addr v3, v2

    if-gez v3, :cond_fix_top

    const/4 v3, 0x0

    :cond_fix_top
    iput v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 1357
    :cond_1
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1358
    iput v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    .line 1359
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->prevFormation:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 1360
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3202(Lcom/nokia/homescreen/apps_menu/MenuGridView;Z)Z

    .line 1361
    return-void
.end method

.method public isEmptyRowInEnd(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Z
    .locals 4
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    const/4 v0, 0x0

    .line 1424
    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$4600(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v2

    mul-int/2addr v1, v2

    iget v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    if-ne v1, v2, :cond_0

    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v2}, Lcom/nokia/homescreen/views/ContentView;->getColumns()I

    move-result v2

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->itemInArea(IIII)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1426
    iput v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    .line 1427
    const/4 v0, 0x1

    .line 1429
    :cond_0
    return v0
.end method

.method public isEmptyRowInStart(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Z
    .locals 3
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    const/4 v0, 0x0

    .line 1434
    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v1}, Lcom/nokia/homescreen/views/ContentView;->getColumns()I

    move-result v1

    iget v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-direct {p0, v0, v0, v1, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->itemInArea(IIII)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1436
    iput v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    .line 1437
    const/4 v0, 0x1

    .line 1439
    :cond_0
    return v0
.end method

.method public remove(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 2
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 1410
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1411
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3202(Lcom/nokia/homescreen/apps_menu/MenuGridView;Z)Z

    .line 1412
    return-void
.end method

.method public removeEmptyRows()V
    .locals 8

    .prologue
    .line 1036
    const/4 v2, 0x0

    .line 1037
    .local v2, "maxY":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v0, v5, :cond_1

    .line 1038
    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->get(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v1

    .line 1039
    .local v1, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    if-le v5, v2, :cond_0

    .line 1040
    iget v2, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 1037
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1043
    .end local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_1
    const/4 v4, 0x0

    .line 1044
    .local v4, "y":I
    const/4 v3, 0x1

    .line 1045
    .local v3, "someMoved":Z
    :cond_2
    :goto_1
    if-ge v4, v2, :cond_5

    if-eqz v3, :cond_5

    .line 1046
    const/4 v5, 0x0

    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v6}, Lcom/nokia/homescreen/views/ContentView;->getColumns()I

    move-result v6

    const/4 v7, 0x1

    invoke-direct {p0, v5, v4, v6, v7}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->itemInArea(IIII)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v5

    if-nez v5, :cond_4

    .line 1048
    const/4 v3, 0x0

    .line 1049
    const/4 v0, 0x0

    :goto_2
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v0, v5, :cond_2

    .line 1050
    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->get(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v1

    .line 1051
    .restart local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    if-le v5, v4, :cond_3

    .line 1052
    iget v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 1053
    const/4 v3, 0x1

    .line 1049
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1057
    .end local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1060
    :cond_5
    return-void
.end method

.method public returnToOriginal()V
    .locals 6

    .prologue
    .line 963
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->prevFormation:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    if-eqz v4, :cond_5

    .line 965
    iget-boolean v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tempRow:Z

    if-nez v4, :cond_0

    .line 967
    const/4 v4, 0x0

    iput v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    .line 969
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v0, v4, :cond_4

    .line 970
    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->get(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v1

    .line 971
    .local v1, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    const/4 v3, 0x0

    .line 972
    .local v3, "stored":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v1, :cond_1

    .line 973
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_1
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->prevFormation:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    iget-object v4, v4, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_1

    .line 974
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->prevFormation:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-virtual {v4, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->get(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v3

    .line 975
    if-eqz v3, :cond_3

    iget v4, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    if-ne v4, v5, :cond_3

    .line 980
    .end local v2    # "j":I
    :cond_1
    if-eqz v3, :cond_2

    .line 981
    iget v4, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iput v4, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 982
    iget v4, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iput v4, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 969
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 973
    .restart local v2    # "j":I
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 985
    .end local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v2    # "j":I
    .end local v3    # "stored":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_4
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->prevFormation:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 989
    .end local v0    # "i":I
    :cond_5
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->removeEmptyRows()V

    .line 990
    return-void
.end method

.method public setIndex(I)V
    .locals 0
    .param p1, "index"    # I

    .prologue
    .line 1015
    iput p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mIndex:I

    .line 1016
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->updateItems()V

    .line 1017
    return-void
.end method

.method public setTemp()V
    .locals 1

    .prologue
    .line 1003
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tempRow:Z

    .line 1004
    return-void
.end method

.method public storeCurrentFormation()V
    .locals 4

    .prologue
    .line 994
    new-instance v2, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-direct {v2, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;-><init>(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->prevFormation:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 995
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->prevFormation:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    iput v3, v2, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    .line 996
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 997
    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    invoke-virtual {p0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->get(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 998
    .local v0, "copy":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->prevFormation:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-virtual {v2, v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->add(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 996
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1000
    .end local v0    # "copy":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_0
    return-void
.end method

.method public tileResized(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 7
    .param p1, "changedItem"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    const/4 v6, 0x0

    .line 1130
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v1}, Lcom/nokia/homescreen/views/ContentView;->getColumns()I

    move-result v1

    if-le v0, v1, :cond_0

    .line 1132
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    sub-int v0, v1, v0

    if-gez v0, :cond_fix_tile

    const/4 v0, 0x0

    :cond_fix_tile
    iput v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 1134
    :cond_0
    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->itemInArea(IIIILcom/nokia/homescreen/apps_menu/items/ItemStructure;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1135
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->initPositions()V

    .line 1136
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->arrangeItemsFromPositions(Landroid/graphics/Rect;)V

    .line 1137
    iput v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    .line 1138
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3202(Lcom/nokia/homescreen/apps_menu/MenuGridView;Z)Z

    .line 1143
    :cond_1
    iput v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    .line 1144
    return-void
.end method

.method public updateItems()V
    .locals 3

    .prologue
    .line 1415
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 1416
    .local v1, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v1, :cond_0

    .line 1417
    iget v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mIndex:I

    iput v2, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    goto :goto_0

    .line 1420
    .end local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_1
    return-void
.end method

.method public widgetResized(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 7
    .param p1, "changedItem"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 1147
    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->itemInArea(IIIILcom/nokia/homescreen/apps_menu/items/ItemStructure;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1149
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->remove(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 1150
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->initPositions()V

    .line 1151
    new-instance v6, Landroid/graphics/Rect;

    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v2, v3

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int/2addr v3, v4

    invoke-direct {v6, v0, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1153
    .local v6, "widgetArea":Landroid/graphics/Rect;
    invoke-direct {p0, v6}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->arrangeItemsFromPositions(Landroid/graphics/Rect;)V

    .line 1154
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->add(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 1159
    .end local v6    # "widgetArea":Landroid/graphics/Rect;
    :goto_0
    return-void

    .line 1157
    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->mHeight:I

    goto :goto_0
.end method
