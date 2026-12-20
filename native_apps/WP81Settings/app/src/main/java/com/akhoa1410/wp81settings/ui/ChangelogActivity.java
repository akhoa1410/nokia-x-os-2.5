package com.akhoa1410.wp81settings.ui;

import android.app.Activity;
import android.os.Bundle;
import android.view.Window;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.akhoa1410.wp81settings.data.SettingsTheme;

/**
 * WP 8.1 scrollable "nhật ký thay đổi" for Nokia X2 OS 2.5 Final.
 */
public final class ChangelogActivity extends Activity {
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
        col.setPadding(dp(18), dp(20), dp(18), dp(40));

        TextView crumb = new TextView(this);
        crumb.setText("CÀI ĐẶT");
        crumb.setTextSize(13f);
        crumb.setTypeface(mTheme.getFontBold());
        crumb.setTextColor(0xFFFFFFFF);
        col.addView(crumb);

        TextView title = new TextView(this);
        title.setText("nhật ký thay đổi");
        title.setTextSize(34f);
        title.setTypeface(mTheme.getFontLight());
        title.setTextColor(0xFFFFFFFF);
        title.setPadding(0, dp(2), 0, dp(20));
        col.addView(title);

        addReleaseBlock(col, accent, "2.5 Final", "bản phát hành chính thức · RM-1013 · akhoa1410", new String[]{
                "• Hoàn thiện đồng hồ Màn hình khóa nhanh (Glance Screen): bố cục dọc 104dp thoáng rõ, không mất phút, chuẩn 12h/24h (HH/h + mm).",
                "• Đồng bộ định dạng ngày số thuần dd/MM/yyyy trên cả Màn hình khóa (Keyguard) và Glance Screen.",
                "• Icon Pin Màn hình khóa cân đối (+25%, fitCenter) kèm icon Wi-Fi WP 8.1 kế bên.",
                "• Nới rộng cân bằng 2 cột sóng SIM 1/SIM 2 (vạch 3px / khe 3px, chung Y_BOTTOM=21 với Wi-Fi & Pin, tách rõ × và số 1/2).",
                "• Action Center WP 8.1 nền đen #000000 với 5 ô Quick Actions phẳng (Wi-Fi, Bluetooth, Dữ liệu, Xoay màn hình, Im lặng), thanh độ sáng mượt có dấu tích Tự động và thanh 'tất cả cài đặt' / 'xóa tất cả'.",
                "• Hoàn thiện bộ 4 âm thanh hệ thống WP 8.1 (Khóa, Mở khóa, Cắm sạc, Pin yếu) và âm thanh cắm sạc USB/AC trong PowerUI (tôn trọng chế độ Rung/Im lặng).",
                "• Chốt nhận diện toàn hệ thống lên Nokia X2 OS 2.5 Final."
        });

        addReleaseBlock(col, accent, "giao diện & launcher", "WP81Launcher & App List", new String[]{
                "• Lưới Start 4 cột với 3 cỡ Tile (1×1, 2×2, 4×2), Live Folder ghép khít 0px bung tại chỗ và kéo-thả ra màn hình chính.",
                "• Parallax Wallpaper 0.4×, hiệu ứng 3D Camera Tilt & Turnstile/Zoom mượt trên Android 4.3 (API 18).",
                "• App List nền đen tuyền #000000, thanh tìm kiếm phẳng 0dp hỗ trợ tiếng Việt không dấu, lưới Jump List 3D (4×7) và menu nhấn giữ phẳng.",
                "• Cụm 2 nút tròn viền trắng mảnh (→ App List và Đa nhiệm) trong Footer cuộn không che Tile cuối; tùy chọn tắt Fastlane."
        });

        addReleaseBlock(col, accent, "cài đặt & hệ thống", "WP81Settings & tối ưu 1 GB RAM", new String[]{
                "• WP81Settings giao diện Pivot 'hệ thống' ↔ 'ứng dụng' với bảng 20 màu Accent động và công tắc WP81ToggleSwitch.",
                "• Công tắc hiển thị phần trăm pin tức thì (nokia_show_battery_percent), tùy chọn kiểu đồng hồ màn hình khóa và ngày đầy đủ.",
                "• Bộ font WP 8.1 Static TrueType đủ dấu tiếng Việt (an toàn libskia.so), phẳng hóa hộp thoại #171717 và thanh tiến trình ngang mảnh 3dp.",
                "• Đa nhiệm vuốt dọc nhạy (25%), nút Xóa tất cả báo RAM đã giải phóng; tinh chỉnh hoạt ảnh 150–180ms và Dalvik VM cho Snapdragon 200 (RAM 1 GB)."
        });

        scroll.addView(col);
        setContentView(scroll);
    }

    private void addReleaseBlock(LinearLayout parent, int accent, String version,
                                 String subtitle, String[] bullets) {
        TextView tvVer = new TextView(this);
        tvVer.setText(version);
        tvVer.setTextSize(26f);
        tvVer.setTypeface(mTheme.getFontLight());
        tvVer.setTextColor(accent);
        parent.addView(tvVer);

        TextView tvSub = new TextView(this);
        tvSub.setText(subtitle);
        tvSub.setTextSize(13f);
        tvSub.setTypeface(mTheme.getFontBold());
        tvSub.setTextColor(0xFFCCCCCC);
        tvSub.setPadding(0, dp(2), 0, dp(8));
        parent.addView(tvSub);

        for (int i = 0; i < bullets.length; i++) {
            TextView tvItem = new TextView(this);
            tvItem.setText(bullets[i]);
            tvItem.setTextSize(15f);
            tvItem.setTypeface(mTheme.getFontRegular());
            tvItem.setTextColor(0xFFD8D8D8);
            tvItem.setLineSpacing(dp(3), 1.0f);
            tvItem.setPadding(0, 0, 0, dp(6));
            parent.addView(tvItem);
        }

        // Bottom spacing between releases
        android.view.View spacer = new android.view.View(this);
        parent.addView(spacer, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(18)));
    }

    private int dp(float val) {
        return Math.round(val * mDensity);
    }
}
