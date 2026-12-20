package com.akhoa1410.wp81launcher.ui;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.text.TextPaint;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.widget.EditText;
import android.widget.OverScroller;

import com.akhoa1410.wp81launcher.R;
import com.akhoa1410.wp81launcher.data.ThemeManager;
import com.akhoa1410.wp81launcher.model.AppInfo;
import com.akhoa1410.wp81launcher.model.TileItem;
import com.akhoa1410.wp81launcher.util.GridMath;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Core 4-column Windows Phone 8.1 Start Screen ViewGroup:
 *  - Small (1x1), Medium (2x2), Wide (4x2) tiles
 *  - Reports vertical scroll offset to ParallaxWallpaperView (0.4x depth)
 *  - Inline Live Folder expansion pushing rows below downward smoothly
 *  - Direct drag-and-drop OUT of an open Folder back onto the Start Screen
 *  - Edit Mode: gentle jiggle, Unpin (top-right), Resize (bottom-right), drag reorder & merge into Folder
 *  - True scroll-bottom Footer with right-aligned WP 8.1 Arrow (→) first & Recents second
 *  - 3D Camera Turnstile launch/return animations
 */
public final class StartGridView extends ViewGroup {
    public interface Listener {
        void onScrollChangedForParallax(int scrollY);
        void onLaunchApp(TileItem item, TileView sourceView);
        void onOpenAppList();
        void onToggleRecents();
        void onTilesChanged(List<TileItem> tiles);
    }

    private static final float SIDE_MARGIN_DP = 10.0f;
    private static final float TOP_MARGIN_DP = 24.0f;
    private static final float TILE_GAP_DP = 7.0f;
    private static final float FOOTER_TOP_GAP_DP = 28.0f;
    private static final float FOOTER_BOTTOM_PAD_DP = 26.0f;
    private static final float FOOTER_BTN_SIZE_DP = 48.0f;
    private static final float FOOTER_BTN_GAP_DP = 14.0f;
    private static final float FOLDER_HEADER_H_DP = 40.0f;
    private static final float FOLDER_PAD_DP = 10.0f;
    private static final long LONG_PRESS_MS = 420L;

    private final ThemeManager mTheme;
    private final float mDensity;
    private final int mTouchSlop;
    private final int mMinFling;
    private final int mMaxFling;
    private final OverScroller mScroller;
    private VelocityTracker mVelocityTracker;
    private Listener mListener;

    private final List<TileItem> mTiles = new ArrayList<TileItem>();
    private final Map<String, TileView> mTileViews = new HashMap<String, TileView>();
    private final List<TileView> mFolderChildViews = new ArrayList<TileView>();
    private Map<String, AppInfo> mAppLookup = new HashMap<String, AppInfo>();

    // Footer buttons placed at true scroll bottom
    private final WpCircleButton mArrowButton;
    private final WpCircleButton mRecentsButton;

    // Geometry cache
    private int mSideMargin;
    private int mTopMargin;
    private int mGap;
    private int mCellSize;
    private int mFooterTopGap;
    private int mFooterBottomPad;
    private int mFooterBtnSize;
    private int mFooterBtnGap;
    private int mContentHeight;

    // Scroll state
    private int mScrollY = 0;
    private boolean mIsScrolling = false;
    private float mDownX;
    private float mDownY;
    private float mLastTouchY;
    private boolean mTouchActive = false;
    private boolean mFooterTouchActive = false;

    // Active press & long-press tracking
    private TileView mPressedTile = null;
    private boolean mPressedInsideFolder = false;
    private final Runnable mLongPressRunnable = new Runnable() {
        @Override
        public void run() {
            handleLongPress();
        }
    };

    // Edit Mode & jiggle
    private boolean mEditMode = false;
    private TileItem mSelectedEditTile = null;
    private ValueAnimator mJiggleAnimator;
    private float mJigglePhase = 0f;

    // Drag-and-drop state (works for both Start tiles and children dragged OUT of an open Folder)
    private boolean mIsDragging = false;
    private boolean mDragFromFolder = false;
    private TileItem mDraggedItem = null;
    private TileView mDraggedView = null;
    private TileItem mDragOriginFolder = null;
    private float mDragRawX;
    private float mDragRawY;
    private float mDragGrabOffX;
    private float mDragGrabOffY;
    private TileItem mFolderMergeTarget = null;
    private int mPreviewCol = -1;
    private int mPreviewRow = -1;

    // Inline Folder expansion state
    private TileItem mOpenFolder = null;
    private float mFolderExpandProgress = 0f; // 0f closed .. 1f expanded
    private ValueAnimator mFolderAnimator;
    private final Rect mFolderPanelRect = new Rect();
    private final Rect mFolderCloseRect = new Rect();
    private final Rect mFolderTitleRect = new Rect();

    // Paints for inline Folder drawer & drop slot preview
    private final Paint mFolderBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mFolderLinePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mPreviewPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mCloseIconPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint mFolderTitlePaint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final Path mPointerPath = new Path();

    // Turnstile animation state
    private boolean mTurnstileRunning = false;
    private ValueAnimator mTurnstileAnimator;

