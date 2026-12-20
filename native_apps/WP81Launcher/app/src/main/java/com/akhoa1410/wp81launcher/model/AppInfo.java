package com.akhoa1410.wp81launcher.model;

import android.content.ComponentName;
import android.graphics.drawable.Drawable;

import java.text.Normalizer;
import java.util.regex.Pattern;

/**
 * Lightweight metadata for a launchable Android activity (API 18 pure SDK).
 * Includes accent-insensitive Vietnamese search normalization.
 */
public final class AppInfo {
    private static final Pattern DIACRITICS_PATTERN = Pattern.compile("\\p{InCombiningDiacriticalMarks}+");

    public final String packageName;
    public final String className;
    public final String label;
    public final String sectionKey;
    public final String searchKey;
    public Drawable icon;

    public AppInfo(String packageName, String className, String label, Drawable icon) {
        this.packageName = packageName;
        this.className = className;
        this.label = label != null ? label : packageName;
        this.icon = icon;
        this.sectionKey = computeSectionKey(this.label);
        this.searchKey = normalizeForSearch(this.label) + " " + this.packageName.toLowerCase();
    }

    public ComponentName toComponentName() {
        return new ComponentName(packageName, className);
    }

    public String getComponentKey() {
        return packageName + "/" + className;
    }

    public static String computeSectionKey(String text) {
        if (text == null || text.length() == 0) {
            return "#";
        }
        String norm = normalizeForSearch(text);
        if (norm.length() == 0) {
            return "#";
        }
        char c = norm.charAt(0);
        if (c >= 'a' && c <= 'z') {
            return String.valueOf(c);
        }
        return "#";
    }

    /**
     * Strips Vietnamese diacritics and folds đ/Đ -> d for instant accent-free filtering.
     * Pure Java / Android API 9+ compatible.
     */
    public static String normalizeForSearch(String input) {
        if (input == null || input.length() == 0) {
            return "";
        }
        String lowered = input.trim().toLowerCase();
        String replaced = lowered.replace('đ', 'd');
        String decomposed = Normalizer.normalize(replaced, Normalizer.Form.NFD);
        return DIACRITICS_PATTERN.matcher(decomposed).replaceAll("");
    }
}
