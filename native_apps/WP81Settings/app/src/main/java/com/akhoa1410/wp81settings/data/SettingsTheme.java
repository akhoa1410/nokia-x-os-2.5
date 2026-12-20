package com.akhoa1410.wp81settings.data;

import android.content.ContentResolver;
import android.content.Context;
import android.database.ContentObserver;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.widget.Toast;

import com.akhoa1410.wp81settings.R;

import java.io.File;

/**
 * Shared Nokia Pure S40 fonts and Settings.System persistence for all Nokia X2 OS 2.5 Final keys.
 */
public final class SettingsTheme {
    public static final String KEY_ACCENT_COLOR = "nokia_wp81_accent_color";
    public static final String KEY_BATTERY_PERCENT = "nokia_show_battery_percent";
    public static final String KEY_DISABLE_FASTLANE = "nokia_disable_fastlane";
    public static final String KEY_LOCK_WALLPAPER_URI = "nokia_lockscreen_wallpaper_uri";

    public static final int DEFAULT_ACCENT = 0xFF0078D7;

    private static final String FONT_LIGHT_PATH = "/system/fonts/NokiaPureS40LATN_Lt.ttf";
    private static final String FONT_REGULAR_PATH = "/system/fonts/NokiaPureS40LATN_Rg.ttf";
    private static final String FONT_BOLD_PATH = "/system/fonts/NokiaPureS40LATN_Bd.ttf";

    public interface AccentObserver {
        void onAccentChanged(int color);
    }

    private final Context mContext;
    private final Typeface mFontLight;
    private final Typeface mFontRegular;
    private final Typeface mFontBold;
    private ContentObserver mObserver;
    private AccentObserver mListener;

    public SettingsTheme(Context context) {
        mContext = context.getApplicationContext();
        mFontLight = loadTypeface(FONT_LIGHT_PATH, Typeface.create("sans-serif-light", Typeface.NORMAL));
        mFontRegular = loadTypeface(FONT_REGULAR_PATH, Typeface.create("sans-serif", Typeface.NORMAL));
        mFontBold = loadTypeface(FONT_BOLD_PATH, Typeface.create(mFontRegular, Typeface.BOLD));
    }

    private static Typeface loadTypeface(String path, Typeface fallback) {
        try {
            File file = new File(path);
            if (file.exists() && file.canRead()) {
                return Typeface.createFromFile(file);
            }
        } catch (Throwable ignored) {
        }
        return fallback != null ? fallback : Typeface.DEFAULT;
    }

    public Typeface getFontLight() {
        return mFontLight;
    }

    public Typeface getFontRegular() {
        return mFontRegular;
    }

    public Typeface getFontBold() {
        return mFontBold;
    }

    public int getAccentColor() {
        ContentResolver cr = mContext.getContentResolver();
        try {
            int val = Settings.System.getInt(cr, KEY_ACCENT_COLOR);
            return val | 0xFF000000;
        } catch (Throwable ignored) {
            try {
                String raw = Settings.System.getString(cr, KEY_ACCENT_COLOR);
                if (raw != null && raw.length() > 0) {
                    return Color.parseColor(raw.trim()) | 0xFF000000;
                }
            } catch (Throwable ignored2) {
            }
        }
        return DEFAULT_ACCENT;
    }

    public boolean setAccentColor(Context uiContext, int color) {
        return putInt(uiContext, KEY_ACCENT_COLOR, color | 0xFF000000);
    }

    public boolean getBool(String key, boolean defaultValue) {
        try {
            return Settings.System.getInt(mContext.getContentResolver(), key, defaultValue ? 1 : 0) != 0;
        } catch (Throwable ignored) {
            return defaultValue;
        }
    }

    public int getInt(String key, int defaultValue) {
        try {
            return Settings.System.getInt(mContext.getContentResolver(), key, defaultValue);
        } catch (Throwable ignored) {
            return defaultValue;
        }
    }

    public String getString(String key, String defaultValue) {
        try {
            String val = Settings.System.getString(mContext.getContentResolver(), key);
            return val != null ? val : defaultValue;
        } catch (Throwable ignored) {
            return defaultValue;
        }
    }

    public boolean putInt(Context uiContext, String key, int value) {
        try {
            return Settings.System.putInt(mContext.getContentResolver(), key, value);
        } catch (Throwable t) {
            Toast.makeText(uiContext, R.string.toast_write_error, Toast.LENGTH_SHORT).show();
            return false;
        }
    }

    public boolean putString(Context uiContext, String key, String value) {
        try {
            return Settings.System.putString(mContext.getContentResolver(), key, value);
        } catch (Throwable t) {
            Toast.makeText(uiContext, R.string.toast_write_error, Toast.LENGTH_SHORT).show();
            return false;
        }
    }

    public void observeAccent(AccentObserver listener) {
        mListener = listener;
        if (mObserver != null) {
            return;
        }
        Uri uri = Settings.System.getUriFor(KEY_ACCENT_COLOR);
        if (uri == null) {
            return;
        }
        mObserver = new ContentObserver(new Handler(Looper.getMainLooper())) {
            @Override
            public void onChange(boolean selfChange) {
                if (mListener != null) {
                    mListener.onAccentChanged(getAccentColor());
                }
            }
        };
        try {
            mContext.getContentResolver().registerContentObserver(uri, false, mObserver);
        } catch (Throwable ignored) {
        }
    }

    public void stopObserving() {
        if (mObserver != null) {
            try {
                mContext.getContentResolver().unregisterContentObserver(mObserver);
            } catch (Throwable ignored) {
            }
            mObserver = null;
        }
        mListener = null;
    }
}
