package com.akhoa1410.wp81launcher.data;

import android.content.Context;
import android.content.SharedPreferences;

import com.akhoa1410.wp81launcher.model.AppInfo;
import com.akhoa1410.wp81launcher.model.TileItem;
import com.akhoa1410.wp81launcher.util.GridMath;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Persists WP 8.1 Start Screen tile layout (single tiles + folders + sizes + coordinates)
 * into SharedPreferences as compact JSON.
 */
public final class TileRepository {
    private static final String PREFS_NAME = "wp81_launcher_prefs";
    private static final String KEY_TILES_JSON = "start_tiles_json";

    private final SharedPreferences mPrefs;

    public TileRepository(Context context) {
        mPrefs = context.getApplicationContext().getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
    }

    public boolean hasSavedLayout() {
        String raw = mPrefs.getString(KEY_TILES_JSON, null);
        return raw != null && raw.length() > 2;
    }

    public List<TileItem> load() {
        List<TileItem> result = new ArrayList<TileItem>();
        String raw = mPrefs.getString(KEY_TILES_JSON, null);
        if (raw == null || raw.length() == 0) {
            return result;
        }
        try {
            JSONArray array = new JSONArray(raw);
            for (int i = 0; i < array.length(); i++) {
                TileItem item = fromJson(array.getJSONObject(i));
                if (item != null) {
                    result.add(item);
                }
            }
        } catch (JSONException ignored) {
            result.clear();
        }
        return result;
    }

    public void save(List<TileItem> tiles) {
        JSONArray array = new JSONArray();
        for (int i = 0; i < tiles.size(); i++) {
            try {
                array.put(toJson(tiles.get(i)));
            } catch (JSONException ignored) {
            }
        }
        mPrefs.edit().putString(KEY_TILES_JSON, array.toString()).apply();
    }

    private static JSONObject toJson(TileItem item) throws JSONException {
        JSONObject obj = new JSONObject();
        obj.put("id", item.id);
        obj.put("isFolder", item.isFolder);
        obj.put("label", item.label != null ? item.label : "");
        obj.put("size", item.size);
        obj.put("col", item.col);
        obj.put("row", item.row);
        if (item.isFolder) {
            JSONArray kids = new JSONArray();
            for (int i = 0; i < item.children.size(); i++) {
                TileItem child = item.children.get(i);
                JSONObject cObj = new JSONObject();
                cObj.put("id", child.id);
                cObj.put("packageName", child.packageName);
                cObj.put("className", child.className);
                cObj.put("label", child.label != null ? child.label : "");
                kids.put(cObj);
            }
            obj.put("children", kids);
        } else {
            obj.put("packageName", item.packageName);
            obj.put("className", item.className);
        }
        return obj;
    }

    private static TileItem fromJson(JSONObject obj) {
        boolean isFolder = obj.optBoolean("isFolder", false);
        TileItem item = new TileItem();
        item.id = obj.optString("id", item.id);
        item.isFolder = isFolder;
        item.label = obj.optString("label", "");
        item.size = obj.optInt("size", TileItem.SIZE_MEDIUM);
        if (item.size < TileItem.SIZE_SMALL || item.size > TileItem.SIZE_WIDE) {
            item.size = TileItem.SIZE_MEDIUM;
        }
        item.col = GridMath.clampColForSize(obj.optInt("col", 0), item.size);
        item.row = Math.max(0, obj.optInt("row", 0));

        if (isFolder) {
            JSONArray kids = obj.optJSONArray("children");
            if (kids != null) {
                for (int i = 0; i < kids.length(); i++) {
                    JSONObject cObj = kids.optJSONObject(i);
                    if (cObj == null) {
                        continue;
                    }
                    String pkg = cObj.optString("packageName", "");
                    String cls = cObj.optString("className", "");
                    if (pkg.length() == 0 || cls.length() == 0) {
                        continue;
                    }
                    TileItem child = TileItem.createApp(pkg, cls, cObj.optString("label", ""),
                            TileItem.SIZE_SMALL, 0, 0);
                    child.id = cObj.optString("id", child.id);
                    item.children.add(child);
                }
            }
            if (item.children.size() == 0) {
                return null;
            }
            return item;
        } else {
            String pkg = obj.optString("packageName", "");
            String cls = obj.optString("className", "");
            if (pkg.length() == 0 || cls.length() == 0) {
                return null;
            }
            item.packageName = pkg;
            item.className = cls;
            return item;
        }
    }

