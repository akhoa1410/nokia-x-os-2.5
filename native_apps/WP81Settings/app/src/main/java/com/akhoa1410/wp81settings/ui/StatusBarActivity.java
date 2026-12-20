package com.akhoa1410.wp81settings.ui;

import android.app.Activity;
import android.os.Bundle;
import android.view.Window;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.akhoa1410.wp81settings.data.SettingsTheme;

/**
 * WP 8.1 "thanh trạng thái & pin":
 *  - Toggle: Hiển thị phần trăm pin (Settings.System["nokia_show_battery_percent"])
 *  - Toggle: Tắt tab Gần đây (Settings.System["nokia_disable_fastlane"])
 */
public final class StatusBarActivity extends Activity {
    private SettingsTheme mTheme;
    private float mDensity;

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
        col.setPadding(dp(18), dp(20), dp(18), dp(36));

        TextView crumb = new TextView(this);
        crumb.setText("CÀI ĐẶT");
        crumb.setTextSize(13f);
        crumb.setTypeface(mTheme.getFontBold());
        crumb.setTextColor(0xFFFFFFFF);
        col.addView(crumb);

        TextView title = new TextView(this);
        title.setText("thanh trạng thái & pin");
        title.setTextSize(32f);
        title.setTypeface(mTheme.getFontLight());
        title.setTextColor(0xFFFFFFFF);
        title.setPadding(0, dp(2), 0, dp(24));
        col.addView(title);

        // Toggle 1: Battery percentage
        addToggleSection(col,
                "Hiển thị phần trăm pin",
                "hiển thị con số % pin ngay cạnh biểu tượng pin trên thanh trạng thái",
                SettingsTheme.KEY_BATTERY_PERCENT,
                true,
                accent);

        // Toggle 2: Disable Fastlane / Recents tab
        addToggleSection(col,
                "Tắt tab Gần đây",
                "tắt Fastlane / tab Gần đây thừa thãi khi dùng màn hình chính WP 8.1",
                SettingsTheme.KEY_DISABLE_FASTLANE,
                false,
                accent);

        scroll.addView(col);
        setContentView(scroll);
    }

    private void addToggleSection(LinearLayout parent, String label, String desc,
                                  final String settingsKey, boolean defaultVal, int accent) {
        TextView tvLabel = new TextView(this);
        tvLabel.setText(label);
        tvLabel.setTextSize(20f);
        tvLabel.setTypeface(mTheme.getFontRegular());
        tvLabel.setTextColor(0xFFFFFFFF);
        parent.addView(tvLabel);

        TextView tvDesc = new TextView(this);
        tvDesc.setText(desc);
        tvDesc.setTextSize(13f);
        tvDesc.setTypeface(mTheme.getFontRegular());
        tvDesc.setTextColor(0xFF999999);
        tvDesc.setPadding(0, dp(3), 0, dp(10));
        parent.addView(tvDesc);

        WP81ToggleSwitch toggle = new WP81ToggleSwitch(this, mTheme.getFontRegular());
        toggle.setAccentColor(accent);
        toggle.setChecked(mTheme.getBool(settingsKey, defaultVal), false);
        toggle.setOnCheckedChangeListener(new WP81ToggleSwitch.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(WP81ToggleSwitch view, boolean isChecked) {
                mTheme.putInt(StatusBarActivity.this, settingsKey, isChecked ? 1 : 0);
            }
        });
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = dp(28);
        parent.addView(toggle, lp);
    }

    private int dp(float val) {
        return Math.round(val * mDensity);
    }
}