    public StartGridView(Context context, ThemeManager theme) {
        super(context);
        mTheme = theme;
        mDensity = context.getResources().getDisplayMetrics().density;
        ViewConfiguration vc = ViewConfiguration.get(context);
        mTouchSlop = vc.getScaledTouchSlop();
        mMinFling = vc.getScaledMinimumFlingVelocity();
        mMaxFling = vc.getScaledMaximumFlingVelocity();
        mScroller = new OverScroller(context);

        mSideMargin = dp(SIDE_MARGIN_DP);
        mTopMargin = dp(TOP_MARGIN_DP);
        mGap = dp(TILE_GAP_DP);
        mFooterTopGap = dp(FOOTER_TOP_GAP_DP);
        mFooterBottomPad = dp(FOOTER_BOTTOM_PAD_DP);
        mFooterBtnSize = dp(FOOTER_BTN_SIZE_DP);
        mFooterBtnGap = dp(FOOTER_BTN_GAP_DP);

        mFolderBgPaint.setStyle(Paint.Style.FILL);
        mFolderBgPaint.setColor(0xEE111111);

        mFolderLinePaint.setStyle(Paint.Style.FILL);
        mFolderLinePaint.setColor(mTheme.getAccentColor());

        mPreviewPaint.setStyle(Paint.Style.STROKE);
        mPreviewPaint.setStrokeWidth(2.0f * mDensity);
        mPreviewPaint.setColor(0xAAFFFFFF);

        mCloseIconPaint.setStyle(Paint.Style.STROKE);
        mCloseIconPaint.setStrokeWidth(1.6f * mDensity);
        mCloseIconPaint.setColor(0xFFCCCCCC);
        mCloseIconPaint.setStrokeCap(Paint.Cap.SQUARE);

        mFolderTitlePaint.setColor(0xFFFFFFFF);
        mFolderTitlePaint.setTypeface(mTheme.getFontLight());
        mFolderTitlePaint.setTextSize(20.0f * mDensity);

        // Footer buttons: Arrow (→) FIRST, Recents SECOND, right-aligned at true scroll bottom
        mArrowButton = new WpCircleButton(context, WpCircleButton.ICON_ARROW_RIGHT);
        mArrowButton.setContentDescription(context.getString(R.string.content_desc_app_list));
        mArrowButton.setAccentColor(mTheme.getAccentColor());
        mArrowButton.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                if (mListener != null) {
                    mListener.onOpenAppList();
                }
            }
        });

        mRecentsButton = new WpCircleButton(context, WpCircleButton.ICON_RECENTS);
        mRecentsButton.setContentDescription(context.getString(R.string.content_desc_recents));
        mRecentsButton.setAccentColor(mTheme.getAccentColor());
        mRecentsButton.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                if (mListener != null) {
                    mListener.onToggleRecents();
                }
            }
        });

        addView(mArrowButton);
        addView(mRecentsButton);
        setWillNotDraw(false);
        setClipChildren(false);
        setClipToPadding(false);
    }

    private int dp(float val) {
        return Math.round(val * mDensity);
    }

    public void setListener(Listener listener) {
        mListener = listener;
    }

    public void setTiles(List<TileItem> tiles, Map<String, AppInfo> lookup) {
        mTiles.clear();
        if (tiles != null) {
            mTiles.addAll(tiles);
        }
        mAppLookup = lookup != null ? lookup : new HashMap<String, AppInfo>();
        closeFolderImmediate();
        rebuildTileViews();
        requestLayout();
        invalidate();
    }

    public void updateAppLookup(Map<String, AppInfo> lookup) {
        mAppLookup = lookup != null ? lookup : new HashMap<String, AppInfo>();
        for (TileView tv : mTileViews.values()) {
            tv.setAppData(mAppLookup);
        }
        for (int i = 0; i < mFolderChildViews.size(); i++) {
            mFolderChildViews.get(i).setAppData(mAppLookup);
        }
    }

    public void setAccentColor(int accentColor) {
        mFolderLinePaint.setColor(accentColor);
        mArrowButton.setAccentColor(accentColor);
        mRecentsButton.setAccentColor(accentColor);
        for (TileView tv : mTileViews.values()) {
            tv.setAccentColor(accentColor);
        }
        for (int i = 0; i < mFolderChildViews.size(); i++) {
            mFolderChildViews.get(i).setAccentColor(accentColor);
        }
        invalidate();
    }

    public List<TileItem> getTiles() {
        return mTiles;
    }

    public boolean isInEditModeState() {
        return mEditMode;
    }

    public boolean isDragging() {
        return mIsDragging;
    }

    public boolean isFolderOpen() {
        return mOpenFolder != null && mFolderExpandProgress > 0.01f;
    }

    public void exitEditMode() {
        if (!mEditMode) {
            return;
        }
        mEditMode = false;
        mSelectedEditTile = null;
        stopJiggle();
        for (TileView tv : mTileViews.values()) {
            tv.setEditMode(false, false);
        }
        invalidate();
        notifyTilesChanged();
    }

    public void pinAppToStart(AppInfo app) {
        if (app == null) {
            return;
        }
        int[] slot = GridMath.findFirstFreeSlot(mTiles, TileItem.SIZE_MEDIUM);
        TileItem item = TileItem.createApp(app.packageName, app.className, app.label,
                TileItem.SIZE_MEDIUM, slot[0], slot[1]);
        mTiles.add(item);
        GridMath.resolveCollisions(mTiles, item);
        rebuildTileViews();
        requestLayout();
        invalidate();
        notifyTilesChanged();
    }

    public boolean removeUninstalledPackages(Map<String, AppInfo> validApps) {
        boolean changed = false;
        for (int i = mTiles.size() - 1; i >= 0; i--) {
            TileItem t = mTiles.get(i);
            if (t.isFolder) {
                for (int j = t.children.size() - 1; j >= 0; j--) {
                    if (!validApps.containsKey(t.children.get(j).getComponentKey())) {
                        t.children.remove(j);
                        changed = true;
                    }
                }
                if (t.children.size() == 0) {
                    mTiles.remove(i);
                    changed = true;
                } else if (t.children.size() == 1) {
                    TileItem sole = t.children.get(0);
                    sole.size = t.size;
                    sole.col = t.col;
                    sole.row = t.row;
                    mTiles.set(i, sole);
                    changed = true;
                }
            } else if (!validApps.containsKey(t.getComponentKey())) {
                mTiles.remove(i);
                changed = true;
            }
        }
        if (changed) {
            GridMath.compactUpward(mTiles);
            closeFolderImmediate();
            rebuildTileViews();
            requestLayout();
            invalidate();
            notifyTilesChanged();
        }
        return changed;
    }

    private void rebuildTileViews() {
        removeAllViews();
        mTileViews.clear();
        mFolderChildViews.clear();

        Typeface reg = mTheme.getFontRegular();
        Typeface lt = mTheme.getFontLight();
        int accent = mTheme.getAccentColor();

        for (int i = 0; i < mTiles.size(); i++) {
            TileItem item = mTiles.get(i);
            TileView tv = new TileView(getContext(), item, reg, lt);
            tv.setAccentColor(accent);
            tv.setAppData(mAppLookup);
            tv.setEditMode(mEditMode, mEditMode && item == mSelectedEditTile);
            mTileViews.put(item.id, tv);
            addView(tv);
        }

        if (mOpenFolder != null) {
            buildFolderChildViews(mOpenFolder);
        }

        // Keep footer buttons at the very top of Z-order inside content scroll
        addView(mArrowButton);
        addView(mRecentsButton);
    }

    private void buildFolderChildViews(TileItem folder) {
        for (int i = 0; i < mFolderChildViews.size(); i++) {
            removeView(mFolderChildViews.get(i));
        }
        mFolderChildViews.clear();
        if (folder == null) {
            return;
        }
        Typeface reg = mTheme.getFontRegular();
        Typeface lt = mTheme.getFontLight();
        int accent = mTheme.getAccentColor();
        for (int i = 0; i < folder.children.size(); i++) {
            TileItem child = folder.children.get(i);
            child.size = TileItem.SIZE_SMALL;
            TileView tv = new TileView(getContext(), child, reg, lt);
            tv.setAccentColor(accent);
            tv.setAppData(mAppLookup);
            mFolderChildViews.add(tv);
            addView(tv);
        }
    }

    private int computeFolderExpandedHeight(TileItem folder) {
        if (folder == null || folder.children.size() == 0 || mCellSize <= 0) {
            return 0;
        }
        int rows = (int) Math.ceil(folder.children.size() / 4.0);
        int pad = dp(FOLDER_PAD_DP);
        int headerH = dp(FOLDER_HEADER_H_DP);
        return headerH + pad + rows * mCellSize + Math.max(0, rows - 1) * mGap + pad + mGap;
    }

    private int getFolderAnchorRowEnd(TileItem folder) {
        if (folder == null) {
            return -1;
        }
        return folder.row + folder.getSpanRows();
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int width = MeasureSpec.getSize(widthMeasureSpec);
        int height = MeasureSpec.getSize(heightMeasureSpec);
        if (width > 0) {
            mCellSize = (width - 2 * mSideMargin - (GridMath.COLUMNS - 1) * mGap) / GridMath.COLUMNS;
            if (mCellSize < dp(36)) {
                mCellSize = dp(36);
            }
        }
        int specBtn = MeasureSpec.makeMeasureSpec(mFooterBtnSize, MeasureSpec.EXACTLY);
        mArrowButton.measure(specBtn, specBtn);
        mRecentsButton.measure(specBtn, specBtn);
        setMeasuredDimension(width, height);
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        layoutChildrenNow();
    }

    private void layoutChildrenNow() {
        int width = getWidth();
        if (width <= 0 || mCellSize <= 0) {
            return;
        }

        int anchorRowEnd = getFolderAnchorRowEnd(mOpenFolder);
        int extraFolderH = mOpenFolder != null
                ? Math.round(computeFolderExpandedHeight(mOpenFolder) * mFolderExpandProgress)
                : 0;

        int maxBottom = mTopMargin;

        // 1) Layout Start Screen tiles (shifting rows below open folder smoothly downward!)
        for (int i = 0; i < mTiles.size(); i++) {
            TileItem item = mTiles.get(i);
            TileView tv = mTileViews.get(item.id);
            if (tv == null) {
                continue;
            }
            if (mIsDragging && item == mDraggedItem && !mDragFromFolder) {
                // Dragged tile is drawn floating under finger
                int tw = tileWidthPx(item.size);
                int th = tileHeightPx(item.size);
                int dx = Math.round(mDragRawX - mDragGrabOffX);
                int dy = Math.round(mDragRawY + mScrollY - mDragGrabOffY);
                tv.layout(dx, dy, dx + tw, dy + th);
                tv.bringToFront();
                continue;
            }
            int spanC = item.getSpanCols();
            int spanR = item.getSpanRows();
            int left = mSideMargin + item.col * (mCellSize + mGap);
            int top = mTopMargin + item.row * (mCellSize + mGap);
            if (extraFolderH > 0 && item.row >= anchorRowEnd) {
                top += extraFolderH;
            }
            int tw = spanC * mCellSize + (spanC - 1) * mGap;
            int th = spanR * mCellSize + (spanR - 1) * mGap;
            tv.layout(left, top, left + tw, top + th);
            if (top + th > maxBottom) {
                maxBottom = top + th;
            }
        }

        // 2) Layout inline Folder drawer & child tiles
        if (mOpenFolder != null && extraFolderH > 0) {
            int panelTop = mTopMargin + anchorRowEnd * (mCellSize + mGap);
            int panelBottom = panelTop + extraFolderH - mGap;
            mFolderPanelRect.set(0, panelTop, width, Math.max(panelTop, panelBottom));

            int headerH = dp(FOLDER_HEADER_H_DP);
            int pad = dp(FOLDER_PAD_DP);
            mFolderTitleRect.set(mSideMargin + pad, panelTop, width - mSideMargin - dp(48), panelTop + headerH);
            mFolderCloseRect.set(width - mSideMargin - dp(44), panelTop, width - mSideMargin, panelTop + headerH);

            int gridTop = panelTop + headerH + pad;
            for (int i = 0; i < mFolderChildViews.size(); i++) {
                TileView cv = mFolderChildViews.get(i);
                if (mIsDragging && mDragFromFolder && cv == mDraggedView) {
                    continue;
                }
                int row = i / 4;
                int col = i % 4;
                int cx = mSideMargin + col * (mCellSize + mGap);
                int cy = gridTop + row * (mCellSize + mGap);
                if (mFolderExpandProgress < 0.99f) {
                    cv.setAlpha(mFolderExpandProgress);
                } else {
                    cv.setAlpha(1f);
                }
                // Clip visibility smoothly inside panel bottom
                if (cy + mCellSize <= panelBottom + mGap) {
                    cv.setVisibility(VISIBLE);
                } else {
                    cv.setVisibility(INVISIBLE);
                }
                cv.layout(cx, cy, cx + mCellSize, cy + mCellSize);
            }
            if (panelBottom > maxBottom) {
                maxBottom = panelBottom;
            }
        } else {
            mFolderPanelRect.setEmpty();
        }

        // 3) Place dragged child tile (dragged OUT of folder) floating under finger
        if (mIsDragging && mDragFromFolder && mDraggedView != null) {
            int dx = Math.round(mDragRawX - mDragGrabOffX);
            int dy = Math.round(mDragRawY + mScrollY - mDragGrabOffY);
            mDraggedView.setAlpha(1f);
            mDraggedView.setVisibility(VISIBLE);
            mDraggedView.layout(dx, dy, dx + mCellSize, dy + mCellSize);
            mDraggedView.bringToFront();
        }

        // 4) Place Footer at TRUE bottom of scroll content (right-aligned: → first, Recents second)
        int footerTop = maxBottom + mFooterTopGap;
        int recentsRight = width - mSideMargin;
        int recentsLeft = recentsRight - mFooterBtnSize;
        int arrowRight = recentsLeft - mFooterBtnGap;
        int arrowLeft = arrowRight - mFooterBtnSize;
        mArrowButton.layout(arrowLeft, footerTop, arrowRight, footerTop + mFooterBtnSize);
        mRecentsButton.layout(recentsLeft, footerTop, recentsRight, footerTop + mFooterBtnSize);

        mContentHeight = footerTop + mFooterBtnSize + mFooterBottomPad;
        clampScroll();
    }

    private int getMaxScroll() {
        return Math.max(0, mContentHeight - getHeight());
    }

    private void clampScroll() {
        int max = getMaxScroll();
        if (mScrollY < 0) {
            mScrollY = 0;
        } else if (mScrollY > max) {
            mScrollY = max;
        }
        scrollTo(0, mScrollY);
        if (mListener != null) {
            mListener.onScrollChangedForParallax(mScrollY);
        }
    }

    private int tileWidthPx(int size) {
        int spanC = TileItem.getSpanCols(size);
        return spanC * mCellSize + (spanC - 1) * mGap;
    }

    private int tileHeightPx(int size) {
        int spanR = TileItem.getSpanRows(size);
        return spanR * mCellSize + (spanR - 1) * mGap;
    }

    @Override
    protected void dispatchDraw(Canvas canvas) {
        // Draw drop slot outline behind floating dragged tile
        if (mIsDragging && mFolderMergeTarget == null && mPreviewCol >= 0 && mPreviewRow >= 0 && mDraggedItem != null) {
            int pLeft = mSideMargin + mPreviewCol * (mCellSize + mGap);
            int pTop = mTopMargin + mPreviewRow * (mCellSize + mGap);
            int pW = tileWidthPx(mDraggedItem.size);
            int pH = tileHeightPx(mDraggedItem.size);
            canvas.drawRect(pLeft, pTop, pLeft + pW, pTop + pH, mPreviewPaint);
        }

        // Draw inline Folder drawer background right behind folder child views
        if (mOpenFolder != null && !mFolderPanelRect.isEmpty() && mFolderExpandProgress > 0.01f) {
            int alpha = (int) (0xF0 * mFolderExpandProgress);
            mFolderBgPaint.setColor(Color.argb(alpha, 0x10, 0x10, 0x10));
            canvas.drawRect(mFolderPanelRect, mFolderBgPaint);

            // Accent hairline + upward pointer triangle aimed at open Folder tile
            mFolderLinePaint.setColor(mTheme.getAccentColor());
            int lineH = Math.max(2, dp(2));
            canvas.drawRect(0, mFolderPanelRect.top, getWidth(), mFolderPanelRect.top + lineH, mFolderLinePaint);
            TileView anchorView = mTileViews.get(mOpenFolder.id);
            if (anchorView != null) {
                float cx = anchorView.getLeft() + anchorView.getWidth() * 0.5f;
                float py = mFolderPanelRect.top;
                float tri = dp(8);
                mPointerPath.reset();
                mPointerPath.moveTo(cx - tri, py);
                mPointerPath.lineTo(cx, py - tri);
                mPointerPath.lineTo(cx + tri, py);
                mPointerPath.close();
                canvas.drawPath(mPointerPath, mFolderLinePaint);
            }

            // Folder header title + close button (×)
            if (mFolderExpandProgress > 0.25f) {
                mFolderTitlePaint.setAlpha((int) (255 * mFolderExpandProgress));
                String title = mOpenFolder.label != null && mOpenFolder.label.length() > 0
                        ? mOpenFolder.label : getContext().getString(R.string.folder_default_title);
                float baseY = mFolderPanelRect.top + dp(28);
                canvas.drawText(title, mSideMargin + dp(10), baseY, mFolderTitlePaint);

                float ccx = mFolderCloseRect.centerX();
                float ccy = mFolderCloseRect.centerY();
                float cs = dp(6);
                canvas.drawLine(ccx - cs, ccy - cs, ccx + cs, ccy + cs, mCloseIconPaint);
                canvas.drawLine(ccx + cs, ccy - cs, ccx - cs, ccy + cs, mCloseIconPaint);
            }
        }

        super.dispatchDraw(canvas);
    }

    @Override
    public void computeScroll() {
        if (mScroller.computeScrollOffset()) {
            mScrollY = mScroller.getCurrY();
            clampScroll();
            postInvalidateOnAnimation();
        }
    }

    private TileView findTileAt(float contentX, float contentY, boolean checkFolderFirst) {
        if (checkFolderFirst && mOpenFolder != null && mFolderExpandProgress > 0.5f
                && mFolderPanelRect.contains((int) contentX, (int) contentY)) {
            for (int i = mFolderChildViews.size() - 1; i >= 0; i--) {
                TileView cv = mFolderChildViews.get(i);
                if (cv.getVisibility() == VISIBLE
                        && contentX >= cv.getLeft() && contentX <= cv.getRight()
                        && contentY >= cv.getTop() && contentY <= cv.getBottom()) {
                    return cv;
                }
            }
            return null;
        }
        for (int i = mTiles.size() - 1; i >= 0; i--) {
            TileView tv = mTileViews.get(mTiles.get(i).id);
            if (tv != null && contentX >= tv.getLeft() && contentX <= tv.getRight()
                    && contentY >= tv.getTop() && contentY <= tv.getBottom()) {
                return tv;
            }
        }
        return null;
    }

    private boolean isFooterButtonHit(float contentX, float contentY) {
        int pad = dp(6);
        boolean arrowVisible = mArrowButton.getVisibility() == VISIBLE && mArrowButton.getAlpha() > 0.2f;
        boolean recentsVisible = mRecentsButton.getVisibility() == VISIBLE && mRecentsButton.getAlpha() > 0.2f;
        boolean hitArrow = arrowVisible
                && contentX >= (mArrowButton.getLeft() - pad) && contentX <= (mArrowButton.getRight() + pad)
                && contentY >= (mArrowButton.getTop() - pad) && contentY <= (mArrowButton.getBottom() + pad);
        boolean hitRecents = recentsVisible
                && contentX >= (mRecentsButton.getLeft() - pad) && contentX <= (mRecentsButton.getRight() + pad)
                && contentY >= (mRecentsButton.getTop() - pad) && contentY <= (mRecentsButton.getBottom() + pad);
        return hitArrow || hitRecents;
    }

    public boolean isFooterHitScreen(float screenX, float screenY) {
        return isFooterButtonHit(screenX, screenY + mScrollY);
    }

    @Override
    public boolean onInterceptTouchEvent(MotionEvent ev) {
        if (mTurnstileRunning) {
            mFooterTouchActive = false;
            return true;
        }
        int action = ev.getActionMasked();
        float cx = ev.getX();
        float cy = ev.getY() + mScrollY;
        if (action == MotionEvent.ACTION_DOWN) {
            if (isFooterButtonHit(cx, cy)) {
                mFooterTouchActive = true;
                if (getParent() != null) {
                    getParent().requestDisallowInterceptTouchEvent(true);
                }
                return false; // Let footer WpCircleButtons receive DOWN/MOVE/UP directly
            }
            mFooterTouchActive = false;
            return true;
        }
        if (mFooterTouchActive) {
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                mFooterTouchActive = false;
            }
            return false; // Never steal ACTION_MOVE/ACTION_UP from footer buttons
        }
        return true;
    }

    @Override
    public boolean onTouchEvent(MotionEvent ev) {
        if (mTurnstileRunning) {
            return true;
        }
        if (mVelocityTracker == null) {
            mVelocityTracker = VelocityTracker.obtain();
        }
        mVelocityTracker.addMovement(ev);

        int action = ev.getActionMasked();
        float x = ev.getX();
        float y = ev.getY();
        float contentY = y + mScrollY;

        switch (action) {
            case MotionEvent.ACTION_DOWN:
                if (!mScroller.isFinished()) {
                    mScroller.abortAnimation();
                }
                mTouchActive = true;
                mIsScrolling = false;
                mDownX = x;
                mDownY = y;
                mLastTouchY = y;
                mDragRawX = x;
                mDragRawY = y;

                // Check open Folder header close / rename clicks
                if (mOpenFolder != null && mFolderExpandProgress > 0.5f) {
                    if (mFolderCloseRect.contains((int) x, (int) contentY)) {
                        closeFolder();
                        return true;
                    }
                    if (mFolderTitleRect.contains((int) x, (int) contentY)) {
                        showRenameFolderDialog(mOpenFolder);
                        return true;
                    }
                }

                TileView hit = findTileAt(x, contentY, true);
                mPressedTile = hit;
                mPressedInsideFolder = (hit != null && mFolderChildViews.contains(hit));

                if (hit != null) {
                    // Check Edit Mode corner buttons on the selected tile immediately
                    float localX = x - hit.getLeft();
                    float localY = contentY - hit.getTop();
                    if (mEditMode && !mPressedInsideFolder && hit.getTileItem() == mSelectedEditTile) {
                        if (hit.hitUnpinButton(localX, localY)) {
                            unpinTile(hit.getTileItem());
                            mPressedTile = null;
                            return true;
                        }
                        if (hit.hitResizeButton(localX, localY)) {
                            resizeTile(hit.getTileItem());
                            mPressedTile = null;
                            return true;
                        }
                    }

                    // Instant 3D Camera Tilt toward finger!
                    hit.applyTilt(localX, localY);

                    // Schedule long-press (enters Edit Mode or immediately lifts tile in Edit Mode)
                    postDelayed(mLongPressRunnable, LONG_PRESS_MS);
                }
                return true;

            case MotionEvent.ACTION_MOVE:
                if (!mTouchActive) {
                    return false;
                }
                mDragRawX = x;
                mDragRawY = y;

                if (mIsDragging) {
                    handleDragMove(x, y);
                    return true;
                }

                float dx = Math.abs(x - mDownX);
                float dy = Math.abs(y - mDownY);
                if (dx > mTouchSlop || dy > mTouchSlop) {
                    removeCallbacks(mLongPressRunnable);
                    // In Edit Mode dragging the selected tile immediately starts drag reorder
                    if (mEditMode && mPressedTile != null && !mPressedInsideFolder
                            && mPressedTile.getTileItem() == mSelectedEditTile) {
                        startDragFromStart(mPressedTile);
                        handleDragMove(x, y);
                        return true;
                    }
                    if (!mIsScrolling && dy > mTouchSlop && dy >= dx) {
                        mIsScrolling = true;
                        if (mPressedTile != null) {
                            mPressedTile.releaseTilt();
                            mPressedTile = null;
                        }
                    }
                }

                if (mIsScrolling) {
                    float deltaY = mLastTouchY - y;
                    mScrollY += Math.round(deltaY);
                    clampScroll();
                }
                mLastTouchY = y;
                return true;

            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL:
                removeCallbacks(mLongPressRunnable);
                mTouchActive = false;

                if (mIsDragging) {
                    finishDrag();
                } else if (mIsScrolling) {
                    if (action == MotionEvent.ACTION_UP) {
                        mVelocityTracker.computeCurrentVelocity(1000, mMaxFling);
                        float vy = mVelocityTracker.getYVelocity();
                        if (Math.abs(vy) > mMinFling) {
                            mScroller.fling(0, mScrollY, 0, Math.round(-vy),
                                    0, 0, 0, getMaxScroll(), 0, dp(24));
                            postInvalidateOnAnimation();
                        }
                    }
                } else if (action == MotionEvent.ACTION_UP) {
                    if (mPressedTile != null) {
                        mPressedTile.releaseTilt();
                        handleTileTap(mPressedTile, mPressedInsideFolder);
                    } else if (mEditMode) {
                        exitEditMode();
                    } else if (mOpenFolder != null && !mFolderPanelRect.contains((int) x, (int) contentY)) {
                        closeFolder();
                    }
                } else if (mPressedTile != null) {
                    mPressedTile.releaseTilt();
                }

                mPressedTile = null;
                mIsScrolling = false;
                if (mVelocityTracker != null) {
                    mVelocityTracker.recycle();
                    mVelocityTracker = null;
                }
                return true;
        }
        return super.onTouchEvent(ev);
    }

    private void handleLongPress() {
        if (mPressedTile == null || mIsScrolling || mIsDragging) {
            return;
        }
        performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
        mPressedTile.releaseTilt();

        if (mPressedInsideFolder && mOpenFolder != null) {
            // Drag child app STRAIGHT OUT of open Folder back onto Start Screen!
            startDragOutOfFolder(mPressedTile, mOpenFolder);
            return;
        }

        // Enter Edit Mode & select this tile (showing Unpin + Resize buttons)
        TileItem item = mPressedTile.getTileItem();
        if (!mEditMode) {
            mEditMode = true;
            closeFolder();
            startJiggle();
        }
        mSelectedEditTile = item;
        for (TileView tv : mTileViews.values()) {
            tv.setEditMode(true, tv.getTileItem() == mSelectedEditTile);
        }
        // Lift immediately for effortless WP 8.1 drag reorder / folder creation
        startDragFromStart(mPressedTile);
    }

    private void handleTileTap(TileView tileView, boolean insideFolder) {
        TileItem item = tileView.getTileItem();
        if (mEditMode && !insideFolder) {
            mSelectedEditTile = item;
            for (TileView tv : mTileViews.values()) {
                tv.setEditMode(true, tv.getTileItem() == mSelectedEditTile);
            }
            return;
        }

        if (item.isFolder) {
            if (mOpenFolder == item) {
                closeFolder();
            } else {
                openFolder(item);
            }
        } else {
            if (mListener != null) {
                mListener.onLaunchApp(item, tileView);
            }
        }
    }

    private void startDragFromStart(TileView tv) {
        mIsDragging = true;
        mDragFromFolder = false;
        mDraggedView = tv;
        mDraggedItem = tv.getTileItem();
        mDragOriginFolder = null;
        mDragGrabOffX = mDragRawX - tv.getLeft();
        mDragGrabOffY = (mDragRawY + mScrollY) - tv.getTop();
        mFolderMergeTarget = null;
        mPreviewCol = mDraggedItem.col;
        mPreviewRow = mDraggedItem.row;
        tv.setDragging(true);
        tv.bringToFront();
        layoutChildrenNow();
        invalidate();
    }

    private void startDragOutOfFolder(TileView childView, TileItem originFolder) {
        mIsDragging = true;
        mDragFromFolder = true;
        mDraggedView = childView;
        mDraggedItem = childView.getTileItem();
        mDragOriginFolder = originFolder;
        mDragGrabOffX = mDragRawX - childView.getLeft();
        mDragGrabOffY = (mDragRawY + mScrollY) - childView.getTop();
        mFolderMergeTarget = null;
        childView.setDragging(true);
        childView.bringToFront();
        mPreviewCol = 0;
        mPreviewRow = originFolder.row + originFolder.getSpanRows();
        layoutChildrenNow();
        invalidate();
    }

    private void handleDragMove(float x, float y) {
        float contentY = y + mScrollY;

        // Auto-scroll smoothly when dragging near top or bottom viewport edges
        int edge = dp(52);
        if (y < edge && mScrollY > 0) {
            mScrollY = Math.max(0, mScrollY - dp(8));
            clampScroll();
        } else if (y > getHeight() - edge && mScrollY < getMaxScroll()) {
            mScrollY = Math.min(getMaxScroll(), mScrollY + dp(8));
            clampScroll();
        }

        // If dragging out of Folder and finger moves OUTSIDE the Folder drawer, collapse it smoothly!
        if (mDragFromFolder && mOpenFolder != null && !mFolderPanelRect.contains((int) x, (int) contentY)) {
            closeFolder();
        }

        // Detect hover dead-center over another tile → create/add to Live Folder
        clearMergeHighlight();
        TileItem candidateTarget = null;
        if (!mDraggedItem.isFolder) {
            for (int i = 0; i < mTiles.size(); i++) {
                TileItem other = mTiles.get(i);
                if (other == mDraggedItem || other == mDragOriginFolder) {
                    continue;
                }
                TileView ov = mTileViews.get(other.id);
                if (ov == null) {
                    continue;
                }
                float padX = ov.getWidth() * 0.22f;
                float padY = ov.getHeight() * 0.22f;
                if (x >= ov.getLeft() + padX && x <= ov.getRight() - padX
                        && contentY >= ov.getTop() + padY && contentY <= ov.getBottom() - padY) {
                    candidateTarget = other;
                    ov.setFolderDropHighlight(true);
                    break;
                }
            }
        }
        mFolderMergeTarget = candidateTarget;

        // Compute snapped grid drop slot preview
        float dropLeft = x - mDragGrabOffX;
        float dropTop = contentY - mDragGrabOffY;
        int col = Math.round((dropLeft - mSideMargin) / (float) (mCellSize + mGap));
        int row = Math.round((dropTop - mTopMargin) / (float) (mCellSize + mGap));
        mPreviewCol = GridMath.clampColForSize(col, mDraggedItem.size);
        mPreviewRow = Math.max(0, row);

        layoutChildrenNow();
        invalidate();
    }

    private void finishDrag() {
        clearMergeHighlight();
        if (mDraggedView != null) {
            mDraggedView.setDragging(false);
        }

        if (mDragFromFolder && mDragOriginFolder != null) {
            float contentY = mDragRawY + mScrollY;
            boolean droppedBackInFolder = (mOpenFolder == mDragOriginFolder)
                    && mFolderPanelRect.contains((int) mDragRawX, (int) contentY);
            if (!droppedBackInFolder) {
                // Remove from origin folder & place directly onto Start Screen!
                mDragOriginFolder.children.remove(mDraggedItem);
                // Dissolve folder automatically if only 1 child remains
                if (mDragOriginFolder.children.size() == 1) {
                    TileItem sole = mDragOriginFolder.children.get(0);
                    sole.size = mDragOriginFolder.size;
                    sole.col = mDragOriginFolder.col;
                    sole.row = mDragOriginFolder.row;
                    int idx = mTiles.indexOf(mDragOriginFolder);
                    if (idx >= 0) {
                        mTiles.set(idx, sole);
                    }
                    mOpenFolder = null;
                } else if (mDragOriginFolder.children.size() == 0) {
                    mTiles.remove(mDragOriginFolder);
                    mOpenFolder = null;
                }

                if (mFolderMergeTarget != null) {
                    mergeIntoFolder(mDraggedItem, mFolderMergeTarget);
                } else {
                    mDraggedItem.size = TileItem.SIZE_SMALL;
                    mDraggedItem.col = GridMath.clampColForSize(mPreviewCol, mDraggedItem.size);
                    mDraggedItem.row = Math.max(0, mPreviewRow);
                    mTiles.add(mDraggedItem);
                    GridMath.resolveCollisions(mTiles, mDraggedItem);
                }
                GridMath.compactUpward(mTiles);
                closeFolderImmediate();
                rebuildTileViews();
                notifyTilesChanged();
            }
        } else if (mDraggedItem != null) {
            if (mFolderMergeTarget != null && !mDraggedItem.isFolder) {
                // Dragged tile dropped onto another tile → Create or add to Live Folder!
                mTiles.remove(mDraggedItem);
                mergeIntoFolder(mDraggedItem, mFolderMergeTarget);
                GridMath.compactUpward(mTiles);
                rebuildTileViews();
                notifyTilesChanged();
            } else {
                // Normal reorder on 4-column Start Grid
                mDraggedItem.col = GridMath.clampColForSize(mPreviewCol, mDraggedItem.size);
                mDraggedItem.row = Math.max(0, mPreviewRow);
                GridMath.resolveCollisions(mTiles, mDraggedItem);
                GridMath.compactUpward(mTiles);
                notifyTilesChanged();
            }
        }

        mIsDragging = false;
        mDragFromFolder = false;
        mDraggedItem = null;
        mDraggedView = null;
        mDragOriginFolder = null;
        mFolderMergeTarget = null;
        mPreviewCol = -1;
        mPreviewRow = -1;
        requestLayout();
        invalidate();
    }

    private void mergeIntoFolder(TileItem incoming, TileItem target) {
        if (target.isFolder) {
            incoming.size = TileItem.SIZE_SMALL;
            target.children.add(incoming);
            mSelectedEditTile = target;
        } else {
            int idx = mTiles.indexOf(target);
            TileItem folder = TileItem.createFolder(
                    getContext().getString(R.string.folder_default_title),
                    target.size == TileItem.SIZE_SMALL ? TileItem.SIZE_MEDIUM : target.size,
                    GridMath.clampColForSize(target.col, target.size == TileItem.SIZE_SMALL ? TileItem.SIZE_MEDIUM : target.size),
                    target.row,
                    target,
                    incoming);
            if (idx >= 0) {
                mTiles.set(idx, folder);
            } else {
                mTiles.add(folder);
            }
            GridMath.resolveCollisions(mTiles, folder);
            mSelectedEditTile = folder;
        }
    }

    private void clearMergeHighlight() {
        for (TileView tv : mTileViews.values()) {
            tv.setFolderDropHighlight(false);
        }
    }

    private void unpinTile(TileItem item) {
        mTiles.remove(item);
        if (mSelectedEditTile == item) {
            mSelectedEditTile = null;
        }
        GridMath.compactUpward(mTiles);
        rebuildTileViews();
        requestLayout();
        invalidate();
        notifyTilesChanged();
    }

    private void resizeTile(TileItem item) {
        int newSize = item.nextSize();
        item.size = newSize;
        item.col = GridMath.clampColForSize(item.col, newSize);
        GridMath.resolveCollisions(mTiles, item);
        GridMath.compactUpward(mTiles);
        rebuildTileViews();
        requestLayout();
        invalidate();
        notifyTilesChanged();
    }

    private void openFolder(TileItem folder) {
        if (mFolderAnimator != null) {
            mFolderAnimator.cancel();
        }
        mOpenFolder = folder;
        buildFolderChildViews(folder);
        mFolderExpandProgress = 0f;
        mFolderAnimator = ValueAnimator.ofFloat(0f, 1f);
        mFolderAnimator.setDuration(260);
        mFolderAnimator.setInterpolator(new DecelerateInterpolator(2.2f));
        mFolderAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                mFolderExpandProgress = ((Float) animation.getAnimatedValue()).floatValue();
                layoutChildrenNow();
                invalidate();
            }
        });
        mFolderAnimator.start();
    }

    public void closeFolder() {
        if (mOpenFolder == null) {
            return;
        }
        if (mFolderAnimator != null) {
            mFolderAnimator.cancel();
        }
        final float start = mFolderExpandProgress;
        mFolderAnimator = ValueAnimator.ofFloat(start, 0f);
        mFolderAnimator.setDuration(200);
        mFolderAnimator.setInterpolator(new AccelerateInterpolator(1.6f));
        mFolderAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                mFolderExpandProgress = ((Float) animation.getAnimatedValue()).floatValue();
                layoutChildrenNow();
                invalidate();
            }
        });
        mFolderAnimator.addListener(new AnimatorListenerAdapter() {
            @Override
            public void onAnimationEnd(Animator animation) {
                closeFolderImmediate();
                layoutChildrenNow();
                invalidate();
            }
        });
        mFolderAnimator.start();
    }

    private void closeFolderImmediate() {
        for (int i = 0; i < mFolderChildViews.size(); i++) {
            removeView(mFolderChildViews.get(i));
        }
        mFolderChildViews.clear();
        mOpenFolder = null;
        mFolderExpandProgress = 0f;
        mFolderPanelRect.setEmpty();
    }

    private void showRenameFolderDialog(final TileItem folder) {
        final EditText input = new EditText(getContext());
        input.setSingleLine(true);
        input.setText(folder.label);
        input.setTypeface(mTheme.getFontRegular());
        input.setSelection(input.getText().length());

        new AlertDialog.Builder(getContext())
                .setTitle(R.string.action_rename_folder)
                .setView(input)
                .setPositiveButton(R.string.action_ok, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        String name = input.getText().toString().trim();
                        if (name.length() > 0) {
                            folder.label = name;
                            TileView fv = mTileViews.get(folder.id);
                            if (fv != null) {
                                fv.invalidate();
                            }
                            invalidate();
                            notifyTilesChanged();
                        }
                    }
                })
                .setNegativeButton(R.string.action_cancel, null)
                .show();
    }

    private void startJiggle() {
        stopJiggle();
        mJiggleAnimator = ValueAnimator.ofFloat(0f, (float) (Math.PI * 2.0));
        mJiggleAnimator.setDuration(420);
        mJiggleAnimator.setRepeatCount(ValueAnimator.INFINITE);
        mJiggleAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                mJigglePhase = ((Float) animation.getAnimatedValue()).floatValue();
                for (int i = 0; i < mTiles.size(); i++) {
                    TileView tv = mTileViews.get(mTiles.get(i).id);
                    if (tv == null) {
                        continue;
                    }
                    float offset = i * 1.13f;
                    float angle = (float) Math.sin(mJigglePhase + offset) * 1.05f;
                    float ox = (float) Math.cos(mJigglePhase + offset) * 0.6f * mDensity;
                    float oy = (float) Math.sin((mJigglePhase + offset) * 0.8f) * 0.5f * mDensity;
                    tv.setJiggle(angle, ox, oy);
                }
            }
        });
        mJiggleAnimator.start();
    }

    private void stopJiggle() {
        if (mJiggleAnimator != null) {
            mJiggleAnimator.cancel();
            mJiggleAnimator = null;
        }
    }

    /**
     * 3D Turnstile launch choreography:
     * Swings every visible tile along the Y axis anchored on the left edge (0° -> -78°),
     * with the tapped tile leaving last (authentic Windows Phone 8.1!).
     */
    public void playTurnstileOut(final TileView clickedTile, final Runnable onComplete) {
        if (mTurnstileAnimator != null) {
            mTurnstileAnimator.cancel();
        }
        mTurnstileRunning = true;
        final List<TileView> all = collectVisibleTiles();
        mTurnstileAnimator = ValueAnimator.ofFloat(0f, 1f);
        mTurnstileAnimator.setDuration(280);
        mTurnstileAnimator.setInterpolator(new AccelerateInterpolator(1.7f));
        mTurnstileAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                float globalT = ((Float) animation.getAnimatedValue()).floatValue();
                for (int i = 0; i < all.size(); i++) {
                    TileView tv = all.get(i);
                    float delay = (tv == clickedTile) ? 0.28f : ((i % 5) * 0.045f);
                    float localT = Math.max(0f, Math.min(1f, (globalT - delay) / (1f - delay)));
                    float angle = -78f * localT;
                    float alpha = 1f - localT * 0.92f;
                    tv.setTurnstileState(angle, alpha, tv.getHeight() * 0.5f);
                }
                mArrowButton.setAlpha(1f - globalT);
                mRecentsButton.setAlpha(1f - globalT);
            }
        });
        mTurnstileAnimator.addListener(new AnimatorListenerAdapter() {
            @Override
            public void onAnimationEnd(Animator animation) {
                mTurnstileRunning = false;
                if (onComplete != null) {
                    onComplete.run();
                }
            }
        });
        mTurnstileAnimator.start();
    }

    /**
     * 3D Turnstile return-Home choreography:
     * Swings tiles smoothly back into view along Y axis (-75° -> 0°).
     */
    public void playTurnstileIn() {
        if (mTurnstileAnimator != null) {
            mTurnstileAnimator.cancel();
        }
        mTurnstileRunning = true;
        final List<TileView> all = collectVisibleTiles();
        for (int i = 0; i < all.size(); i++) {
            TileView tv = all.get(i);
            tv.setTurnstileState(-75f, 0.08f, tv.getHeight() * 0.5f);
        }
        mArrowButton.setAlpha(0f);
        mRecentsButton.setAlpha(0f);

        mTurnstileAnimator = ValueAnimator.ofFloat(0f, 1f);
        mTurnstileAnimator.setDuration(320);
        mTurnstileAnimator.setInterpolator(new DecelerateInterpolator(2.2f));
        mTurnstileAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                float globalT = ((Float) animation.getAnimatedValue()).floatValue();
                for (int i = 0; i < all.size(); i++) {
                    TileView tv = all.get(i);
                    float delay = (i % 6) * 0.055f;
                    float localT = Math.max(0f, Math.min(1f, (globalT - delay) / (1f - delay)));
                    float angle = -75f * (1f - localT);
                    float alpha = 0.08f + 0.92f * localT;
                    tv.setTurnstileState(angle, alpha, tv.getHeight() * 0.5f);
                }
                mArrowButton.setAlpha(globalT);
                mRecentsButton.setAlpha(globalT);
            }
        });
        mTurnstileAnimator.addListener(new AnimatorListenerAdapter() {
            @Override
            public void onAnimationEnd(Animator animation) {
                mTurnstileRunning = false;
                for (int i = 0; i < all.size(); i++) {
                    all.get(i).resetTurnstile();
                }
                mArrowButton.setAlpha(1f);
                mRecentsButton.setAlpha(1f);
            }
        });
        mTurnstileAnimator.start();
    }

    public void resetTurnstileImmediate() {
        if (mTurnstileAnimator != null) {
            mTurnstileAnimator.cancel();
            mTurnstileAnimator = null;
        }
        mTurnstileRunning = false;
        for (TileView tv : mTileViews.values()) {
            tv.resetTurnstile();
        }
        for (int i = 0; i < mFolderChildViews.size(); i++) {
            mFolderChildViews.get(i).resetTurnstile();
        }
        mArrowButton.setAlpha(1f);
        mRecentsButton.setAlpha(1f);
    }

    private List<TileView> collectVisibleTiles() {
        List<TileView> result = new ArrayList<TileView>();
        int viewTop = mScrollY;
        int viewBottom = mScrollY + getHeight();
        for (int i = 0; i < mTiles.size(); i++) {
            TileView tv = mTileViews.get(mTiles.get(i).id);
            if (tv != null && tv.getBottom() >= viewTop && tv.getTop() <= viewBottom) {
                result.add(tv);
            }
        }
        for (int i = 0; i < mFolderChildViews.size(); i++) {
            TileView cv = mFolderChildViews.get(i);
            if (cv.getVisibility() == VISIBLE && cv.getBottom() >= viewTop && cv.getTop() <= viewBottom) {
                result.add(cv);
            }
        }
        return result;
    }

    private void notifyTilesChanged() {
        if (mListener != null) {
            mListener.onTilesChanged(mTiles);
        }
    }
}
