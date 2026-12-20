package com.akhoa1410.wp81launcher.data;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.LruCache;

import com.akhoa1410.wp81launcher.R;
import com.akhoa1410.wp81launcher.model.AppInfo;

import java.util.HashMap;
import java.util.Map;

/**
 * Windows Phone 8.1 flat white Metro Icon Pack (API 18 pure SDK).
 *
 * Maps every Nokia X2 / Android 4.3 system app (by activityName, packageName, and label keywords)
 * to crisp 144x144 RGBA flat white ic_wp81_* resources. Any unmapped third-party/secondary app is
 * automatically converted to a clean flat white silhouette (or crisp 4-square Metro fallback if
 * opaque full-bleed) so colorful Android icons never leak into Start Screen, Live Folders, or App List.
 */
public final class MetroIconPack {
    private static final int ICON_PX = 144;

    private static final Map<String, Integer> EXACT_PACKAGE_MAP = new HashMap<String, Integer>();

    static {
        // Core WP 8.1 / Nokia X2 system apps from logs/u3_polish_audit.txt Section 1
        EXACT_PACKAGE_MAP.put("com.android.dialer", R.drawable.ic_wp81_phone);
        EXACT_PACKAGE_MAP.put("com.android.phone", R.drawable.ic_wp81_phone);
        EXACT_PACKAGE_MAP.put("com.android.mms", R.drawable.ic_wp81_messaging);
        EXACT_PACKAGE_MAP.put("com.android.contacts", R.drawable.ic_wp81_people);
        EXACT_PACKAGE_MAP.put("com.qrd.simcontacts", R.drawable.ic_wp81_sim_contacts);
        EXACT_PACKAGE_MAP.put("com.android.gallery3d", R.drawable.ic_wp81_photos);
        EXACT_PACKAGE_MAP.put("com.nokia.filtershow", R.drawable.ic_wp81_photo_editor);
        EXACT_PACKAGE_MAP.put("com.android.music", R.drawable.ic_wp81_music);
        EXACT_PACKAGE_MAP.put("com.android.musicfx", R.drawable.ic_wp81_music);
        EXACT_PACKAGE_MAP.put("com.caf.fmradio", R.drawable.ic_wp81_fm_radio);
        EXACT_PACKAGE_MAP.put("com.codeaurora.fmrecording", R.drawable.ic_wp81_fm_radio);
        EXACT_PACKAGE_MAP.put("com.android.settings", R.drawable.ic_wp81_android_settings);
        EXACT_PACKAGE_MAP.put("com.akhoa1410.wp81settings", R.drawable.ic_wp81_settings);
        EXACT_PACKAGE_MAP.put("com.nokia.alarmclock", R.drawable.ic_wp81_clock);
        EXACT_PACKAGE_MAP.put("com.android.calculator2", R.drawable.ic_wp81_calculator);
        EXACT_PACKAGE_MAP.put("com.android.calendar", R.drawable.ic_wp81_calendar);
        EXACT_PACKAGE_MAP.put("com.android.email", R.drawable.ic_wp81_email);
        EXACT_PACKAGE_MAP.put("com.android.exchange", R.drawable.ic_wp81_email);
        EXACT_PACKAGE_MAP.put("com.android.browser", R.drawable.ic_wp81_browser);
        EXACT_PACKAGE_MAP.put("com.nokia.maps", R.drawable.ic_wp81_maps);
        EXACT_PACKAGE_MAP.put("com.here.android.geocodeprovider", R.drawable.ic_wp81_maps);
        EXACT_PACKAGE_MAP.put("com.nokia.odnp.service", R.drawable.ic_wp81_maps);
        EXACT_PACKAGE_MAP.put("com.nokia.nstore", R.drawable.ic_wp81_store);
        EXACT_PACKAGE_MAP.put("com.android.packageinstaller", R.drawable.ic_wp81_store);
        EXACT_PACKAGE_MAP.put("com.android.soundrecorder", R.drawable.ic_wp81_recorder);
        EXACT_PACKAGE_MAP.put("com.android.providers.downloads.ui", R.drawable.ic_wp81_downloads);
        EXACT_PACKAGE_MAP.put("com.android.providers.downloads", R.drawable.ic_wp81_downloads);
        EXACT_PACKAGE_MAP.put("com.android.stk", R.drawable.ic_wp81_stk);

        // Additional Nokia X2 system packages in Section 1
        EXACT_PACKAGE_MAP.put("com.nokia.care", R.drawable.ic_wp81_care);
        EXACT_PACKAGE_MAP.put("com.nokia.bkrs", R.drawable.ic_wp81_backup);
        EXACT_PACKAGE_MAP.put("com.nokia.dtv", R.drawable.ic_wp81_tv);
        EXACT_PACKAGE_MAP.put("com.android.quicksearchbox", R.drawable.ic_wp81_search);
        EXACT_PACKAGE_MAP.put("com.symphonyteleca.update", R.drawable.ic_wp81_update);
        EXACT_PACKAGE_MAP.put("com.android.bluetooth", R.drawable.ic_wp81_bluetooth);
        EXACT_PACKAGE_MAP.put("org.codeaurora.bluetooth", R.drawable.ic_wp81_bluetooth);
        EXACT_PACKAGE_MAP.put("com.nokia.account", R.drawable.ic_wp81_account);
        EXACT_PACKAGE_MAP.put("com.nokia.inputmethod.nokiaime", R.drawable.ic_wp81_keyboard);
        EXACT_PACKAGE_MAP.put("com.android.cellbroadcastreceiver", R.drawable.ic_wp81_broadcast);
        EXACT_PACKAGE_MAP.put("com.qualcomm.CellBCSetting", R.drawable.ic_wp81_broadcast);
        EXACT_PACKAGE_MAP.put("com.nokia.feedbacktonokia", R.drawable.ic_wp81_feedback);
        EXACT_PACKAGE_MAP.put("com.nokia.smartmodeeditor", R.drawable.ic_wp81_modes);
        EXACT_PACKAGE_MAP.put("com.android.wallpaper.livepicker", R.drawable.ic_wp81_wallpaper);
        EXACT_PACKAGE_MAP.put("com.android.dreams.basic", R.drawable.ic_wp81_wallpaper);
        EXACT_PACKAGE_MAP.put("com.android.dreams.phototable", R.drawable.ic_wp81_wallpaper);
        EXACT_PACKAGE_MAP.put("com.nokia.syncservice", R.drawable.ic_wp81_sync);
    }

