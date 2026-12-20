package com.akhoa1410.wp81settings.ui;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Bundle;
import android.provider.Settings;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.Window;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.akhoa1410.wp81settings.R;
import com.akhoa1410.wp81settings.data.SettingsTheme;
import com.akhoa1410.wp81settings.data.WpAccentPalette;
import com.akhoa1410.wp81settings.util.HardwareStatus;

/**
 * 99% authentic Windows Phone 8.1 Settings Pivot Activity (API 18 pure Java SDK):
 *  - Pure black #FF000000 background
 *  - Top small uppercase label: "CÀI ĐẶT" (13sp, Bold)
 *  - Giant Light sliding Pivot headers (48sp): "hệ thống" (white) + peeking "ứng dụng" (#555555)
 *  - Vertical list with NO icons, NO horizontal dividers: 24sp Light title + 13sp #999999 status
 */
public final class MainActivity extends Activity {
    private static final int TAB_SYSTEM = 0;
    private static final int TAB_APPS = 1;

    private SettingsTheme mTheme;
    private float mDensity;
    private int mTouchSlop;

    private FrameLayout mRoot;
    private TextView mPivotSystem;
    private TextView mPivotApps;
    private ScrollView mSystemScroll;
    private ScrollView mAppsScroll;

    // Live subtitle references refreshed in onResume()
    private TextView mSubWifi;
    private TextView mSubBt;
    private TextView mSubAirplane;
    private TextView mSubTheme;
    private TextView mSubLock;
    private TextView mSubStatusBar;
    private TextView mSubSound;
    private TextView mSubStorage;

    private int mCurrentTab = TAB_SYSTEM;
    private float mTabProgress = 0f; // 0f = hệ thống, 1f = ứng dụng
    private ValueAnimator mTabAnimator;

    private float mDownX;
    private float mDownY;
    private boolean mSwiping = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        requestWindowFeature(Window.FEATURE_NO_TITLE);

        mTheme = new SettingsTheme(this);
        mDensity = getResources().getDisplayMetrics().density;
        mTouchSlop = ViewConfiguration.get(this).getScaledTouchSlop();

        mRoot = new PivotRootLayout(this);
        mRoot.setBackgroundColor(0xFF000000);

