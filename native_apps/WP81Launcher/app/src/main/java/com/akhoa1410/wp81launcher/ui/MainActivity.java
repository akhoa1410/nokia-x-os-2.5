package com.akhoa1410.wp81launcher.ui;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.view.Window;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.Toast;

import com.akhoa1410.wp81launcher.data.AppLoader;
import com.akhoa1410.wp81launcher.data.ThemeManager;
import com.akhoa1410.wp81launcher.data.TileRepository;
import com.akhoa1410.wp81launcher.model.AppInfo;
import com.akhoa1410.wp81launcher.model.TileItem;
import com.akhoa1410.wp81launcher.util.SystemActions;

import java.util.List;
import java.util.Map;

/**
 * Main HOME Activity for WP 8.1 Launcher (API 18 pure Java SDK):
 *  - Root layers: ParallaxWallpaperView (0.4x scroll) -> StartGridView <-> AppListView
 *  - Smooth horizontal swipe between Start Screen and App List (disabled while editing/dragging tiles)
 *  - Live Accent color syncing from Settings.System["nokia_wp81_accent_color"]
 *  - 3D Camera Turnstile animation on launching any app and when returning Home
 *  - BroadcastReceiver for app install / uninstall / update events
 */
public final class MainActivity extends Activity {
    private static final int PAGE_START = 0;
    private static final int PAGE_APP_LIST = 1;

    private ThemeManager mTheme;
    private TileRepository mRepository;
    private AppLoader mAppLoader;

    private ParallaxWallpaperView mWallpaperView;
    private StartGridView mStartGrid;
    private AppListView mAppList;
    private FrameLayout mRoot;

    private int mCurrentPage = PAGE_START;
    private float mPageProgress = 0f; // 0f = Start Screen, 1f = App List
    private ValueAnimator mPageAnimator;
    private boolean mShouldPlayTurnstileIn = false;
    private boolean mFirstLoadDone = false;

    // Horizontal swipe pager tracking
    private int mTouchSlop;
    private float mSwipeDownX;
    private float mSwipeDownY;
    private boolean mHorizontalSwiping = false;