    private static final int[] PRELOAD_RES_IDS = new int[]{
            R.drawable.ic_wp81_phone, R.drawable.ic_wp81_messaging, R.drawable.ic_wp81_people,
            R.drawable.ic_wp81_sim_contacts, R.drawable.ic_wp81_camera, R.drawable.ic_wp81_photos,
            R.drawable.ic_wp81_photo_editor, R.drawable.ic_wp81_music, R.drawable.ic_wp81_fm_radio,
            R.drawable.ic_wp81_settings, R.drawable.ic_wp81_android_settings, R.drawable.ic_wp81_clock, R.drawable.ic_wp81_calculator,
            R.drawable.ic_wp81_calendar, R.drawable.ic_wp81_email, R.drawable.ic_wp81_browser,
            R.drawable.ic_wp81_maps, R.drawable.ic_wp81_store, R.drawable.ic_wp81_files,
            R.drawable.ic_wp81_notes, R.drawable.ic_wp81_recorder, R.drawable.ic_wp81_video,
            R.drawable.ic_wp81_downloads, R.drawable.ic_wp81_stk, R.drawable.ic_wp81_care,
            R.drawable.ic_wp81_backup, R.drawable.ic_wp81_tv, R.drawable.ic_wp81_search,
            R.drawable.ic_wp81_update, R.drawable.ic_wp81_bluetooth, R.drawable.ic_wp81_account,
            R.drawable.ic_wp81_keyboard, R.drawable.ic_wp81_broadcast, R.drawable.ic_wp81_feedback,
            R.drawable.ic_wp81_modes, R.drawable.ic_wp81_wallpaper, R.drawable.ic_wp81_sync,
            R.drawable.ic_wp81_games, R.drawable.ic_wp81_office,
            R.drawable.ic_wp81_app_default
    };

