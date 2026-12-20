package com.akhoa1410.wp81settings.ui;

import android.app.Activity;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.akhoa1410.wp81settings.R;
import com.akhoa1410.wp81settings.data.SettingsTheme;
import com.akhoa1410.wp81settings.util.HardwareStatus;

/**
 * WP 8.1 "thông tin" screen:
 *  - Nokia X2 OS 2.5 Final | RM-1013 | akhoa1410
 *  - Expandable "thông tin khác" button showing detailed Android 4.3 / Build / Hardware info
 */
public final class AboutActivity extends Activity {
    private SettingsTheme mTheme;
    private float mDensity;
    private LinearLayout mMoreInfoPanel;
    private TextView mMoreInfoBtn;
    private boolean mExpanded = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        requestWindowFeature(Window.FEATURE_NO_TITLE);

        mTheme = new SettingsTheme(this);
        mDensity = getResources().getDisplayMetrics().density;
        int accent = mTheme.getAccentColor();

        ScrollView scroll = new ScrollView(this);
        scroll.setBackgroundColor(0xFF000000);
        scroll.setVerticalScrollBarEnabled(false);

        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(18), dp(20), dp(18), dp(40));

        TextView crumb = new TextView(this);
        crumb.setText("CÀI ĐẶT");
        crumb.setTextSize(13f);
        crumb.setTypeface(mTheme.getFontBold());
        crumb.setTextColor(0xFFFFFFFF);
        col.addView(crumb);

        TextView title = new TextView(this);
        title.setText("thông tin");
        title.setTextSize(34f);
        title.setTypeface(mTheme.getFontLight());
        title.setTextColor(0xFFFFFFFF);
        title.setPadding(0, dp(2), 0, dp(18));
        col.addView(title);

        TextView osName = new TextView(this);
        osName.setText("Nokia X2 OS 2.5 Final");
        osName.setTextSize(22f);
        osName.setTypeface(mTheme.getFontRegular());
        osName.setTextColor(accent);
        osName.setPadding(0, 0, 0, dp(16));
        col.addView(osName);

        addPair(col, "tên máy", "Nokia X2 Dual SIM");
        addPair(col, "kiểu máy", "RM-1013");
        addPair(col, "phần mềm", "Nokia X2 OS 2.5 Final");
        addPair(col, "nhà phát triển", "akhoa1410");
        addPair(col, "nền tảng", "Android " + Build.VERSION.RELEASE + " (API " + Build.VERSION.SDK_INT + ")");

        // WP 8.1 outlined rectangular "thông tin khác" button
        mMoreInfoBtn = new TextView(this);
        mMoreInfoBtn.setText(R.string.action_more_info);
        mMoreInfoBtn.setTextSize(17f);
        mMoreInfoBtn.setTypeface(mTheme.getFontRegular());
        mMoreInfoBtn.setTextColor(0xFFFFFFFF);
        mMoreInfoBtn.setGravity(Gravity.CENTER);
        mMoreInfoBtn.setPadding(dp(18), dp(10), dp(18), dp(10));
        GradientDrawable btnBorder = new GradientDrawable();
        btnBorder.setShape(GradientDrawable.RECTANGLE);
        btnBorder.setCornerRadius(0f);
        btnBorder.setColor(0xFF000000);
        btnBorder.setStroke(dp(2), 0xFFFFFFFF);
        mMoreInfoBtn.setBackground(btnBorder);

        LinearLayout.LayoutParams btnLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        btnLp.topMargin = dp(14);
        col.addView(mMoreInfoBtn, btnLp);

        // Expandable detailed hardware / build section
        mMoreInfoPanel = new LinearLayout(this);
        mMoreInfoPanel.setOrientation(LinearLayout.VERTICAL);
        mMoreInfoPanel.setVisibility(View.GONE);
        mMoreInfoPanel.setPadding(0, dp(18), 0, 0);

        addPair(mMoreInfoPanel, "số bản dựng", Build.DISPLAY);
        addPair(mMoreInfoPanel, "mã thiết bị", Build.MODEL + " (" + Build.DEVICE + ")");
        addPair(mMoreInfoPanel, "bộ nhớ khả dụng", HardwareStatus.getStorageSummary());
        addPair(mMoreInfoPanel, "phiên bản launcher", "WP81Launcher 1.0 (pure SDK)");
        addPair(mMoreInfoPanel, "phiên bản cài đặt", "WP81Settings 2.5-final (pure SDK)");
        addPair(mMoreInfoPanel, "bộ font", "NokiaPureS40LATN Lt / Rg");
        col.addView(mMoreInfoPanel);

        mMoreInfoBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                mExpanded = !mExpanded;
                mMoreInfoPanel.setVisibility(mExpanded ? View.VISIBLE : View.GONE);
                mMoreInfoBtn.setText(mExpanded ? R.string.action_less_info : R.string.action_more_info);
            }
        });

        scroll.addView(col);
        setContentView(scroll);
    }

    private void addPair(LinearLayout parent, String label, String value) {
        TextView tvLbl = new TextView(this);
        tvLbl.setText(label);
        tvLbl.setTextSize(13f);
        tvLbl.setTypeface(mTheme.getFontRegular());
        tvLbl.setTextColor(0xFF999999);
        parent.addView(tvLbl);

        TextView tvVal = new TextView(this);
        tvVal.setText(value);
        tvVal.setTextSize(19f);
        tvVal.setTypeface(mTheme.getFontRegular());
        tvVal.setTextColor(0xFFFFFFFF);
        tvVal.setPadding(0, dp(1), 0, dp(12));
        parent.addView(tvVal);
    }

    private int dp(float val) {
        return Math.round(val * mDensity);
    }
}
