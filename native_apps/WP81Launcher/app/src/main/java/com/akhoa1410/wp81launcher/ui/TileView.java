package com.akhoa1410.wp81launcher.ui;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Camera;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.View;
import android.view.animation.DecelerateInterpolator;

import com.akhoa1410.wp81launcher.data.MetroIconPack;
import com.akhoa1410.wp81launcher.model.AppInfo;
import com.akhoa1410.wp81launcher.model.TileItem;

import java.util.Map;

/**
 * Windows Phone 8.1 Tile view rendered directly on Canvas (zero child view bloat, API 18 safe):
 *  - Translucent Accent fill letting Parallax Wallpaper show through
 *  - Authentic 3D Tilt effect using android.graphics.Camera toward exact touched corner
 *  - 3D Turnstile Y-axis swing animation for app launch & return Home
 *  - Live Folder closed mosaic: 4 sub-tiles tightly packed with 0px gap flush to tile edges
 *  - Edit Mode subtle jiggle + top-right Unpin button + bottom-right Resize button (1x1 <-> 2x2 <-> 4x2)
 */
public final class TileView extends View {
    private static final float MAX_TILT_DEG = 9.0f;
    private static final float PRESS_SCALE = 0.965f;
    private static final float EDIT_BADGE_RADIUS_DP = 13.0f;

    private final TileItem mItem;
    private final float mDensity;
    private final Camera mCamera = new Camera();
    private final Matrix mMatrix = new Matrix();

    private final Paint mBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mMiniBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mBadgeBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mBadgeStrokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mIconLinePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint mLabelPaint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint mFolderLabelPaint = new TextPaint(Paint.ANTI_ALIAS_FLAG);

    private int mAccentColor = 0xFF0078D7;
    private Drawable mAppIcon;
    private Map<String, AppInfo> mAppLookup;

    // 3D Tilt state (Camera)
    private float mTiltX = 0f;
    private float mTiltY = 0f;
    private float mPressScale = 1f;
    private float mTargetTiltX = 0f;
    private float mTargetTiltY = 0f;
    private float mTargetScale = 1f;
    private ValueAnimator mTiltAnimator;

    // 3D Turnstile state (Y-axis hinge rotation)
    private float mTurnstileAngle = 0f;
    private float mTurnstileAlpha = 1f;
    private float mTurnstilePivotY = -1f;

    // Edit Mode & Drag highlights
    private boolean mEditMode = false;
    private boolean mSelectedInEdit = false;
    private boolean mFolderDropHighlight = false;
    private boolean mDragging = false;
    private float mJiggleAngle = 0f;
    private float mJiggleOffsetX = 0f;
    private float mJiggleOffsetY = 0f;
    private boolean mShowFolderCountBadge = false;

    public TileView(Context context, TileItem item, Typeface fontRegular, Typeface fontLight) {
        super(context);
        mItem = item;
        mDensity = context.getResources().getDisplayMetrics().density;

        // Tune camera depth so 3D perspective feels crisp and natural (not distorted)
        mCamera.setLocation(0f, 0f, -9.0f * mDensity);

        mBgPaint.setStyle(Paint.Style.FILL);
        mMiniBgPaint.setStyle(Paint.Style.FILL);

        mBorderPaint.setStyle(Paint.Style.STROKE);
        mBorderPaint.setStrokeWidth(2.5f * mDensity);
        mBorderPaint.setColor(0xFFFFFFFF);

        mBadgeBgPaint.setStyle(Paint.Style.FILL);
        mBadgeBgPaint.setColor(0xEE181818);

        mBadgeStrokePaint.setStyle(Paint.Style.STROKE);
        mBadgeStrokePaint.setStrokeWidth(1.6f * mDensity);
        mBadgeStrokePaint.setColor(0xFFFFFFFF);

        mIconLinePaint.setStyle(Paint.Style.STROKE);
        mIconLinePaint.setStrokeWidth(1.8f * mDensity);
        mIconLinePaint.setColor(0xFFFFFFFF);
        mIconLinePaint.setStrokeCap(Paint.Cap.SQUARE);

        mLabelPaint.setColor(0xFFFFFFFF);
        mLabelPaint.setTypeface(fontRegular);
        mLabelPaint.setTextSize(12.5f * mDensity);

        mFolderLabelPaint.setColor(0xFFFFFFFF);
        mFolderLabelPaint.setTypeface(fontRegular);
        mFolderLabelPaint.setTextSize(12.2f * mDensity);
        mFolderLabelPaint.setShadowLayer(2f * mDensity, 0f, 1f * mDensity, 0xCC000000);

        updatePaintColors();
    }