    private static final LruCache<String, Bitmap> sIconCache;

    static {
        final int maxMemoryKb = (int) (Runtime.getRuntime().maxMemory() / 1024L);
        final int cacheSizeKb = Math.max(2048, Math.min(maxMemoryKb / 8, 8192));
        sIconCache = new LruCache<String, Bitmap>(cacheSizeKb) {
            @Override
            protected int sizeOf(String key, Bitmap value) {
                return value != null ? Math.max(1, (value.getRowBytes() * value.getHeight()) / 1024) : 1;
            }
        };
    }

    public static LruCache<String, Bitmap> getSharedCache() {
        return sIconCache;
    }

    public static Bitmap getCachedBitmap(String key) {
        if (key == null || key.length() == 0) {
            return null;
        }
        Bitmap bmp = sIconCache.get(key);
        return (bmp != null && !bmp.isRecycled()) ? bmp : null;
    }

    public static void putCachedBitmap(String key, Bitmap bmp) {
        if (key == null || key.length() == 0 || bmp == null || bmp.isRecycled()) {
            return;
        }
        sIconCache.put(key, bmp);
    }

    private final Resources mResources;
    private final Map<Integer, Bitmap> mResBitmapCache = new HashMap<Integer, Bitmap>();

    public MetroIconPack(Context context) {
        mResources = context.getApplicationContext().getResources();
    }

    /**
     * Preloads every built-in ic_wp81_* icon into the shared LruCache so App List scrolling
     * and search filtering display icons in 0ms without flicker.
     */
    public void preloadAllBuiltInIcons() {
        for (int i = 0; i < PRELOAD_RES_IDS.length; i++) {
            int resId = PRELOAD_RES_IDS[i];
            getOrDecodeResBitmap(resId);
        }
    }

    private Bitmap getOrDecodeResBitmap(int resId) {
        String key = "res:" + resId;
        Bitmap cached = getCachedBitmap(key);
        if (cached != null) {
            mResBitmapCache.put(resId, cached);
            return cached;
        }
        Bitmap bmp = mResBitmapCache.get(resId);
        if (bmp == null || bmp.isRecycled()) {
            try {
                bmp = BitmapFactory.decodeResource(mResources, resId);
            } catch (Throwable ignored) {
            }
            if (bmp != null) {
                mResBitmapCache.put(resId, bmp);
                putCachedBitmap(key, bmp);
            }
        }
        return bmp;
    }

    public Bitmap resolveBitmap(String packageName, String className, String label, Drawable originalIcon) {
        String compKey = (packageName != null ? packageName : "") + "/" + (className != null ? className : "");
        Bitmap cached = getCachedBitmap(compKey);
        if (cached != null) {
            return cached;
        }
        int resId = resolveIconRes(packageName, className, label);
        Bitmap bmp;
        if (resId != 0) {
            bmp = getOrDecodeResBitmap(resId);
        } else {
            bmp = toWhiteSilhouette(originalIcon);
            if (bmp == null) {
                bmp = getOrDecodeResBitmap(R.drawable.ic_wp81_app_default);
            }
        }
        if (bmp != null) {
            putCachedBitmap(compKey, bmp);
            if (packageName != null && packageName.length() > 0) {
                putCachedBitmap(packageName, bmp);
            }
        }
        return bmp;
    }

    /**
     * Resolves a crisp WP 8.1 flat white icon for the given app activity.
     * Falls back to a clean flat white silhouette of originalIcon, or ic_wp81_app_default.
     */
    public Drawable resolveIcon(String packageName, String className, String label, Drawable originalIcon) {
        Bitmap bmp = resolveBitmap(packageName, className, label, originalIcon);
        if (bmp != null) {
            BitmapDrawable bd = new BitmapDrawable(mResources, bmp);
            bd.setFilterBitmap(true);
            bd.setAntiAlias(true);
            return bd;
        }
        return createCachedBitmapDrawable(R.drawable.ic_wp81_app_default);
    }

