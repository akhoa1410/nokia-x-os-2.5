package com.akhoa1410.wp81settings.util;

import android.bluetooth.BluetoothAdapter;
import android.content.Context;
import android.content.Intent;
import android.media.AudioManager;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Environment;
import android.os.StatFs;
import android.provider.Settings;
import android.widget.Toast;

/**
 * Reads real live Android 4.3 hardware status strings & launches native Settings Intents safely.
 */
public final class HardwareStatus {
    private HardwareStatus() {
    }

    public static String getWifiSubtitle(Context context) {
        try {
            WifiManager wm = (WifiManager) context.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
            if (wm == null || !wm.isWifiEnabled()) {
                return "đã tắt";
            }
            WifiInfo info = wm.getConnectionInfo();
            if (info != null && info.getSSID() != null) {
                String ssid = info.getSSID().replace("\"", "");
                if (ssid.length() > 0 && !"<unknown ssid>".equalsIgnoreCase(ssid)) {
                    return "đã kết nối • " + ssid;
                }
            }
            return "đã bật";
        } catch (Throwable ignored) {
            return "chạm để thiết lập";
        }
    }

    public static String getBluetoothSubtitle() {
        try {
            BluetoothAdapter adapter = BluetoothAdapter.getDefaultAdapter();
            if (adapter == null) {
                return "không hỗ trợ";
            }
            return adapter.isEnabled() ? "đã bật" : "đã tắt";
        } catch (Throwable ignored) {
            return "đã tắt";
        }
    }

    public static String getAirplaneSubtitle(Context context) {
        try {
            int on = Settings.Global.getInt(context.getContentResolver(), Settings.Global.AIRPLANE_MODE_ON, 0);
            return on != 0 ? "đã bật" : "đã tắt";
        } catch (Throwable ignored) {
            return "đã tắt";
        }
    }

    public static String getSoundSubtitle(Context context) {
        try {
            AudioManager am = (AudioManager) context.getSystemService(Context.AUDIO_SERVICE);
            if (am == null) {
                return "chuông & rung";
            }
            int mode = am.getRingerMode();
            if (mode == AudioManager.RINGER_MODE_SILENT) {
                return "im lặng";
            } else if (mode == AudioManager.RINGER_MODE_VIBRATE) {
                return "rung";
            }
            return "chuông bình thường";
        } catch (Throwable ignored) {
            return "chuông & rung";
        }
    }

    @SuppressWarnings("deprecation")
    public static String getStorageSummary() {
        try {
            StatFs stat = new StatFs(Environment.getDataDirectory().getPath());
            long blockSize = stat.getBlockSize();
            long availMb = (stat.getAvailableBlocks() * blockSize) / (1024L * 1024L);
            long totalMb = (stat.getBlockCount() * blockSize) / (1024L * 1024L);
            return availMb + " MB trống / " + totalMb + " MB";
        } catch (Throwable ignored) {
            return "bộ nhớ trong";
        }
    }

    public static void openSystemSettings(Context context, String action, String fallbackAction) {
        try {
            Intent intent = new Intent(action);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(intent);
            return;
        } catch (Throwable ignored) {
        }
        if (fallbackAction != null) {
            try {
                Intent fallback = new Intent(fallbackAction);
                fallback.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                context.startActivity(fallback);
                return;
            } catch (Throwable ignored) {
            }
        }
        try {
            Intent root = new Intent(Settings.ACTION_SETTINGS);
            root.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(root);
        } catch (Throwable ignored) {
            Toast.makeText(context, "Không tìm thấy màn hình cài đặt", Toast.LENGTH_SHORT).show();
        }
    }
}
