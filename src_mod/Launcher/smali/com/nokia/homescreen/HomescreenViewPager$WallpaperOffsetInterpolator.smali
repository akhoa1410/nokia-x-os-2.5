.class Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;
.super Ljava/lang/Object;
.source "HomescreenViewPager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/HomescreenViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "WallpaperOffsetInterpolator"
.end annotation


# instance fields
.field mFinalHorizontalWallpaperOffset:F

.field mFinalVerticalWallpaperOffset:F

.field mHorizontalCatchupConstant:F

.field mHorizontalWallpaperOffset:F

.field mIsMovingFast:Z

.field mLastWallpaperOffsetUpdateTime:J

.field mOverrideHorizontalCatchupConstant:Z

.field mVerticalCatchupConstant:F

.field mVerticalWallpaperOffset:F

.field final synthetic this$0:Lcom/nokia/homescreen/HomescreenViewPager;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/HomescreenViewPager;)V
    .locals 3

    .prologue
    const/high16 v2, 0x3f000000    # 0.5f

    const v1, 0x3eb33333    # 0.35f

    const/4 v0, 0x0

    .line 120
    iput-object p1, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->this$0:Lcom/nokia/homescreen/HomescreenViewPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iput v0, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mFinalHorizontalWallpaperOffset:F

    .line 111
    iput v2, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mFinalVerticalWallpaperOffset:F

    .line 112
    iput v0, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mHorizontalWallpaperOffset:F

    .line 113
    iput v2, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mVerticalWallpaperOffset:F

    .line 117
    iput v1, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mHorizontalCatchupConstant:F

    .line 118
    iput v1, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mVerticalCatchupConstant:F

    .line 121
    return-void
.end method