    public TileItem getTileItem() {
        return mItem;
    }

    public void setAppData(Map<String, AppInfo> lookup) {
        mAppLookup = lookup;
        if (!mItem.isFolder) {
            AppInfo info = lookup != null ? lookup.get(mItem.getComponentKey()) : null;
            if (info != null) {
                mAppIcon = info.icon;
                if (mItem.label == null || mItem.label.length() == 0) {
                    mItem.label = info.label;
                }
            } else {
                int resId = MetroIconPack.resolveIconRes(mItem.packageName, mItem.className, mItem.label);
                if (resId != 0) {
                    mAppIcon = getResources().getDrawable(resId);
                }
            }
        }
        invalidate();
    }

    public void setAccentColor(int accentColor) {
        mAccentColor = accentColor;
        updatePaintColors();
        invalidate();
    }

    private void updatePaintColors() {
        int r = Color.red(mAccentColor);
        int g = Color.green(mAccentColor);
        int b = Color.blue(mAccentColor);
        // Translucent WP 8.1 tile fill so Parallax Wallpaper glides subtly underneath
        mBgPaint.setColor(Color.argb(0xDC, r, g, b));
    }

    public void setEditMode(boolean editMode, boolean selected) {
        mEditMode = editMode;
        mSelectedInEdit = selected;
        if (!editMode) {
            mJiggleAngle = 0f;
            mJiggleOffsetX = 0f;
            mJiggleOffsetY = 0f;
            mSelectedInEdit = false;
        }
        invalidate();
    }

    public void setJiggle(float angleDeg, float offsetXPx, float offsetYPx) {
        mJiggleAngle = angleDeg;
        mJiggleOffsetX = offsetXPx;
        mJiggleOffsetY = offsetYPx;
        invalidate();
    }

    public void setFolderDropHighlight(boolean highlight) {
        if (mFolderDropHighlight != highlight) {
            mFolderDropHighlight = highlight;
            invalidate();
        }
    }

    public void setDragging(boolean dragging) {
        if (mDragging != dragging) {
            mDragging = dragging;
            invalidate();
        }
    }

    public void setShowFolderCountBadge(boolean show) {
        mShowFolderCountBadge = show;
        invalidate();
    }

    public void setTurnstileState(float angleDeg, float alpha, float pivotYLocal) {
        mTurnstileAngle = angleDeg;
        mTurnstileAlpha = Math.max(0f, Math.min(1f, alpha));
        mTurnstilePivotY = pivotYLocal;
        invalidate();
    }

    public void resetTurnstile() {
        mTurnstileAngle = 0f;
        mTurnstileAlpha = 1f;
        mTurnstilePivotY = -1f;
        invalidate();
    }

