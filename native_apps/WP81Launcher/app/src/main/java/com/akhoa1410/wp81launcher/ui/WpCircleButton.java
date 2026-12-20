package com.akhoa1410.wp81launcher.ui;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.view.MotionEvent;
import android.view.View;

/**
 * Thin white outlined circular Windows Phone 8.1 button:
 *  - ICON_ARROW_RIGHT: Footer button to open App List
 *  - ICON_RECENTS:     Footer button to trigger system multitasking (TOGGLE_RECENTS)
 *  - ICON_ARROW_LEFT:  App List back button to return to Start Screen
 *  - ICON_SEARCH:      App List search toggle
 */
public final class WpCircleButton extends View {
    public static final int ICON_ARROW_RIGHT = 0;
    public static final int ICON_RECENTS = 1;
    public static final int ICON_ARROW_LEFT = 2;
    public static final int ICON_SEARCH = 3;

    private final int mIconType;
    private final float mDensity;
    private final Paint mStrokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mFillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mGlyphPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private int mAccentColor = 0xFF0078D7;
    private boolean mPressedVisual = false;

    public WpCircleButton(Context context, int iconType) {
        super(context);
        mIconType = iconType;
        mDensity = context.getResources().getDisplayMetrics().density;

        mStrokePaint.setStyle(Paint.Style.STROKE);
        mStrokePaint.setStrokeWidth(1.6f * mDensity);
        mStrokePaint.setColor(0xFFFFFFFF);

        mFillPaint.setStyle(Paint.Style.FILL);
        mFillPaint.setColor(0x00000000);

        mGlyphPaint.setStyle(Paint.Style.STROKE);
        mGlyphPaint.setStrokeWidth(1.8f * mDensity);
        mGlyphPaint.setColor(0xFFFFFFFF);
        mGlyphPaint.setStrokeCap(Paint.Cap.SQUARE);
        mGlyphPaint.setStrokeJoin(Paint.Join.MITER);

        setClickable(true);
        setFocusable(true);
    }

    public void setAccentColor(int accentColor) {
        mAccentColor = accentColor;
        invalidate();
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                mPressedVisual = true;
                setScaleX(0.92f);
                setScaleY(0.92f);
                if (getParent() != null) {
                    getParent().requestDisallowInterceptTouchEvent(true);
                }
                invalidate();
                break;
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL:
                mPressedVisual = false;
                setScaleX(1.0f);
                setScaleY(1.0f);
                if (getParent() != null) {
                    getParent().requestDisallowInterceptTouchEvent(false);
                }
                invalidate();
                break;
        }
        return super.onTouchEvent(event);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        float w = getWidth();
        float h = getHeight();
        float cx = w * 0.5f;
        float cy = h * 0.5f;
        float r = Math.min(w, h) * 0.5f - 2.0f * mDensity;
        if (r <= 0f) {
            return;
        }

        if (mPressedVisual) {
            mFillPaint.setColor(mAccentColor);
            canvas.drawCircle(cx, cy, r, mFillPaint);
            mStrokePaint.setColor(mAccentColor);
        } else {
            mFillPaint.setColor(0x55000000);
            canvas.drawCircle(cx, cy, r, mFillPaint);
            mStrokePaint.setColor(0xFFFFFFFF);
        }
        canvas.drawCircle(cx, cy, r, mStrokePaint);

        float s = r * 0.44f;
        if (mIconType == ICON_ARROW_RIGHT) {
            // Classic WP 8.1 thin right arrow →
            canvas.drawLine(cx - s, cy, cx + s, cy, mGlyphPaint);
            canvas.drawLine(cx + s * 0.2f, cy - s * 0.72f, cx + s, cy, mGlyphPaint);
            canvas.drawLine(cx + s * 0.2f, cy + s * 0.72f, cx + s, cy, mGlyphPaint);
        } else if (mIconType == ICON_ARROW_LEFT) {
            // Left arrow ←
            canvas.drawLine(cx - s, cy, cx + s, cy, mGlyphPaint);
            canvas.drawLine(cx - s * 0.2f, cy - s * 0.72f, cx - s, cy, mGlyphPaint);
            canvas.drawLine(cx - s * 0.2f, cy + s * 0.72f, cx - s, cy, mGlyphPaint);
        } else if (mIconType == ICON_RECENTS) {
            // Minimal WP 8.1 multitasking stacked cards icon
            float cw = s * 0.92f;
            float ch = s * 1.15f;
            // Back card (slightly offset up-left)
            canvas.drawLine(cx - cw * 0.75f, cy - ch * 0.65f, cx + cw * 0.35f, cy - ch * 0.65f, mGlyphPaint);
            canvas.drawLine(cx - cw * 0.75f, cy - ch * 0.65f, cx - cw * 0.75f, cy + ch * 0.45f, mGlyphPaint);
            // Front card
            canvas.drawRect(cx - cw * 0.28f, cy - ch * 0.25f, cx + cw * 0.78f, cy + ch * 0.72f, mGlyphPaint);
        } else if (mIconType == ICON_SEARCH) {
            // Minimal magnifying glass
            float lr = s * 0.62f;
            float lx = cx - s * 0.14f;
            float ly = cy - s * 0.14f;
            canvas.drawCircle(lx, ly, lr, mGlyphPaint);
            canvas.drawLine(lx + lr * 0.7f, ly + lr * 0.7f, cx + s * 0.85f, cy + s * 0.85f, mGlyphPaint);
        }
    }
}