    private final BroadcastReceiver mPackageReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            reloadApps();
        }
    };

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        requestWindowFeature(Window.FEATURE_NO_TITLE);

        mTheme = new ThemeManager(this);
        mRepository = new TileRepository(this);
        mAppLoader = new AppLoader(this);
        mTouchSlop = ViewConfiguration.get(this).getScaledTouchSlop();

        mRoot = new PagerRootLayout(this);
        mRoot.setBackgroundColor(0xFF000000);

        mWallpaperView = new ParallaxWallpaperView(this);
        mWallpaperView.setAccentColor(mTheme.getAccentColor());
        mRoot.addView(mWallpaperView, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));

        mStartGrid = new StartGridView(this, mTheme);
        mStartGrid.setListener(new StartGridView.Listener() {
            @Override
            public void onScrollChangedForParallax(int scrollY) {
                mWallpaperView.setParallaxScroll(scrollY);
            }

            @Override
            public void onLaunchApp(TileItem item, TileView sourceView) {
                launchWithTurnstile(item.packageName, item.className, sourceView);
            }

            @Override
            public void onOpenAppList() {
                animateToPage(PAGE_APP_LIST);
            }

            @Override
            public void onToggleRecents() {
                SystemActions.toggleRecents(MainActivity.this);
            }

            @Override
            public void onTilesChanged(List<TileItem> tiles) {
                mRepository.save(tiles);
            }
        });
        mRoot.addView(mStartGrid, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));

        mAppList = new AppListView(this, mTheme);
        mAppList.setListener(new AppListView.Listener() {
            @Override
            public void onBackToStart() {
                animateToPage(PAGE_START);
            }

            @Override
            public void onLaunchApp(AppInfo app) {
                launchDirect(app.packageName, app.className);
            }

            @Override
            public void onPinAppToStart(AppInfo app) {
                mStartGrid.pinAppToStart(app);
                animateToPage(PAGE_START);
                Toast.makeText(MainActivity.this, app.label, Toast.LENGTH_SHORT).show();
            }
        });
        mRoot.addView(mAppList, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));

        setContentView(mRoot);
        mRoot.post(new Runnable() {
            @Override
            public void run() {
                applyPageProgress(0f);
            }
        });

        registerPackageReceiver();
        mTheme.startObserving(new ThemeManager.AccentChangeListener() {
            @Override
            public void onAccentChanged(int accentColor) {
                applyAccentColor(accentColor);
            }
        });

        reloadApps();
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (mTheme.refreshAccent()) {
            applyAccentColor(mTheme.getAccentColor());
        }
        mWallpaperView.reloadWallpaper();
        if (mShouldPlayTurnstileIn) {
            mShouldPlayTurnstileIn = false;
            mRoot.post(new Runnable() {
                @Override
                public void run() {
                    mStartGrid.playTurnstileIn();
                }
            });
        } else {
            mStartGrid.resetTurnstileImmediate();
        }
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        // Pressing Home returns cleanly to Start Screen, exits Edit Mode, and closes open Folder
        if (mStartGrid.isInEditModeState()) {
            mStartGrid.exitEditMode();
        }
        if (mStartGrid.isFolderOpen()) {
            mStartGrid.closeFolder();
        }
        if (mCurrentPage != PAGE_START) {
            animateToPage(PAGE_START);
        }
    }

    @Override
    public void onBackPressed() {
        if (mCurrentPage == PAGE_APP_LIST) {
            if (!mAppList.handleBackPressed()) {
                animateToPage(PAGE_START);
            }
            return;
        }
        if (mStartGrid.isInEditModeState()) {
            mStartGrid.exitEditMode();
            return;
        }
        if (mStartGrid.isFolderOpen()) {
            mStartGrid.closeFolder();
        }
        // Launcher root intentionally stays on Home when Back is pressed
    }

    @Override
    protected void onDestroy() {
        mTheme.stopObserving();
        try {
            unregisterReceiver(mPackageReceiver);
        } catch (Throwable ignored) {
        }
        super.onDestroy();
    }

    private void applyAccentColor(int color) {
        mWallpaperView.setAccentColor(color);
        mStartGrid.setAccentColor(color);
        mAppList.setAccentColor(color);
    }

    private void registerPackageReceiver() {
        IntentFilter filter = new IntentFilter();
        filter.addAction(Intent.ACTION_PACKAGE_ADDED);
        filter.addAction(Intent.ACTION_PACKAGE_REMOVED);
        filter.addAction(Intent.ACTION_PACKAGE_CHANGED);
        filter.addDataScheme("package");
        registerReceiver(mPackageReceiver, filter);
    }

    private void reloadApps() {
        mAppLoader.loadAsync(new AppLoader.Callback() {
            @Override
            public void onAppsLoaded(List<AppInfo> sortedApps, Map<String, AppInfo> lookup) {
                mAppList.setApps(sortedApps);
                if (!mFirstLoadDone) {
                    mFirstLoadDone = true;
                    List<TileItem> tiles;
                    if (mRepository.hasSavedLayout()) {
                        tiles = mRepository.load();
                    } else {
                        tiles = TileRepository.buildDefaultLayout(sortedApps);
                        mRepository.save(tiles);
                    }
                    mStartGrid.setTiles(tiles, lookup);
                    mStartGrid.removeUninstalledPackages(lookup);
                    mStartGrid.playTurnstileIn();
                } else {
                    mStartGrid.updateAppLookup(lookup);
                    mStartGrid.removeUninstalledPackages(lookup);
                }
            }
        });
    }

    private void launchWithTurnstile(final String pkg, final String cls, TileView sourceView) {
        if (mStartGrid.isInEditModeState()) {
            return;
        }
        mShouldPlayTurnstileIn = true;
        mStartGrid.playTurnstileOut(sourceView, new Runnable() {
            @Override
            public void run() {
                launchDirect(pkg, cls);
            }
        });
    }

    private void launchDirect(String pkg, String cls) {
        try {
            Intent intent = SystemActions.buildLaunchIntent(pkg, cls);
            startActivity(intent);
            overridePendingTransition(0, 0);
        } catch (Throwable t) {
            mShouldPlayTurnstileIn = false;
            mStartGrid.resetTurnstileImmediate();
            Toast.makeText(this, pkg, Toast.LENGTH_SHORT).show();
        }
    }

    private void animateToPage(int targetPage) {
        mCurrentPage = targetPage;
        final float target = targetPage == PAGE_APP_LIST ? 1f : 0f;
        final float start = mPageProgress;
        if (mPageAnimator != null) {
            mPageAnimator.cancel();
        }
        mPageAnimator = ValueAnimator.ofFloat(start, target);
        mPageAnimator.setDuration(260);
        mPageAnimator.setInterpolator(new DecelerateInterpolator(2.2f));
        mPageAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                applyPageProgress(((Float) animation.getAnimatedValue()).floatValue());
            }
        });
        mPageAnimator.start();
    }

    private void applyPageProgress(float progress) {
        mPageProgress = Math.max(0f, Math.min(1f, progress));
        int w = mRoot.getWidth();
        if (w <= 0) {
            return;
        }
        // Smooth authentic WP 8.1 slide between Start Screen and App List
        mStartGrid.setTranslationX(-mPageProgress * w);
        mStartGrid.setAlpha(1f - mPageProgress * 0.35f);
        mAppList.setTranslationX((1f - mPageProgress) * w);
        mAppList.setVisibility(mPageProgress > 0.001f ? FrameLayout.VISIBLE : FrameLayout.INVISIBLE);
    }

    /**
     * Root FrameLayout that intercepts horizontal swipes between Start Screen and App List
     * without interfering with vertical Start Grid scrolling or Edit Mode drag-and-drop.
     */
    private final class PagerRootLayout extends FrameLayout {
        PagerRootLayout(Context context) {
            super(context);
        }

        @Override
        public boolean onInterceptTouchEvent(MotionEvent ev) {
            if (mStartGrid.isInEditModeState() || mStartGrid.isDragging()) {
                return false;
            }
            if (mCurrentPage == PAGE_APP_LIST && mAppList.isOverlayOpen()) {
                return false;
            }
            int action = ev.getActionMasked();
            float x = ev.getX();
            float y = ev.getY();

            switch (action) {
                case MotionEvent.ACTION_DOWN:
                    mSwipeDownX = x;
                    mSwipeDownY = y;
                    mHorizontalSwiping = false;
                    if (mCurrentPage == PAGE_START && mStartGrid.isFooterHitScreen(x, y)) {
                        return false;
                    }
                    break;
                case MotionEvent.ACTION_MOVE:
                    if (mCurrentPage == PAGE_START && mStartGrid.isFooterHitScreen(mSwipeDownX, mSwipeDownY)) {
                        return false;
                    }
                    float dx = x - mSwipeDownX;
                    float dy = y - mSwipeDownY;
                    if (Math.abs(dx) > mTouchSlop * 1.6f && Math.abs(dx) > Math.abs(dy) * 1.6f) {
                        // Allow swipe left on Start Screen -> App List, or swipe right on App List -> Start Screen
                        if ((mCurrentPage == PAGE_START && dx < 0) || (mCurrentPage == PAGE_APP_LIST && dx > 0)) {
                            mHorizontalSwiping = true;
                            return true;
                        }
                    }
                    break;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    mHorizontalSwiping = false;
                    break;
            }
            return false;
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            if (!mHorizontalSwiping) {
                return super.onTouchEvent(ev);
            }
            int w = getWidth();
            if (w <= 0) {
                return false;
            }
            int action = ev.getActionMasked();
            float dx = ev.getX() - mSwipeDownX;

            if (action == MotionEvent.ACTION_MOVE) {
                float base = (mCurrentPage == PAGE_START) ? 0f : 1f;
                applyPageProgress(base - (dx / (float) w));
                return true;
            } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                mHorizontalSwiping = false;
                if (mPageProgress > 0.30f && mCurrentPage == PAGE_START) {
                    animateToPage(PAGE_APP_LIST);
                } else if (mPageProgress < 0.70f && mCurrentPage == PAGE_APP_LIST) {
                    animateToPage(PAGE_START);
                } else {
                    animateToPage(mCurrentPage);
                }
                return true;
            }
            return super.onTouchEvent(ev);
        }
    }
}