# virtual methods
.method public computeScrollOffset()Z
    .locals 21

    .prologue
    .line 136
    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mHorizontalWallpaperOffset:F

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mFinalHorizontalWallpaperOffset:F

    move/from16 v18, v0

    invoke-static/range {v17 .. v18}, Ljava/lang/Float;->compare(FF)I

    move-result v17

    if-nez v17, :cond_0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mVerticalWallpaperOffset:F

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mFinalVerticalWallpaperOffset:F

    move/from16 v18, v0

    invoke-static/range {v17 .. v18}, Ljava/lang/Float;->compare(FF)I

    move-result v17

    if-nez v17, :cond_0

    .line 138
    const/16 v17, 0x0

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mIsMovingFast:Z

    .line 139
    const/16 v17, 0x0

    .line 187
    :goto_0
    return v17

    .line 141
    :cond_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->this$0:Lcom/nokia/homescreen/HomescreenViewPager;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/nokia/homescreen/HomescreenViewPager;->access$100(Lcom/nokia/homescreen/HomescreenViewPager;)Landroid/graphics/Point;

    move-result-object v17

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->this$0:Lcom/nokia/homescreen/HomescreenViewPager;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/nokia/homescreen/HomescreenViewPager;->access$100(Lcom/nokia/homescreen/HomescreenViewPager;)Landroid/graphics/Point;

    move-result-object v18

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v18, v0

    move/from16 v0, v17

    move/from16 v1, v18

    if-le v0, v1, :cond_2

    const/4 v9, 0x1

    .line 143
    .local v9, "isLandscape":Z
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 144
    .local v4, "currentTime":J
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mLastWallpaperOffsetUpdateTime:J

    move-wide/from16 v17, v0

    sub-long v13, v4, v17

    .line 145
    .local v13, "timeSinceLastUpdate":J
    const-wide/16 v17, 0x21

    move-wide/from16 v0, v17

    invoke-static {v0, v1, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v13

    .line 146
    const-wide/16 v17, 0x1

    move-wide/from16 v0, v17

    invoke-static {v0, v1, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    .line 148
    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mFinalHorizontalWallpaperOffset:F

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mHorizontalWallpaperOffset:F

    move/from16 v18, v0

    sub-float v17, v17, v18

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->abs(F)F

    move-result v16

    .line 149
    .local v16, "xdiff":F
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mIsMovingFast:Z

    move/from16 v17, v0

    if-nez v17, :cond_1

    move/from16 v0, v16

    float-to-double v0, v0

    move-wide/from16 v17, v0

    const-wide v19, 0x3fb1eb851eb851ecL    # 0.07

    cmpl-double v17, v17, v19

    if-lez v17, :cond_1

    .line 150
    const/16 v17, 0x1

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mIsMovingFast:Z

    .line 154
    :cond_1
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mOverrideHorizontalCatchupConstant:Z

    move/from16 v17, v0

    if-eqz v17, :cond_3

    .line 155
    move-object/from16 v0, p0

    iget v6, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mHorizontalCatchupConstant:F

    .line 162
    .local v6, "fractionToCatchUpIn1MsHorizontal":F
    :goto_2
    move-object/from16 v0, p0

    iget v7, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mVerticalCatchupConstant:F

    .line 164
    .local v7, "fractionToCatchUpIn1MsVertical":F
    const/high16 v17, 0x42040000    # 33.0f

    div-float v6, v6, v17

    .line 165
    const/high16 v17, 0x42040000    # 33.0f

    div-float v7, v7, v17

    .line 167
    const v3, 0x3727c5ac    # 1.0E-5f

    .line 168
    .local v3, "UPDATE_THRESHOLD":F
    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mFinalHorizontalWallpaperOffset:F

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mHorizontalWallpaperOffset:F

    move/from16 v18, v0

    sub-float v8, v17, v18

    .line 169
    .local v8, "hOffsetDelta":F
    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mFinalVerticalWallpaperOffset:F

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mVerticalWallpaperOffset:F

    move/from16 v18, v0

    sub-float v15, v17, v18

    .line 170
    .local v15, "vOffsetDelta":F
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v17

    const v18, 0x3727c5ac    # 1.0E-5f

    cmpg-float v17, v17, v18

    if-gez v17, :cond_7

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v17

    const v18, 0x3727c5ac    # 1.0E-5f

    cmpg-float v17, v17, v18

    if-gez v17, :cond_7

    const/4 v10, 0x1

    .line 174
    .local v10, "jumpToFinalValue":Z
    :goto_3
    if-eqz v10, :cond_8

    .line 175
    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mFinalHorizontalWallpaperOffset:F

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mHorizontalWallpaperOffset:F

    .line 176
    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mFinalVerticalWallpaperOffset:F

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mVerticalWallpaperOffset:F

    .line 186
    :goto_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    move-wide/from16 v0, v17

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mLastWallpaperOffsetUpdateTime:J

    .line 187
    const/16 v17, 0x1

    goto/16 :goto_0

    .line 141
    .end local v3    # "UPDATE_THRESHOLD":F
    .end local v4    # "currentTime":J
    .end local v6    # "fractionToCatchUpIn1MsHorizontal":F
    .end local v7    # "fractionToCatchUpIn1MsVertical":F
    .end local v8    # "hOffsetDelta":F
    .end local v9    # "isLandscape":Z
    .end local v10    # "jumpToFinalValue":Z
    .end local v13    # "timeSinceLastUpdate":J
    .end local v15    # "vOffsetDelta":F
    .end local v16    # "xdiff":F
    :cond_2
    const/4 v9, 0x0

    goto/16 :goto_1

    .line 156
    .restart local v4    # "currentTime":J
    .restart local v9    # "isLandscape":Z
    .restart local v13    # "timeSinceLastUpdate":J
    .restart local v16    # "xdiff":F
    :cond_3
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mIsMovingFast:Z

    move/from16 v17, v0

    if-eqz v17, :cond_5

    .line 157
    if-eqz v9, :cond_4

    const/high16 v6, 0x3f000000    # 0.5f

    .restart local v6    # "fractionToCatchUpIn1MsHorizontal":F
    :goto_5
    goto :goto_2

    .end local v6    # "fractionToCatchUpIn1MsHorizontal":F
    :cond_4
    const/high16 v6, 0x3f400000    # 0.75f

    goto :goto_5

    .line 160
    :cond_5
    if-eqz v9, :cond_6

    const v6, 0x3e8a3d71    # 0.27f

    .restart local v6    # "fractionToCatchUpIn1MsHorizontal":F
    :goto_6
    goto/16 :goto_2

    .end local v6    # "fractionToCatchUpIn1MsHorizontal":F
    :cond_6
    const/high16 v6, 0x3f000000    # 0.5f

    goto :goto_6

    .line 170
    .restart local v3    # "UPDATE_THRESHOLD":F
    .restart local v6    # "fractionToCatchUpIn1MsHorizontal":F
    .restart local v7    # "fractionToCatchUpIn1MsVertical":F
    .restart local v8    # "hOffsetDelta":F
    .restart local v15    # "vOffsetDelta":F
    :cond_7
    const/4 v10, 0x0

    goto :goto_3

    .line 178
    .restart local v10    # "jumpToFinalValue":Z
    :cond_8
    const/high16 v17, 0x3f800000    # 1.0f

    long-to-float v0, v13

    move/from16 v18, v0

    mul-float v18, v18, v7

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 180
    .local v12, "percentToCatchUpVertical":F
    const/high16 v17, 0x3f800000    # 1.0f

    long-to-float v0, v13

    move/from16 v18, v0

    mul-float v18, v18, v6

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 182
    .local v11, "percentToCatchUpHorizontal":F
    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mHorizontalWallpaperOffset:F

    move/from16 v17, v0

    mul-float v18, v11, v8

    add-float v17, v17, v18

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mHorizontalWallpaperOffset:F

    .line 183
    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mVerticalWallpaperOffset:F

    move/from16 v17, v0

    mul-float v18, v12, v15

    add-float v17, v17, v18

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mVerticalWallpaperOffset:F

    goto :goto_4
.end method

.method public getCurrX()F
    .locals 1

    .prologue
    .line 191
    iget v0, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mHorizontalWallpaperOffset:F

    return v0
.end method

.method public getCurrY()F
    .locals 1

    .prologue
    .line 199
    iget v0, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mVerticalWallpaperOffset:F

    return v0
.end method

.method public jumpToFinal()V
    .locals 1

    .prologue
    .line 215
    iget v0, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mFinalHorizontalWallpaperOffset:F

    iput v0, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mHorizontalWallpaperOffset:F

    .line 216
    iget v0, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mFinalVerticalWallpaperOffset:F

    iput v0, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mVerticalWallpaperOffset:F

    .line 217
    return-void
.end method

.method public setFinalX(F)V
    .locals 2
    .param p1, "x"    # F

    .prologue
    .line 207
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->mFinalHorizontalWallpaperOffset:F

    .line 208
    return-void
.end method
