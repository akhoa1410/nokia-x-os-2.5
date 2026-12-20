package com.akhoa1410.wp81settings.ui;

import android.app.Activity;
import android.app.WallpaperManager;
import android.content.Intent;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.akhoa1410.wp81settings.R;
import com.akhoa1410.wp81settings.data.SettingsTheme;
import com.akhoa1410.wp81settings.data.WpAccentPalette;

import java.io.InputStream;

/**
 * WP 8.1 "màn hình bắt đầu + chủ đề":
 *  - 20 authentic Accent color squares writing to Settings.System["nokia_wp81_accent_color"]
 *  - Start Screen Parallax wallpaper picker (WallpaperManager.setStream + fallback chooser)
 */
public final class ThemeActivity extends Activity {
    private static final int REQ_PICK_WALLPAPER = 101;

    private SettingsTheme mTheme;
    private float mDensity;
    private int mSelectedColor;
    private TextView mCurrentColorLabel;
    private FrameLayout[] mSwatches;
    private View[] mSelectionFrames;
    private TextView mWallpaperBtn;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        requestWindowFeature(Window.FEATURE_NO_TITLE);

        mTheme = new SettingsTheme(this);
        mDensity = getResources().getDisplayMetrics().density;
        mSelectedColor = mTheme.getAccentColor();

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
        title.setText("bắt đầu + chủ đề");
        title.setTextSize(34f);
        title.setTypeface(mTheme.getFontLight());
        title.setTextColor(0xFFFFFFFF);
        title.setPadding(0, dp(2), 0, dp(18));
        col.addView(title);

        TextView accentLbl = new TextView(this);
        accentLbl.setText("màu nhấn");
        accentLbl.setTextSize(14f);
        accentLbl.setTypeface(mTheme.getFontRegular());
        accentLbl.setTextColor(0xFF999999);
        col.addView(accentLbl);

        mCurrentColorLabel = new TextView(this);
        mCurrentColorLabel.setText(WpAccentPalette.getNameForColor(mSelectedColor));
        mCurrentColorLabel.setTextSize(22f);
        mCurrentColorLabel.setTypeface(mTheme.getFontRegular());
        mCurrentColorLabel.setTextColor(mSelectedColor);
        mCurrentColorLabel.setPadding(0, dp(2), 0, dp(14));
        col.addView(mCurrentColorLabel);

        // 20 WP 8.1 Accent color squares (4 columns x 5 rows, 0dp corners)
        int total = WpAccentPalette.COLORS.length;
        mSwatches = new FrameLayout[total];
        mSelectionFrames = new View[total];
        int gap = dp(8);
        int swatchH = dp(58);
        for (int r = 0; r < 5; r++) {
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, swatchH);
            if (r > 0) {
                rowLp.topMargin = gap;
            }
            for (int c = 0; c < 4; c++) {
                final int idx = r * 4 + c;
                final WpAccentPalette.Entry entry = WpAccentPalette.COLORS[idx];

                FrameLayout cell = new FrameLayout(this);
                cell.setBackgroundColor(entry.color);
                LinearLayout.LayoutParams cellLp = new LinearLayout.LayoutParams(0, swatchH, 1f);
                if (c > 0) {
                    cellLp.leftMargin = gap;
                }

                View ring = new View(this);
                GradientDrawable gd = new GradientDrawable();
                gd.setShape(GradientDrawable.RECTANGLE);
                gd.setCornerRadius(0f);
                gd.setColor(0x00000000);
                gd.setStroke(dp(3), 0xFFFFFFFF);
                ring.setBackground(gd);
                ring.setVisibility(entry.color == (mSelectedColor | 0xFF000000) ? View.VISIBLE : View.INVISIBLE);
                cell.addView(ring, new FrameLayout.LayoutParams(
                        FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));

                cell.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        applySelectedAccent(entry.color);
                    }
                });

                mSwatches[idx] = cell;
                mSelectionFrames[idx] = ring;
                row.addView(cell, cellLp);
            }
            col.addView(row, rowLp);
        }

        // Start Screen Parallax wallpaper section
        TextView wpLbl = new TextView(this);
        wpLbl.setText("hình nền parallax màn hình bắt đầu");
        wpLbl.setTextSize(14f);
        wpLbl.setTypeface(mTheme.getFontRegular());
        wpLbl.setTextColor(0xFF999999);
        wpLbl.setPadding(0, dp(28), 0, dp(10));
        col.addView(wpLbl);

        mWallpaperBtn = new TextView(this);
        mWallpaperBtn.setText("chọn ảnh");
        mWallpaperBtn.setTextSize(17f);
        mWallpaperBtn.setTypeface(mTheme.getFontRegular());
        mWallpaperBtn.setTextColor(0xFFFFFFFF);
        mWallpaperBtn.setGravity(Gravity.CENTER);
        mWallpaperBtn.setPadding(dp(18), dp(10), dp(18), dp(10));
        GradientDrawable btnBorder = new GradientDrawable();
        btnBorder.setShape(GradientDrawable.RECTANGLE);
        btnBorder.setCornerRadius(0f);
        btnBorder.setColor(0xFF000000);
        btnBorder.setStroke(dp(2), 0xFFFFFFFF);
        mWallpaperBtn.setBackground(btnBorder);
        mWallpaperBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                pickParallaxWallpaper();
            }
        });
        col.addView(mWallpaperBtn, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT));

        scroll.addView(col);
        setContentView(scroll);
    }

    private void applySelectedAccent(int color) {
        mSelectedColor = color | 0xFF000000;
        mTheme.setAccentColor(this, mSelectedColor);
        mCurrentColorLabel.setText(WpAccentPalette.getNameForColor(mSelectedColor));
        mCurrentColorLabel.setTextColor(mSelectedColor);
        for (int i = 0; i < WpAccentPalette.COLORS.length; i++) {
            boolean selected = (WpAccentPalette.COLORS[i].color == mSelectedColor);
            mSelectionFrames[i].setVisibility(selected ? View.VISIBLE : View.INVISIBLE);
        }
    }

    private void pickParallaxWallpaper() {
        try {
            Intent pick = new Intent(Intent.ACTION_GET_CONTENT);
            pick.setType("image/*");
            startActivityForResult(Intent.createChooser(pick, "chọn ảnh nền"), REQ_PICK_WALLPAPER);
        } catch (Throwable ignored) {
            try {
                startActivity(new Intent(Intent.ACTION_SET_WALLPAPER));
            } catch (Throwable t) {
                Toast.makeText(this, R.string.toast_wallpaper_error, Toast.LENGTH_SHORT).show();
            }
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_PICK_WALLPAPER && resultCode == RESULT_OK && data != null && data.getData() != null) {
            final Uri uri = data.getData();
            new Thread(new Runnable() {
                @Override
                public void run() {
                    InputStream is = null;
                    boolean ok = false;
                    try {
                        is = getContentResolver().openInputStream(uri);
                        if (is != null) {
                            WallpaperManager.getInstance(ThemeActivity.this).setStream(is);
                            ok = true;
                        }
                    } catch (Throwable ignored) {
                    } finally {
                        if (is != null) {
                            try {
                                is.close();
                            } catch (Throwable ignored) {
                            }
                        }
                    }
                    final boolean success = ok;
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            Toast.makeText(ThemeActivity.this,
                                    success ? R.string.toast_wallpaper_updated : R.string.toast_wallpaper_error,
                                    Toast.LENGTH_SHORT).show();
                        }
                    });
                }
            }).start();
        }
    }

    private int dp(float val) {
        return Math.round(val * mDensity);
    }
}