    /**
     * Convenience wrapper matching AppInfo metadata directly.
     */
    public Drawable resolveIcon(AppInfo info, Drawable fallbackOriginal) {
        if (info == null) {
            return createCachedBitmapDrawable(R.drawable.ic_wp81_app_default);
        }
        return resolveIcon(info.packageName, info.className, info.label,
                fallbackOriginal != null ? fallbackOriginal : info.icon);
    }

    public static int resolveIconRes(String packageName, String className, String label) {
        String pkg = packageName != null ? packageName.toLowerCase() : "";
        String cls = className != null ? className.toLowerCase() : "";
        String lblNorm = AppInfo.normalizeForSearch(label);

        // 0) Exact disambiguation for the two Settings apps before any activity/keyword fallback
        if ("com.akhoa1410.wp81settings".equals(pkg)) {
            return R.drawable.ic_wp81_settings;
        }
        if ("com.android.settings".equals(pkg)) {
            return R.drawable.ic_wp81_android_settings;
        }

        // 1) Activity-level disambiguation (critical for Gallery3d hosting Camera/Video/Photos,
        //    and Contacts hosting Dialer vs People on Android 4.3 / Nokia X2)
        if (cls.contains("camera") || cls.contains("camcorder")) {
            return R.drawable.ic_wp81_camera;
        }
        if (cls.contains("movieactivity") || cls.contains("videoplayer") || cls.contains("videoactivity")) {
            return R.drawable.ic_wp81_video;
        }
        if (cls.contains("dialtacts") || cls.contains("dialer")) {
            return R.drawable.ic_wp81_phone;
        }
        if (cls.contains("peopleactivity") || cls.contains("contactsactivity")) {
            return R.drawable.ic_wp81_people;
        }
        if (cls.contains("galleryactivity") || cls.contains("gallery")) {
            return R.drawable.ic_wp81_photos;
        }
        if (cls.contains("wp81settings")) {
            return R.drawable.ic_wp81_settings;
        }

        // 2) Exact packageName lookup
        Integer mapped = EXACT_PACKAGE_MAP.get(pkg);
        if (mapped != null) {
            return mapped.intValue();
        }

        // 3) Keyword fallback on packageName + activityName + Vietnamese/English label
        String combined = pkg + " " + cls + " " + lblNorm;
        if (containsAny(combined, "camera", "may anh", "chup anh")) {
            return R.drawable.ic_wp81_camera;
        }
        if (containsAny(combined, "dialer", "keypad", "phone", "dien thoai", "ban phim so", "cuoc goi")) {
            return R.drawable.ic_wp81_phone;
        }
        if (containsAny(combined, "mms", "sms", "messaging", "message", "tin nhan")) {
            return R.drawable.ic_wp81_messaging;
        }
        if (containsAny(combined, "simcontact", "sim contact", "danh ba sim")) {
            return R.drawable.ic_wp81_sim_contacts;
        }
        if (containsAny(combined, "contacts", "people", "danh ba")) {
            return R.drawable.ic_wp81_people;
        }
        if (containsAny(combined, "filtershow", "photo editor", "chinh sua anh")) {
            return R.drawable.ic_wp81_photo_editor;
        }
        if (containsAny(combined, "gallery", "photos", "photo", "thu vien") || containsWord(lblNorm, "anh")) {
            return R.drawable.ic_wp81_photos;
        }
        if (containsAny(combined, "fmradio", "fm radio", "radio")) {
            return R.drawable.ic_wp81_fm_radio;
        }
        if (containsAny(combined, "music", "audio", "nhac", "am nhac")) {
            return R.drawable.ic_wp81_music;
        }
        if (containsAny(combined, "settings", "cai dat")) {
            return R.drawable.ic_wp81_settings;
        }
        if (containsAny(combined, "alarm", "clock", "deskclock", "dong ho", "bao thuc")) {
            return R.drawable.ic_wp81_clock;
        }
        if (containsAny(combined, "calculator", "may tinh")) {
            return R.drawable.ic_wp81_calculator;
        }
        if (containsAny(combined, "calendar") || containsWord(lblNorm, "lich")) {
            return R.drawable.ic_wp81_calendar;
        }
        if (containsAny(combined, "email", "mail", "thu dien tu", "outlook", "gmail")) {
            return R.drawable.ic_wp81_email;
        }
        if (containsAny(combined, "browser", "chrome", "opera", "firefox", "trinh duyet", "internet")) {
            return R.drawable.ic_wp81_browser;
        }
        if (containsAny(combined, "com.here.", ".maps", "ban do") || containsWord(lblNorm, "maps") || containsWord(lblNorm, "map")) {
            return R.drawable.ic_wp81_maps;
        }
        if (containsAny(combined, "nstore", "store", "market", "vending", "cua hang")) {
            return R.drawable.ic_wp81_store;
        }
        if (containsAny(combined, "filemanager", "explorer", "tep tin", "quan ly tep") || containsWord(lblNorm, "files") || containsWord(lblNorm, "file")) {
            return R.drawable.ic_wp81_files;
        }
        if (containsAny(combined, "notes", "memo", "onenote", "ghi chu") || containsWord(lblNorm, "note")) {
            return R.drawable.ic_wp81_notes;
        }
        if (containsAny(combined, "soundrecorder", "recorder", "ghi am")) {
            return R.drawable.ic_wp81_recorder;
        }
        if (containsAny(combined, "video", "movie") || containsWord(lblNorm, "phim")) {
            return R.drawable.ic_wp81_video;
        }
        if (containsAny(combined, "download", "tai xuong")) {
            return R.drawable.ic_wp81_downloads;
        }
        if (containsAny(combined, "stk", "sim toolkit", "bo cong cu sim", "dich vu sim")) {
            return R.drawable.ic_wp81_stk;
        }
        if (containsAny(combined, "update", "cap nhat")) {
            return R.drawable.ic_wp81_update;
        }
        if (containsAny(combined, "backup", "sao luu")) {
            return R.drawable.ic_wp81_backup;
        }
        if (containsAny(combined, "bluetooth")) {
            return R.drawable.ic_wp81_bluetooth;
        }
        if (containsAny(combined, "search", "tim kiem")) {
            return R.drawable.ic_wp81_search;
        }
        if (containsAny(combined, "dtv", "television") || containsWord(lblNorm, "tv")) {
            return R.drawable.ic_wp81_tv;
        }
        if (containsAny(combined, "care", "ho tro")) {
            return R.drawable.ic_wp81_care;
        }
        if (containsAny(combined, "keyboard", "ban phim")) {
            return R.drawable.ic_wp81_keyboard;
        }
        if (containsAny(combined, "games", "xbox", "tro choi")) {
            return R.drawable.ic_wp81_games;
        }
        if (containsAny(combined, "office", "documents", "word", "excel", "powerpoint")) {
            return R.drawable.ic_wp81_office;
        }
        return 0;
    }

