package com.akhoa1410.wp81launcher.ui;

import android.app.WallpaperManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;

/**
 * Full-bleed WP 8.1 Parallax Wallpaper background.
 * Vertically scrolls at 0.4x the Start Grid scroll offset for genuine depth behind
 * translucent Accent tiles.
 */
public final class ParallaxWallpaperView extends View {
    public static final float PARALLAX_FACTOR = 0.4f;

    private final Paint mBitmapPaint = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.ANTI_ALIAS_FLAG);
    private final Paint mScrimPaint = new Paint();
    private final Paint mFallbackPaint = new Paint();
    private final Matrix mDrawMatrix = new Matrix();

    private Bitmap mWallpaperBitmap;
    private float mScrollY = 0f;
    private int mAccentColor = 0xFF0078D7;

    public ParallaxWallpaperView(Context context) {
        super(context);
        // Subtle dark scrim so white WP 8.1 tile labels stay crisp over any wallpaper
        mScrimPaint.setColor(Color.argb(0x48, 0, 0, 0));
        reloadWallpaper();
    }

    public void setAccentColor(int accentColor) {
        mAccentColor = accentColor;
        rebuildFallbackShader(getWidth(), getHeight());
        invalidate();
    }

    public void reloadWallpaper() {
        Bitmap bmp = null;
        try {
            WallpaperManager wm = WallpaperManager.getInstance(getContext());
            Drawable d = wm.getDrawable();
            if (d instanceof BitmapDrawable) {
                bmp = ((BitmapDrawable) d).getBitmap();
            }
        } catch (Throwable ignored) {
            bmp = null;
        }
        mWallpaperBitmap = bmp;
        invalidate();
    }

    public void setParallaxScroll(float scrollY) {
        if (mScrollY != scrollY) {
            mScrollY = scrollY;
            invalidate();
        }
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        rebuildFallbackShader(w, h);
    }

    private void rebuildFallbackShader(int w, int h) {
        if (w <= 0 || h <= 0) {
            return;
        }
        int darkAccent = Color.argb(255,
                Color.red(mAccentColor) / 5,
                Color.green(mAccentColor) / 5,
                Color.blue(mAccentColor) / 5);
        mFallbackPaint.setShader(new LinearGradient(
                0, 0, w, h * 1.4f,
                new int[]{0xFF000000, darkAccent, 0xFF080808},
                new float[]{0f, 0.55f, 1f},
                Shader.TileMode.CLAMP));
    }

    @Override
    protected void onDraw(Canvas canvas) {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }

        if (mWallpaperBitmap != null && !mWallpaperBitmap.isRecycled()) {
            int bw = mWallpaperBitmap.getWidth();
            int bh = mWallpaperBitmap.getHeight();
            if (bw > 0 && bh > 0) {
                // Ensure extra vertical headroom (1.45x screen height) for seamless 0.4x parallax
                float targetH = h * 1.45f;
                float scale = Math.max((float) w / (float) bw, targetH / (float) bh);
                float drawnW = bw * scale;
                float drawnH = bh * scale;
                float maxShift = Math.max(0f, drawnH - h);
                float rawShift = Math.max(0f, mScrollY * PARALLAX_FACTOR);
                float clampedShift = Math.min(maxShift, rawShift);

                float dx = (w - drawnW) * 0.5f;
                float dy = -clampedShift;

                mDrawMatrix.reset();
                mDrawMatrix.postScale(scale, scale);
                mDrawMatrix.postTranslate(dx, dy);
                canvas.drawBitmap(mWallpaperBitmap, mDrawMatrix, mBitmapPaint);
                canvas.drawRect(0, 0, w, h, mScrimPaint);
                return;
            }
        }

        // Sleek dark ambient WP 8.1 fallback when wallpaper is unreadable
        canvas.drawRect(0, 0, w, h, mFallbackPaint);
    }
}