    /**
     * Generates an iconic first-run WP 8.1 Start Screen layout from installed apps,
     * showcasing 1x1 Small, 2x2 Medium, 4x2 Wide tiles, and a crisp 2x2 Live Folder.
     */
    public static List<TileItem> buildDefaultLayout(List<AppInfo> installedApps) {
        List<TileItem> tiles = new ArrayList<TileItem>();
        Set<String> used = new HashSet<String>();

        AppInfo dialer = findByKeywords(installedApps, used, "dialer", "phone", "contacts", "điện thoại");
        AppInfo sms = findByKeywords(installedApps, used, "mms", "messaging", "sms", "tin nhắn");
        AppInfo browser = findByKeywords(installedApps, used, "browser", "chrome", "opera", "trình duyệt");
        AppInfo camera = findByKeywords(installedApps, used, "camera", "máy ảnh");
        AppInfo gallery = findByKeywords(installedApps, used, "gallery", "photos", "ảnh");
        AppInfo music = findByKeywords(installedApps, used, "music", "audio", "nhạc");
        AppInfo settings = findByKeywords(installedApps, used, "settings", "cài đặt");
        AppInfo clock = findByKeywords(installedApps, used, "clock", "alarm", "deskclock", "đồng hồ");
        AppInfo calc = findByKeywords(installedApps, used, "calculator", "máy tính");
        AppInfo calendar = findByKeywords(installedApps, used, "calendar", "lịch");
        AppInfo fm = findByKeywords(installedApps, used, "fm", "radio");
        AppInfo mail = findByKeywords(installedApps, used, "email", "mail");

        // Row 0-1: Phone (2x2) + Messages (2x2)
        if (dialer != null) {
            tiles.add(TileItem.createApp(dialer.packageName, dialer.className, dialer.label,
                    TileItem.SIZE_MEDIUM, 0, 0));
            used.add(dialer.getComponentKey());
        }
        if (sms != null) {
            tiles.add(TileItem.createApp(sms.packageName, sms.className, sms.label,
                    TileItem.SIZE_MEDIUM, 2, 0));
            used.add(sms.getComponentKey());
        }

        // Row 2-3: Wide Tile (4x2) — Browser or Calendar or Gallery
        AppInfo wideApp = calendar != null ? calendar : (browser != null ? browser : gallery);
        if (wideApp != null) {
            tiles.add(TileItem.createApp(wideApp.packageName, wideApp.className, wideApp.label,
                    TileItem.SIZE_WIDE, 0, 2));
            used.add(wideApp.getComponentKey());
        }

        // Row 4-5: Camera (2x2) + 4 Small tiles or Live Folder
        if (camera != null) {
            tiles.add(TileItem.createApp(camera.packageName, camera.className, camera.label,
                    TileItem.SIZE_MEDIUM, 0, 4));
            used.add(camera.getComponentKey());
        }
        // Build a starter WP 8.1 Folder (2x2) at col=2, row=4 with up to 4 apps
        List<AppInfo> folderCandidates = new ArrayList<AppInfo>();
        AppInfo[] mediaPool = new AppInfo[]{gallery, music, fm, calc, mail};
        for (int i = 0; i < mediaPool.length && folderCandidates.size() < 4; i++) {
            AppInfo a = mediaPool[i];
            if (a != null && !used.contains(a.getComponentKey())) {
                folderCandidates.add(a);
                used.add(a.getComponentKey());
            }
        }
        if (folderCandidates.size() >= 2) {
            TileItem folder = TileItem.createFolder("giải trí", TileItem.SIZE_MEDIUM, 2, 4, null, null);
            for (int i = 0; i < folderCandidates.size(); i++) {
                AppInfo a = folderCandidates.get(i);
                folder.children.add(TileItem.createApp(a.packageName, a.className, a.label,
                        TileItem.SIZE_SMALL, 0, 0));
            }
            tiles.add(folder);
        }

        // Row 6-7: 4 small 1x1 tiles or Settings (2x2) + Clock (1x1) + extra (1x1)
        if (settings != null && !used.contains(settings.getComponentKey())) {
            tiles.add(TileItem.createApp(settings.packageName, settings.className, settings.label,
                    TileItem.SIZE_MEDIUM, 0, 6));
            used.add(settings.getComponentKey());
        }
        if (browser != null && !used.contains(browser.getComponentKey())) {
            tiles.add(TileItem.createApp(browser.packageName, browser.className, browser.label,
                    TileItem.SIZE_SMALL, 2, 6));
            used.add(browser.getComponentKey());
        }
        if (clock != null && !used.contains(clock.getComponentKey())) {
            tiles.add(TileItem.createApp(clock.packageName, clock.className, clock.label,
                    TileItem.SIZE_SMALL, 3, 6));
            used.add(clock.getComponentKey());
        }

        // Fill remaining slots with up to 12 total tiles using remaining installed apps
        int nextSmallCol = 2;
        int nextSmallRow = 7;
        for (int i = 0; i < installedApps.size() && tiles.size() < 12; i++) {
            AppInfo app = installedApps.get(i);
            if (used.contains(app.getComponentKey())) {
                continue;
            }
            int size = (tiles.size() % 4 == 0) ? TileItem.SIZE_MEDIUM : TileItem.SIZE_SMALL;
            int[] slot;
            if (nextSmallRow == 7 && size == TileItem.SIZE_SMALL && nextSmallCol <= 3) {
                slot = new int[]{nextSmallCol, nextSmallRow};
                nextSmallCol++;
            } else {
                slot = GridMath.findFirstFreeSlot(tiles, size);
            }
            tiles.add(TileItem.createApp(app.packageName, app.className, app.label,
                    size, slot[0], slot[1]));
            used.add(app.getComponentKey());
        }

        GridMath.resolveCollisions(tiles, null);
        GridMath.compactUpward(tiles);
        return tiles;
    }

    private static AppInfo findByKeywords(List<AppInfo> apps, Set<String> used, String... keywords) {
        for (int k = 0; k < keywords.length; k++) {
            String kw = keywords[k].toLowerCase();
            for (int i = 0; i < apps.size(); i++) {
                AppInfo app = apps.get(i);
                if (used.contains(app.getComponentKey())) {
                    continue;
                }
                String pkg = app.packageName.toLowerCase();
                String lbl = app.label.toLowerCase();
                if (pkg.contains(kw) || lbl.contains(kw)) {
                    return app;
                }
            }
        }
        return null;
    }
}