    private static boolean containsWord(String text, String word) {
        if (text == null || text.length() == 0) {
            return false;
        }
        String padded = " " + text + " ";
        return padded.contains(" " + word + " ");
    }

    private static boolean containsAny(String haystack, String... needles) {
        for (int i = 0; i < needles.length; i++) {
            if (haystack.contains(needles[i])) {
                return true;
            }
        }
        return false;
    }

    private Drawable createCachedBitmapDrawable(int resId) {
        Bitmap bmp = getOrDecodeResBitmap(resId);
        if (bmp != null) {
            BitmapDrawable bd = new BitmapDrawable(mResources, bmp);
            bd.setFilterBitmap(true);
            bd.setAntiAlias(true);
            return bd;
        }
        return mResources.getDrawable(resId);
    }

    /**
     * Converts an arbitrary Android icon into a clean flat white (#FFFFFF) silhouette.
     *  - Transparent-background icons keep their smooth alpha contour in pure white.
     *  - Opaque full-bleed square icons extract the bright/contrasting foreground glyph
     *    relative to the corner color; if no clear glyph exists, returns null so caller
     *    uses the crisp 4-square Metro icon fallback instead of a solid white block.
     */
    private static Bitmap toWhiteSilhouette(Drawable original) {
        if (original == null) {
            return null;
        }
        try {
            Bitmap src = Bitmap.createBitmap(ICON_PX, ICON_PX, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(src);
            Drawable clone = original.getConstantState() != null
                    ? original.getConstantState().newDrawable().mutate()
                    : original;
            clone.setBounds(0, 0, ICON_PX, ICON_PX);
            clone.draw(c);

            int total = ICON_PX * ICON_PX;
            int[] pixels = new int[total];
            src.getPixels(pixels, 0, ICON_PX, 0, 0, ICON_PX, ICON_PX);

            int transparentCount = 0;
            int opaqueCount = 0;
            for (int i = 0; i < total; i++) {
                int a = (pixels[i] >>> 24) & 0xFF;
                if (a < 40) {
                    transparentCount++;
                } else if (a > 215) {
                    opaqueCount++;
                }
            }

            boolean isFullBleedOpaque = transparentCount < (total * 0.12f);
            int[] out = new int[total];

            if (!isFullBleedOpaque) {
                // Keep exact smooth anti-aliased alpha silhouette, strictly pure white #FFFFFF
                int visibleOut = 0;
                for (int i = 0; i < total; i++) {
                    int a = (pixels[i] >>> 24) & 0xFF;
                    if (a > 12) {
                        out[i] = (a << 24) | 0x00FFFFFF;
                        visibleOut++;
                    } else {
                        out[i] = 0;
                    }
                }
                if (visibleOut < (total * 0.03f) || visibleOut > (total * 0.90f)) {
                    src.recycle();
                    return null;
                }
            } else {
                // Estimate border background color from 4 corners
                int[] corners = new int[]{
                        pixels[0],
                        pixels[ICON_PX - 1],
                        pixels[(ICON_PX - 1) * ICON_PX],
                        pixels[total - 1]
                };
                int bgR = 0, bgG = 0, bgB = 0;
                for (int i = 0; i < 4; i++) {
                    bgR += Color.red(corners[i]);
                    bgG += Color.green(corners[i]);
                    bgB += Color.blue(corners[i]);
                }
                bgR >>= 2;
                bgG >>= 2;
                bgB >>= 2;

                int visibleOut = 0;
                for (int i = 0; i < total; i++) {
                    int p = pixels[i];
                    int a = (p >>> 24) & 0xFF;
                    if (a < 100) {
                        out[i] = 0;
                        continue;
                    }
                    int dr = Color.red(p) - bgR;
                    int dg = Color.green(p) - bgG;
                    int db = Color.blue(p) - bgB;
                    int dist = (int) Math.sqrt(dr * dr + dg * dg + db * db);
                    if (dist > 64) {
                        int outA = Math.min(255, (dist - 64) * 3);
                        out[i] = (outA << 24) | 0x00FFFFFF;
                        visibleOut++;
                    } else {
                        out[i] = 0;
                    }
                }
                // Avoid unreadable blobs or blank squares
                if (visibleOut < (total * 0.05f) || visibleOut > (total * 0.68f) || opaqueCount == 0) {
                    src.recycle();
                    return null;
                }
            }

            Bitmap result = Bitmap.createBitmap(ICON_PX, ICON_PX, Bitmap.Config.ARGB_8888);
            result.setPixels(out, 0, ICON_PX, 0, 0, ICON_PX, ICON_PX);
            src.recycle();
            return result;
        } catch (Throwable ignored) {
            return null;
        }
    }
}
