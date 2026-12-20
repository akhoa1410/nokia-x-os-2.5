package com.akhoa1410.wp81launcher.data;

import android.content.ContentResolver;
import android.content.Context;
import android.database.ContentObserver;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;

import java.io.File;

/**
 * Manages Nokia Pure S40 WP 8.1 fonts and live Accent color from Settings.System.
 * Key: "nokia_wp81_accent_color" (default: #FF0078D7).
 */
public final class ThemeManager {
    public static final String ACCENT_SETTINGS_KEY = "nokia_wp81_accent_color";
    public static final String FASTLANE_DISABLE_KEY = "nokia_disable_fastlane";
    public static final int DEFAULT_ACCENT_COLOR = 0xFF0078D7;

    private static final String FONT_LIGHT_PATH = "/system/fonts/NokiaPureS40LATN_Lt.ttf";
    private static final String FONT_REGULAR_PATH = "/system/fonts/NokiaPureS40LATN_Rg.ttf";

    public interface AccentChangeListener {
        void onAccentChanged(int accentColor);
    }

    private final Context mContext;
    private final Typeface mFontLight;
    private final Typeface mFontRegular;
    private int mAccentColor;
    private boolean mFastlaneDisabled;
    private AccentChangeListener mListener;
    private ContentObserver mAccentObserver;

    public ThemeManager(Context context) {
        mContext = context.getApplicationContext();
        mFontLight = loadTypeface(FONT_LIGHT_PATH, Typeface.create("sans-serif-light", Typeface.NORMAL));
        mFontRegular = loadTypeface(FONT_REGULAR_PATH, Typeface.create("sans-serif", Typeface.NORMAL));
        mAccentColor = readAccentColor();
        mFastlaneDisabled = readFastlaneDisabled();
    }

    private static Typeface loadTypeface(String path, Typeface fallback) {
        try {
            File file = new File(path);
            if (file.exists() && file.canRead()) {
                return Typeface.createFromFile(file);
            }
        } catch (Throwable ignored) {
            // Gracefully fall back on non-Nokia devices or emulators
        }
        return fallback != null ? fallback : Typeface.DEFAULT;
    }

    public Typeface getFontLight() {
        return mFontLight;
    }

    public Typeface getFontRegular() {
        return mFontRegular;
    }

    public int getAccentColor() {
        return mAccentColor;
    }

    public boolean isFastlaneDisabled() {
        return mFastlaneDisabled;
    }

    public boolean readFastlaneDisabled() {
        try {
            return Settings.System.getInt(mContext.getContentResolver(), FASTLANE_DISABLE_KEY, 0) != 0;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /**
     * Translucent tile fill (~86% opacity) so Parallax Wallpaper subtly shines through,
     * faithfully matching WP 8.1 translucent tiles.
     */
    public int getTileFillColor() {
        return getTileFillColor(0xDA);
    }

    public int getTileFillColor(int alpha) {
        int r = Color.red(mAccentColor);
        int g = Color.green(mAccentColor);
        int b = Color.blue(mAccentColor);
        return Color.argb(alpha, r, g, b);
    }

    public int readAccentColor() {
        ContentResolver cr = mContext.getContentResolver();
        try {
            // Primary format: integer ARGB stored in Settings.System
            int val = Settings.System.getInt(cr, ACCENT_SETTINGS_KEY);
            if ((val & 0xFF000000) == 0) {
                // If caller wrote 0xRRGGBB without alpha, force opaque alpha
                val |= 0xFF000000;
            }
            return val;
        } catch (Settings.SettingNotFoundException notFound) {
            // Try string hex format (e.g. "#FF0078D7" or "#0078D7")
            try {
                String str = Settings.System.getString(cr, ACCENT_SETTINGS_KEY);
                if (str != null && str.length() > 0) {
                    int parsed = Color.parseColor(str.trim());
                    return parsed | 0xFF000000;
                }
            } catch (Throwable ignored) {
            }
        } catch (Throwable ignored) {
            // Fallback to parsing string if stored as non-int
            try {
                String str = Settings.System.getString(cr, ACCENT_SETTINGS_KEY);
                if (str != null && str.length() > 0) {
                    int parsed = Color.parseColor(str.trim());
                    return parsed | 0xFF000000;
                }
            } catch (Throwable ignored2) {
            }
        }
        return DEFAULT_ACCENT_COLOR;
    }

    public boolean refreshAccent() {
        mFastlaneDisabled = readFastlaneDisabled();
        int latest = readAccentColor();
        if (latest != mAccentColor) {
            mAccentColor = latest;
            if (mListener != null) {
                mListener.onAccentChanged(mAccentColor);
            }
            return true;
        }
        return false;
    }

    public void startObserving(AccentChangeListener listener) {
        mListener = listener;
        if (mAccentObserver != null) {
            return;
        }
        Uri accentUri = Settings.System.getUriFor(ACCENT_SETTINGS_KEY);
        Uri fastlaneUri = Settings.System.getUriFor(FASTLANE_DISABLE_KEY);
        mAccentObserver = new ContentObserver(new Handler(Looper.getMainLooper())) {
            @Override
            public void onChange(boolean selfChange) {
                refreshAccent();
            }
        };
        try {
            if (accentUri != null) {
                mContext.getContentResolver().registerContentObserver(accentUri, false, mAccentObserver);
            }
            if (fastlaneUri != null) {
                mContext.getContentResolver().registerContentObserver(fastlaneUri, false, mAccentObserver);
            }
        } catch (Throwable ignored) {
        }
    }

    public void stopObserving() {
        if (mAccentObserver != null) {
            try {
                mContext.getContentResolver().unregisterContentObserver(mAccentObserver);
            } catch (Throwable ignored) {
            }
            mAccentObserver = null;
        }
        mListener = null;
    }
}
