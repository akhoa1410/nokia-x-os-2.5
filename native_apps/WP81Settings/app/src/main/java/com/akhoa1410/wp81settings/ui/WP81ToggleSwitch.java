package com.akhoa1410.wp81settings.ui;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.text.TextPaint;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.DecelerateInterpolator;

import com.akhoa1410.wp81settings.R;

/**
 * Authentic Windows Phone 8.1 ToggleSwitch custom View (pure API 18 SDK):
 *  - Left label: "Bật" / "Tắt" (Light font, white)
 *  - Right switch: sharp 0dp rectangular frame with 2dp white stroke
 *  - Inner track fill: live Accent color (nokia_wp81_accent_color) when ON, #FF000000 when OFF
 *  - Crisp sliding square thumb protruding slightly above/below track with subtle dark edge
 */
public final class WP81ToggleSwitch extends View {
    public interface OnCheckedChangeListener {
        void onCheckedChanged(WP81ToggleSwitch view, boolean isChecked);
    }

    private final float mDensity;
    private final Paint mBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mFillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mThumbPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mThumbBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint mStateTextPaint = new TextPaint(Paint.ANTI_ALIAS_FLAG);

    private boolean mChecked = false;
    private float mProgress = 0f; // 0f = OFF (left), 1f = ON (right)
    private int mAccentColor = 0xFF0078D7;
    private ValueAnimator mAnimator;
    private OnCheckedChangeListener mListener;

    private final String mLabelOn;
    private final String mLabelOff;

    public WP81ToggleSwitch(Context context, Typeface fontLight) {
        super(context);
        mDensity = context.getResources().getDisplayMetrics().density;
        mLabelOn = context.getString(R.string.state_on);
        mLabelOff = context.getString(R.string.state_off);

        mBorderPaint.setStyle(Paint.Style.STROKE);
        mBorderPaint.setStrokeWidth(2.0f * mDensity);
        mBorderPaint.setColor(0xFFFFFFFF);

        mFillPaint.setStyle(Paint.Style.FILL);
        mFillPaint.setColor(0xFF000000);

        mThumbPaint.setStyle(Paint.Style.FILL);
        mThumbPaint.setColor(0xFFFFFFFF);

        mThumbBorderPaint.setStyle(Paint.Style.STROKE);
        mThumbBorderPaint.setStrokeWidth(2.0f * mDensity);
        mThumbBorderPaint.setColor(0xFF000000);

        mStateTextPaint.setColor(0xFFFFFFFF);
        mStateTextPaint.setTextSize(19.0f * mDensity);
        mStateTextPaint.setTypeface(fontLight);

        setClickable(true);
    }

    public void setAccentColor(int accentColor) {
        mAccentColor = accentColor;
        invalidate();
    }

    public void setOnCheckedChangeListener(OnCheckedChangeListener listener) {
        mListener = listener;
    }

    public boolean isChecked() {
        return mChecked;
    }

    public void setChecked(boolean checked, boolean animate) {
        if (mChecked == checked && !animate) {
            mProgress = checked ? 1f : 0f;
            invalidate();
            return;
        }
        mChecked = checked;
        float target = checked ? 1f : 0f;
        if (mAnimator != null) {
            mAnimator.cancel();
        }
        if (animate) {
            mAnimator = ValueAnimator.ofFloat(mProgress, target);
            mAnimator.setDuration(150);
            mAnimator.setInterpolator(new DecelerateInterpolator(2.0f));
            mAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator animation) {
                    mProgress = ((Float) animation.getAnimatedValue()).floatValue();
                    invalidate();
                }
            });
            mAnimator.start();
        } else {
            mProgress = target;
            invalidate();
        }
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int desiredH = Math.round(38f * mDensity);
        int width = MeasureSpec.getSize(widthMeasureSpec);
        if (MeasureSpec.getMode(widthMeasureSpec) == MeasureSpec.UNSPECIFIED) {
            width = Math.round(220f * mDensity);
        }
        int height = resolveSize(desiredH, heightMeasureSpec);
        setMeasuredDimension(width, height);
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (event.getActionMasked() == MotionEvent.ACTION_UP && isEnabled()) {
            boolean next = !mChecked;
            setChecked(next, true);
            if (mListener != null) {
                mListener.onCheckedChanged(this, next);
            }
            return true;
        }
        return true;
    }

    @Override
    protected void onDraw(Canvas canvas) {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }

        // Track geometry (right-aligned, classic WP 8.1 proportions: 66dp x 24dp)
        float trackW = 66f * mDensity;
        float trackH = 24f * mDensity;
        float trackRight = w - 2f * mDensity;
        float trackLeft = trackRight - trackW;
        float trackTop = (h - trackH) * 0.5f;
        float trackBottom = trackTop + trackH;

        // Left state label: "Bật" / "Tắt"
        String stateText = mChecked ? mLabelOn : mLabelOff;
        Paint.FontMetrics fm = mStateTextPaint.getFontMetrics();
        float textY = (h - (fm.bottom + fm.top)) * 0.5f;
        canvas.drawText(stateText, 0f, textY, mStateTextPaint);

        // Inner track fill: live Accent when ON, pure #FF000000 when OFF
        float strokeHalf = 1.0f * mDensity;
        float inset = 3.0f * mDensity;
        mFillPaint.setColor(mChecked ? mAccentColor : 0xFF000000);
        canvas.drawRect(trackLeft + inset, trackTop + inset, trackRight - inset, trackBottom - inset, mFillPaint);

        // Outer 2dp white rectangular border (0dp corners)
        canvas.drawRect(trackLeft + strokeHalf, trackTop + strokeHalf,
                trackRight - strokeHalf, trackBottom - strokeHalf, mBorderPaint);

        // Sliding crisp square thumb (16dp wide, extends 2dp past top/bottom with black separator edge)
        float thumbW = 14f * mDensity;
        float thumbH = trackH + 4f * mDensity;
        float thumbMinX = trackLeft;
        float thumbMaxX = trackRight - thumbW;
        float thumbLeft = thumbMinX + (thumbMaxX - thumbMinX) * mProgress;
        float thumbTop = (h - thumbH) * 0.5f;
        float thumbRight = thumbLeft + thumbW;
        float thumbBottom = thumbTop + thumbH;

        canvas.drawRect(thumbLeft - 1f * mDensity, thumbTop, thumbRight + 1f * mDensity, thumbBottom, mThumbBorderPaint);
        canvas.drawRect(thumbLeft, thumbTop, thumbRight, thumbBottom, mThumbPaint);
    }
}
