package com.akhoa1410.wp81settings.ui;

import android.app.Activity;
import android.content.Intent;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.akhoa1410.wp81settings.R;
import com.akhoa1410.wp81settings.data.SettingsTheme;

/**
 * WP 8.1 "màn hình khóa":
 *  - Pick lockscreen wallpaper -> Settings.System["nokia_lockscreen_wallpaper_uri"]
 *  (Đồng hồ màn hình khóa tự đồng bộ theo font hệ thống WP 8.1 nguyên bản.)
 */
public final class LockscreenActivity extends Activity {
    private static final int REQ_LOCK_WALLPAPER = 201;

    private SettingsTheme mTheme;
    private float mDensity;
    private TextView mLockWpStatus;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        requestWindowFeature(Window.FEATURE_NO_TITLE);

        mTheme = new SettingsTheme(this);
        mDensity = getResources().getDisplayMetrics().density;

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
        title.setText("màn hình khóa");
        title.setTextSize(34f);
        title.setTypeface(mTheme.getFontLight());
        title.setTextColor(0xFFFFFFFF);
        title.setPadding(0, dp(2), 0, dp(18));
        col.addView(title);

        // Lockscreen wallpaper picker
        TextView wpLbl = new TextView(this);
        wpLbl.setText("ảnh nền màn hình khóa");
        wpLbl.setTextSize(14f);
        wpLbl.setTypeface(mTheme.getFontRegular());
        wpLbl.setTextColor(0xFF999999);
        wpLbl.setPadding(0, dp(8), 0, dp(10));
        col.addView(wpLbl);

        TextView pickBtn = new TextView(this);
        pickBtn.setText("chọn ảnh");
        pickBtn.setTextSize(17f);
        pickBtn.setTypeface(mTheme.getFontRegular());
        pickBtn.setTextColor(0xFFFFFFFF);
        pickBtn.setGravity(Gravity.CENTER);
        pickBtn.setPadding(dp(18), dp(10), dp(18), dp(10));
        GradientDrawable btnBorder = new GradientDrawable();
        btnBorder.setShape(GradientDrawable.RECTANGLE);
        btnBorder.setCornerRadius(0f);
        btnBorder.setColor(0xFF000000);
        btnBorder.setStroke(dp(2), 0xFFFFFFFF);
        pickBtn.setBackground(btnBorder);
        pickBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    Intent intent = new Intent(Intent.ACTION_GET_CONTENT);
                    intent.setType("image/*");
                    startActivityForResult(Intent.createChooser(intent, "chọn ảnh màn hình khóa"), REQ_LOCK_WALLPAPER);
                } catch (Throwable t) {
                    Toast.makeText(LockscreenActivity.this, R.string.toast_wallpaper_error, Toast.LENGTH_SHORT).show();
                }
            }
        });
        col.addView(pickBtn, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT));

        mLockWpStatus = new TextView(this);
        mLockWpStatus.setTextSize(12f);
        mLockWpStatus.setTextColor(0xFF888888);
        mLockWpStatus.setTypeface(mTheme.getFontRegular());
        mLockWpStatus.setPadding(0, dp(8), 0, 0);
        String savedUri = mTheme.getString(SettingsTheme.KEY_LOCK_WALLPAPER_URI, "");
        mLockWpStatus.setText(savedUri.length() > 0 ? savedUri : "mặc định hệ thống");
        col.addView(mLockWpStatus);

        TextView note = new TextView(this);
        note.setText("Đồng hồ màn hình khóa và Glance Screen sử dụng kiểu mặc định ổn định, tự đồng bộ theo font hệ thống WP 8.1.");
        note.setTextSize(13f);
        note.setTypeface(mTheme.getFontRegular());
        note.setTextColor(0xFF777777);
        note.setPadding(0, dp(22), 0, 0);
        col.addView(note);

        scroll.addView(col);
        setContentView(scroll);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_LOCK_WALLPAPER && resultCode == RESULT_OK && data != null && data.getData() != null) {
            Uri uri = data.getData();
            if (mTheme.putString(this, SettingsTheme.KEY_LOCK_WALLPAPER_URI, uri.toString())) {
                mLockWpStatus.setText(uri.toString());
                Toast.makeText(this, R.string.toast_lock_wallpaper_saved, Toast.LENGTH_SHORT).show();
            }
        }
    }

    private int dp(float val) {
        return Math.round(val * mDensity);
    }
}