    /**
     * Authentic WP 8.1 3D Tilt toward the exact corner/edge pressed by the user's finger.
     */
    public void applyTilt(float touchX, float touchY) {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }
        float nx = Math.max(-1f, Math.min(1f, (touchX - w * 0.5f) / (w * 0.5f)));
        float ny = Math.max(-1f, Math.min(1f, (touchY - h * 0.5f) / (h * 0.5f)));
        float distFromCenter = (float) Math.sqrt(nx * nx + ny * ny);
        if (distFromCenter < 0.35f) {
            mTargetTiltX = 0f;
            mTargetTiltY = 0f;
            mTargetScale = PRESS_SCALE;
        } else {
            mTargetTiltY = nx * MAX_TILT_DEG;
            mTargetTiltX = -ny * MAX_TILT_DEG;
            mTargetScale = 0.985f;
        }
        animateTilt(85);
    }

    public void releaseTilt() {
        mTargetTiltX = 0f;
        mTargetTiltY = 0f;
        mTargetScale = 1f;
        animateTilt(175);
    }

    private void animateTilt(long durationMs) {
        if (mTiltAnimator != null) {
            mTiltAnimator.cancel();
        }
        final float sx = mTiltX;
        final float sy = mTiltY;
        final float ss = mPressScale;
        final float ex = mTargetTiltX;
        final float ey = mTargetTiltY;
        final float es = mTargetScale;
        mTiltAnimator = ValueAnimator.ofFloat(0f, 1f);
        mTiltAnimator.setDuration(durationMs);
        mTiltAnimator.setInterpolator(new DecelerateInterpolator(2.0f));
        mTiltAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                float f = ((Float) animation.getAnimatedValue()).floatValue();
                mTiltX = sx + (ex - sx) * f;
                mTiltY = sy + (ey - sy) * f;
                mPressScale = ss + (es - ss) * f;
                invalidate();
            }
        });
        mTiltAnimator.start();
    }

    /**
     * Returns true if local touch coordinate hits the top-right Unpin button in Edit Mode.
     */
    public boolean hitUnpinButton(float x, float y) {
        if (!mEditMode || !mSelectedInEdit) {
            return false;
        }
        float hitSize = Math.max(30f * mDensity, EDIT_BADGE_RADIUS_DP * 2.4f * mDensity);
        return x >= getWidth() - hitSize && y <= hitSize;
    }

    /**
     * Returns true if local touch coordinate hits the bottom-right Resize button in Edit Mode.
     */
    public boolean hitResizeButton(float x, float y) {
        if (!mEditMode || !mSelectedInEdit) {
            return false;
        }
        float hitSize = Math.max(30f * mDensity, EDIT_BADGE_RADIUS_DP * 2.4f * mDensity);
        return x >= getWidth() - hitSize && y >= getHeight() - hitSize;
    }

    @Override
    protected void onDraw(Canvas canvas) {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }

        int saved = canvas.save();

        // 1) Apply subtle Edit Mode jiggle (disabled while actively dragged)
        if (mEditMode && !mDragging && (mJiggleAngle != 0f || mJiggleOffsetX != 0f || mJiggleOffsetY != 0f)) {
            canvas.translate(mJiggleOffsetX, mJiggleOffsetY);
            canvas.rotate(mJiggleAngle, w * 0.5f, h * 0.5f);
        }

        // 2) Apply 3D Turnstile hinge rotation around left edge (authentic WP 8.1)
        if (mTurnstileAngle != 0f) {
            float pivotY = mTurnstilePivotY >= 0f ? mTurnstilePivotY : h * 0.5f;
            mCamera.save();
            mCamera.rotateY(mTurnstileAngle);
            mCamera.getMatrix(mMatrix);
            mCamera.restore();
            mMatrix.preTranslate(0f, -pivotY);
            mMatrix.postTranslate(0f, pivotY);
            canvas.concat(mMatrix);
        }

        // 3) Apply 3D Tilt effect toward pressed corner/edge
        if (mTiltX != 0f || mTiltY != 0f) {
            float cx = w * 0.5f;
            float cy = h * 0.5f;
            mCamera.save();
            mCamera.rotateX(mTiltX);
            mCamera.rotateY(mTiltY);
            mCamera.getMatrix(mMatrix);
            mCamera.restore();
            mMatrix.preTranslate(-cx, -cy);
            mMatrix.postTranslate(cx, cy);
            canvas.concat(mMatrix);
        }

        // 4) Subtle press scale
        if (mPressScale != 1f) {
            canvas.scale(mPressScale, mPressScale, w * 0.5f, h * 0.5f);
        }

        // Alpha layer for turnstile fade or unselected dim in Edit Mode
        float alpha = mTurnstileAlpha;
        if (mEditMode && !mSelectedInEdit && !mDragging) {
            alpha *= 0.86f;
        }
        if (mDragging) {
            alpha *= 0.94f;
        }
        if (alpha < 0.995f) {
            canvas.saveLayerAlpha(0f, 0f, w, h, (int) (alpha * 255f), Canvas.ALL_SAVE_FLAG);
        }

        // 5) Draw Tile content: Live Folder (0px tight mosaic) vs single App tile
        if (mItem.isFolder) {
            drawFolderTile(canvas, w, h);
        } else {
            drawAppTile(canvas, w, h);
        }

        // 6) Folder drop target highlight border
        if (mFolderDropHighlight) {
            mBorderPaint.setColor(0xFFFFFFFF);
            mBorderPaint.setStrokeWidth(3.0f * mDensity);
            canvas.drawRect(1.5f * mDensity, 1.5f * mDensity, w - 1.5f * mDensity, h - 1.5f * mDensity, mBorderPaint);
        } else if (mDragging) {
            mBorderPaint.setColor(0xAAFFFFFF);
            mBorderPaint.setStrokeWidth(1.5f * mDensity);
            canvas.drawRect(0.75f * mDensity, 0.75f * mDensity, w - 0.75f * mDensity, h - 0.75f * mDensity, mBorderPaint);
        }

        // 7) Edit Mode corner buttons: Unpin (top-right) & Resize (bottom-right)
        if (mEditMode && mSelectedInEdit && !mDragging) {
            drawEditCornerButtons(canvas, w, h);
        }

        if (alpha < 0.995f) {
            canvas.restore();
        }
        canvas.restoreToCount(saved);
    }

    private void drawAppTile(Canvas canvas, int w, int h) {
        // Pure flat 0dp-corner translucent Accent rectangle
        canvas.drawRect(0, 0, w, h, mBgPaint);

        boolean isSmall = (mItem.size == TileItem.SIZE_SMALL);
        boolean isWide = (mItem.size == TileItem.SIZE_WIDE);

        // Draw crisp centered app icon
        if (mAppIcon != null) {
            int iconSize;
            int iconLeft;
            int iconTop;
            if (isSmall) {
                iconSize = (int) (Math.min(w, h) * 0.56f);
                iconLeft = (w - iconSize) / 2;
                iconTop = (h - iconSize) / 2;
            } else if (isWide) {
                iconSize = (int) (h * 0.50f);
                iconLeft = (int) (18f * mDensity);
                iconTop = (h - iconSize) / 2 - (int) (4f * mDensity);
            } else {
                iconSize = (int) (Math.min(w, h) * 0.44f);
                iconLeft = (w - iconSize) / 2;
                iconTop = (h - iconSize) / 2 - (int) (8f * mDensity);
            }
            mAppIcon.setBounds(iconLeft, iconTop, iconLeft + iconSize, iconTop + iconSize);
            mAppIcon.draw(canvas);
        }

        // Label at bottom-left (Medium & Wide tiles, matching WP 8.1)
        if (!isSmall && mItem.label != null && mItem.label.length() > 0) {
            float padX = isWide ? 18f * mDensity : 9f * mDensity;
            float padBottom = 8f * mDensity;
            float maxTextW = Math.max(0f, w - padX * 2f);
            mLabelPaint.setTextSize((isWide ? 17.0f : 12.0f) * mDensity);
            CharSequence ellipsized = TextUtils.ellipsize(mItem.label, mLabelPaint, maxTextW, TextUtils.TruncateAt.END);
            if (isWide) {
                // Wide tile shows crisp large app title to the right of icon + subtitle space
                float textX = (int) (18f * mDensity) + (int) (h * 0.50f) + 14f * mDensity;
                float availW = Math.max(0f, w - textX - 14f * mDensity);
                CharSequence wideTitle = TextUtils.ellipsize(mItem.label, mLabelPaint, availW, TextUtils.TruncateAt.END);
                float baseY = h * 0.5f + mLabelPaint.getTextSize() * 0.30f;
                canvas.drawText(wideTitle, 0, wideTitle.length(), textX, baseY, mLabelPaint);
            } else {
                canvas.drawText(ellipsized, 0, ellipsized.length(), padX, h - padBottom, mLabelPaint);
            }
        }
    }

    /**
     * Closed Live Folder Tile:
     * 4 sub-tiles (2x2) tightly packed with ZERO (0px) gap flush to all 4 edges!
     * (For Wide 4x2 folder, draws up to 8 mini tiles in a crisp 4x2 0px mosaic.)
     */
    private void drawFolderTile(Canvas canvas, int w, int h) {
        int r = Color.red(mAccentColor);
        int g = Color.green(mAccentColor);
        int b = Color.blue(mAccentColor);

        int cols = (mItem.size == TileItem.SIZE_WIDE) ? 4 : 2;
        int rows = 2;
        int maxCells = cols * rows;

        // Distinct subtle alpha shades so 0px-packed sub-tiles look rich and unmistakably WP 8.1
        int[] alphas = new int[]{0xE8, 0xC6, 0xB8, 0xDF, 0xC8, 0xE6, 0xDC, 0xBA};

        // Integer edge division guarantees exact 0px gap with zero sub-pixel seams!
        for (int row = 0; row < rows; row++) {
            int top = (row * h) / rows;
            int bottom = ((row + 1) * h) / rows;
            for (int col = 0; col < cols; col++) {
                int left = (col * w) / cols;
                int right = ((col + 1) * w) / cols;
                int idx = row * cols + col;
                int cellAlpha = alphas[idx % alphas.length];
                mMiniBgPaint.setColor(Color.argb(cellAlpha, r, g, b));
                canvas.drawRect(left, top, right, bottom, mMiniBgPaint);

                if (idx < mItem.children.size() && idx < maxCells) {
                    TileItem child = mItem.children.get(idx);
                    Drawable childIcon = lookupIcon(child);
                    if (childIcon != null) {
                        int cw = right - left;
                        int ch = bottom - top;
                        int iconSz = (int) (Math.min(cw, ch) * 0.58f);
                        int il = left + (cw - iconSz) / 2;
                        int it = top + (ch - iconSz) / 2;
                        childIcon.setBounds(il, it, il + iconSz, it + iconSz);
                        childIcon.draw(canvas);
                    }
                }
            }
        }

        // Folder label bottom-left (Medium & Wide)
        if (mItem.size != TileItem.SIZE_SMALL && mItem.label != null && mItem.label.length() > 0) {
            float padX = 8f * mDensity;
            float maxW = Math.max(0f, w - padX * 2f);
            CharSequence title = TextUtils.ellipsize(mItem.label, mFolderLabelPaint, maxW, TextUtils.TruncateAt.END);
            canvas.drawText(title, 0, title.length(), padX, h - 7f * mDensity, mFolderLabelPaint);
        }
    }

    private Drawable lookupIcon(TileItem child) {
        if (child == null) {
            return null;
        }
        if (mAppLookup != null) {
            AppInfo info = mAppLookup.get(child.getComponentKey());
            if (info != null && info.icon != null) {
                return info.icon;
            }
        }
        int resId = MetroIconPack.resolveIconRes(child.packageName, child.className, child.label);
        if (resId != 0) {
            return getResources().getDrawable(resId);
        }
        return null;
    }

    private void drawEditCornerButtons(Canvas canvas, int w, int h) {
        float radius = EDIT_BADGE_RADIUS_DP * mDensity;
        float inset = radius + 2f * mDensity;

        // Top-right: Unpin button (circle + diagonal cross / unpin glyph)
        float ux = w - inset;
        float uy = inset;
        canvas.drawCircle(ux, uy, radius, mBadgeBgPaint);
        canvas.drawCircle(ux, uy, radius, mBadgeStrokePaint);
        float c = radius * 0.36f;
        canvas.drawLine(ux - c, uy - c, ux + c, uy + c, mIconLinePaint);
        canvas.drawLine(ux + c, uy - c, ux - c, uy + c, mIconLinePaint);

        // Bottom-right: Resize button (circle + WP 8.1 diagonal resize arrow ↗ / ↙)
        float rx = w - inset;
        float ry = h - inset;
        canvas.drawCircle(rx, ry, radius, mBadgeBgPaint);
        canvas.drawCircle(rx, ry, radius, mBadgeStrokePaint);
        float a = radius * 0.38f;
        // Diagonal arrow shaft
        canvas.drawLine(rx - a, ry + a, rx + a, ry - a, mIconLinePaint);
        if (mItem.size == TileItem.SIZE_WIDE) {
            // Shrink arrow head (pointing inward down-left)
            canvas.drawLine(rx - a, ry + a, rx - a + a * 0.7f, ry + a, mIconLinePaint);
            canvas.drawLine(rx - a, ry + a, rx - a, ry + a - a * 0.7f, mIconLinePaint);
        } else {
            // Expand arrow head (pointing outward up-right)
            canvas.drawLine(rx + a, ry - a, rx + a - a * 0.7f, ry - a, mIconLinePaint);
            canvas.drawLine(rx + a, ry - a, rx + a, ry - a + a * 0.7f, mIconLinePaint);
        }
    }
}