        LinearLayout shell = new LinearLayout(this);
        shell.setOrientation(LinearLayout.VERTICAL);
        shell.setBackgroundColor(0xFF000000);
        mRoot.addView(shell, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));

        // Top small uppercase "CÀI ĐẶT" (13sp, Bold)
        TextView appHeader = new TextView(this);
        appHeader.setText(R.string.header_settings);
        appHeader.setTextSize(13f);
        appHeader.setTypeface(mTheme.getFontBold());
        appHeader.setTextColor(0xFFFFFFFF);
        appHeader.setPadding(dp(18), dp(20), dp(18), dp(0));
        shell.addView(appHeader);

        // Giant WP 8.1 Pivot Title Bar (48sp Light) — "ứng dụng" peeks on the right!
        FrameLayout pivotBar = new FrameLayout(this);
        pivotBar.setClipChildren(false);
        LinearLayout.LayoutParams pivotBarLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(68));
        pivotBarLp.bottomMargin = dp(6);

        mPivotSystem = new TextView(this);
        mPivotSystem.setText(R.string.pivot_system);
        mPivotSystem.setTextSize(48f);
        mPivotSystem.setTypeface(mTheme.getFontLight());
        mPivotSystem.setTextColor(0xFFFFFFFF);
        mPivotSystem.setSingleLine(true);
        mPivotSystem.setPadding(dp(16), 0, dp(22), 0);
        mPivotSystem.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                animateToTab(TAB_SYSTEM);
            }
        });
        pivotBar.addView(mPivotSystem, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.WRAP_CONTENT, FrameLayout.LayoutParams.WRAP_CONTENT));

        mPivotApps = new TextView(this);
        mPivotApps.setText(R.string.pivot_apps);
        mPivotApps.setTextSize(48f);
        mPivotApps.setTypeface(mTheme.getFontLight());
        mPivotApps.setTextColor(0xFF555555);
        mPivotApps.setSingleLine(true);
        mPivotApps.setPadding(dp(16), 0, dp(22), 0);
        mPivotApps.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                animateToTab(TAB_APPS);
            }
        });
        pivotBar.addView(mPivotApps, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.WRAP_CONTENT, FrameLayout.LayoutParams.WRAP_CONTENT));

        shell.addView(pivotBar, pivotBarLp);

        // Two horizontally sliding vertical scroll pages (NO icons, NO horizontal dividers!)
        FrameLayout pager = new FrameLayout(this);
        mSystemScroll = buildSystemTab();
        mAppsScroll = buildAppsTab();
        pager.addView(mSystemScroll, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        pager.addView(mAppsScroll, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        shell.addView(pager, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));

        setContentView(mRoot);
        mRoot.post(new Runnable() {
            @Override
            public void run() {
                applyTabProgress(0f);
            }
        });
    }

    @Override
    protected void onResume() {
        super.onResume();
        refreshLiveSubtitles();
    }

    private ScrollView buildSystemTab() {
        ScrollView sv = createCleanScrollView();
        LinearLayout list = createCleanListColumn();

        mSubWifi = addSettingsItem(list, "wi-fi", "", intentOpener(Settings.ACTION_WIFI_SETTINGS, null));
        mSubBt = addSettingsItem(list, "bluetooth", "", intentOpener(Settings.ACTION_BLUETOOTH_SETTINGS, null));
        mSubAirplane = addSettingsItem(list, "chế độ máy bay", "", intentOpener(Settings.ACTION_AIRPLANE_MODE_SETTINGS, Settings.ACTION_WIRELESS_SETTINGS));
        addSettingsItem(list, "mạng di động + SIM", "quản lý SIM và dữ liệu",
                intentOpener(Settings.ACTION_DATA_ROAMING_SETTINGS, Settings.ACTION_WIRELESS_SETTINGS));

        // Custom WP 8.1 Sub-screens
        mSubTheme = addSettingsItem(list, "màn hình bắt đầu + chủ đề", "", activityOpener(ThemeActivity.class));
        mSubLock = addSettingsItem(list, "màn hình khóa", "", activityOpener(LockscreenActivity.class));
        mSubStatusBar = addSettingsItem(list, "thanh trạng thái & pin", "", activityOpener(StatusBarActivity.class));

        mSubSound = addSettingsItem(list, "âm thanh", "", intentOpener(Settings.ACTION_SOUND_SETTINGS, null));
        addSettingsItem(list, "hiển thị & độ sáng", "độ sáng và thời gian chờ màn hình",
                intentOpener(Settings.ACTION_DISPLAY_SETTINGS, null));
        mSubStorage = addSettingsItem(list, "bộ nhớ", "",
                intentOpener(Settings.ACTION_INTERNAL_STORAGE_SETTINGS, Settings.ACTION_MEMORY_CARD_SETTINGS));
        addSettingsItem(list, "pin", "mức sử dụng pin hệ thống",
                intentOpener("android.intent.action.POWER_USAGE_SUMMARY", Settings.ACTION_SETTINGS));
        addSettingsItem(list, "vị trí", "GPS và định vị mạng",
                intentOpener(Settings.ACTION_LOCATION_SOURCE_SETTINGS, null));
        addSettingsItem(list, "ngày + giờ", "múi giờ và định dạng",
                intentOpener(Settings.ACTION_DATE_SETTINGS, null));
        addSettingsItem(list, "ngôn ngữ", "ngôn ngữ hiển thị và khu vực",
                intentOpener(Settings.ACTION_LOCALE_SETTINGS, null));

        addSettingsItem(list, "nhật ký thay đổi", "Nokia X2 OS 2.5 Final — chi tiết bản phát hành",
                activityOpener(ChangelogActivity.class));
        addSettingsItem(list, "thông tin", "Nokia X2 OS 2.5 Final",
                activityOpener(AboutActivity.class));

        sv.addView(list);
        return sv;
    }

    private ScrollView buildAppsTab() {
        ScrollView sv = createCleanScrollView();
        LinearLayout list = createCleanListColumn();

        addSettingsItem(list, "ứng dụng đã cài", "xem, quản lý và gỡ cài đặt",
                intentOpener(Settings.ACTION_MANAGE_APPLICATIONS_SETTINGS, Settings.ACTION_APPLICATION_SETTINGS));
        addSettingsItem(list, "tất cả ứng dụng", "ứng dụng hệ thống và đã tải",
                intentOpener(Settings.ACTION_MANAGE_ALL_APPLICATIONS_SETTINGS, Settings.ACTION_APPLICATION_SETTINGS));
        addSettingsItem(list, "bàn phím", "phương thức nhập và từ điển",
                intentOpener(Settings.ACTION_INPUT_METHOD_SETTINGS, null));
        addSettingsItem(list, "tài khoản + đồng bộ", "dịch vụ và đồng bộ hóa",
                intentOpener(Settings.ACTION_SYNC_SETTINGS, null));
        addSettingsItem(list, "trợ năng", "cỡ chữ và thao tác hỗ trợ",
                intentOpener(Settings.ACTION_ACCESSIBILITY_SETTINGS, null));
        addSettingsItem(list, "ứng dụng mặc định & khác", "thiết lập nâng cao Android 4.3",
                intentOpener(Settings.ACTION_APPLICATION_SETTINGS, Settings.ACTION_SETTINGS));

        sv.addView(list);
        return sv;
    }

    private ScrollView createCleanScrollView() {
        ScrollView sv = new ScrollView(this);
        sv.setBackgroundColor(0xFF000000);
        sv.setVerticalScrollBarEnabled(false);
        sv.setFadingEdgeLength(0);
        return sv;
    }

    private LinearLayout createCleanListColumn() {
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(0, dp(4), 0, dp(36));
        return col;
    }

    /**
     * Pure WP 8.1 settings row: NO icon, NO horizontal divider!
     * Title: 24sp Light white | Subtitle: 13sp #999999 directly underneath.
     */
    private TextView addSettingsItem(LinearLayout parent, String title, String subtitle,
                                     View.OnClickListener onClick) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.VERTICAL);
        row.setPadding(dp(18), dp(10), dp(18), dp(10));
        row.setClickable(true);
        row.setBackground(createFlatSelector());
        row.setOnClickListener(onClick);

        TextView tvTitle = new TextView(this);
        tvTitle.setText(title);
        tvTitle.setTextSize(24f);
        tvTitle.setTypeface(mTheme.getFontRegular());
        tvTitle.setTextColor(0xFFFFFFFF);
        tvTitle.setIncludeFontPadding(false);
        row.addView(tvTitle);

        TextView tvSub = new TextView(this);
        tvSub.setText(subtitle);
        tvSub.setTextSize(13f);
        tvSub.setTypeface(mTheme.getFontRegular());
        tvSub.setTextColor(0xFF999999);
        tvSub.setPadding(0, dp(2), 0, 0);
        row.addView(tvSub);

        parent.addView(row, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));
        return tvSub;
    }

    private StateListDrawable createFlatSelector() {
        StateListDrawable sld = new StateListDrawable();
        sld.addState(new int[]{android.R.attr.state_pressed}, new ColorDrawable(0xFF1A1A1A));
        sld.addState(new int[]{}, new ColorDrawable(0x00000000));
        return sld;
    }

    private View.OnClickListener intentOpener(final String action, final String fallback) {
        return new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HardwareStatus.openSystemSettings(MainActivity.this, action, fallback);
            }
        };
    }

    private View.OnClickListener activityOpener(final Class<?> cls) {
        return new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                startActivity(new Intent(MainActivity.this, cls));
            }
        };
    }

    private void refreshLiveSubtitles() {
        mSubWifi.setText(HardwareStatus.getWifiSubtitle(this));
        mSubBt.setText(HardwareStatus.getBluetoothSubtitle());
        mSubAirplane.setText(HardwareStatus.getAirplaneSubtitle(this));
        mSubSound.setText(HardwareStatus.getSoundSubtitle(this));
        mSubStorage.setText(HardwareStatus.getStorageSummary());

        int accent = mTheme.getAccentColor();
        mSubTheme.setText(WpAccentPalette.getNameForColor(accent));

        String savedWp = mTheme.getString(SettingsTheme.KEY_LOCK_WALLPAPER_URI, "");
        mSubLock.setText(savedWp.length() > 0 ? "ảnh nền tùy chỉnh" : "ảnh nền mặc định");

        boolean showPct = mTheme.getBool(SettingsTheme.KEY_BATTERY_PERCENT, true);
        boolean noFastlane = mTheme.getBool(SettingsTheme.KEY_DISABLE_FASTLANE, false);
        mSubStatusBar.setText((showPct ? "hiện % pin" : "ẩn % pin")
                + (noFastlane ? " • tắt gần đây" : " • bật gần đây"));
    }

    private void animateToTab(int targetTab) {
        mCurrentTab = targetTab;
        if (mTabAnimator != null) {
            mTabAnimator.cancel();
        }
        float end = targetTab == TAB_APPS ? 1f : 0f;
        mTabAnimator = ValueAnimator.ofFloat(mTabProgress, end);
        mTabAnimator.setDuration(240);
        mTabAnimator.setInterpolator(new DecelerateInterpolator(2.2f));
        mTabAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                applyTabProgress(((Float) animation.getAnimatedValue()).floatValue());
            }
        });
        mTabAnimator.start();
    }

    private void applyTabProgress(float progress) {
        mTabProgress = Math.max(0f, Math.min(1f, progress));
        int w = mRoot.getWidth();
        if (w <= 0) {
            return;
        }
        // Iconic WP 8.1 Pivot header: second tab peeks cleanly at ~64% screen width when on Tab 0
        float systemWidth = mPivotSystem.getWidth() > 0 ? mPivotSystem.getWidth() : w * 0.62f;
        float peekOffset = Math.max(w * 0.62f, systemWidth);
        mPivotSystem.setTranslationX(-mTabProgress * peekOffset);
        mPivotApps.setTranslationX((1f - mTabProgress) * peekOffset);

        mPivotSystem.setTextColor(blendColor(0xFFFFFFFF, 0xFF555555, mTabProgress));
        mPivotApps.setTextColor(blendColor(0xFF555555, 0xFFFFFFFF, mTabProgress));

        mSystemScroll.setTranslationX(-mTabProgress * w);
        mAppsScroll.setTranslationX((1f - mTabProgress) * w);
        mAppsScroll.setVisibility(mTabProgress > 0.001f ? View.VISIBLE : View.INVISIBLE);
        mSystemScroll.setVisibility(mTabProgress < 0.999f ? View.VISIBLE : View.INVISIBLE);
    }

    private static int blendColor(int start, int end, float t) {
        int a = (int) (Color.alpha(start) + (Color.alpha(end) - Color.alpha(start)) * t);
        int r = (int) (Color.red(start) + (Color.red(end) - Color.red(start)) * t);
        int g = (int) (Color.green(start) + (Color.green(end) - Color.green(start)) * t);
        int b = (int) (Color.blue(start) + (Color.blue(end) - Color.blue(start)) * t);
        return Color.argb(a, r, g, b);
    }

    @Override
    public void onBackPressed() {
        if (mCurrentTab == TAB_APPS) {
            animateToTab(TAB_SYSTEM);
            return;
        }
        super.onBackPressed();
    }

    private int dp(float val) {
        return Math.round(val * mDensity);
    }

    private final class PivotRootLayout extends FrameLayout {
        PivotRootLayout(Context context) {
            super(context);
        }

        @Override
        public boolean onInterceptTouchEvent(MotionEvent ev) {
            switch (ev.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    mDownX = ev.getX();
                    mDownY = ev.getY();
                    mSwiping = false;
                    break;
                case MotionEvent.ACTION_MOVE:
                    float dx = ev.getX() - mDownX;
                    float dy = ev.getY() - mDownY;
                    if (Math.abs(dx) > mTouchSlop * 1.4f && Math.abs(dx) > Math.abs(dy) * 1.5f) {
                        if ((mCurrentTab == TAB_SYSTEM && dx < 0) || (mCurrentTab == TAB_APPS && dx > 0)) {
                            mSwiping = true;
                            return true;
                        }
                    }
                    break;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    mSwiping = false;
                    break;
            }
            return false;
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            if (!mSwiping) {
                return super.onTouchEvent(ev);
            }
            int w = getWidth();
            if (w <= 0) {
                return false;
            }
            float dx = ev.getX() - mDownX;
            if (ev.getActionMasked() == MotionEvent.ACTION_MOVE) {
                float base = (mCurrentTab == TAB_SYSTEM) ? 0f : 1f;
                applyTabProgress(base - (dx / (float) w));
                return true;
            } else if (ev.getActionMasked() == MotionEvent.ACTION_UP
                    || ev.getActionMasked() == MotionEvent.ACTION_CANCEL) {
                mSwiping = false;
                if (mTabProgress > 0.30f && mCurrentTab == TAB_SYSTEM) {
                    animateToTab(TAB_APPS);
                } else if (mTabProgress < 0.70f && mCurrentTab == TAB_APPS) {
                    animateToTab(TAB_SYSTEM);
                } else {
                    animateToTab(mCurrentTab);
                }
                return true;
            }
            return super.onTouchEvent(ev);
        }
    }
}
