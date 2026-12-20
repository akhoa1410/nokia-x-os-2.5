package com.akhoa1410.wp81launcher.model;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

/**
 * Represents a WP 8.1 Start Screen tile: either a single app or a Live Folder.
 * Grid uses 4 columns with 3 authentic tile sizes:
 *   SIZE_SMALL  = 1x1
 *   SIZE_MEDIUM = 2x2
 *   SIZE_WIDE   = 4x2
 */
public final class TileItem {
    public static final int SIZE_SMALL = 0;   // 1x1
    public static final int SIZE_MEDIUM = 1;  // 2x2
    public static final int SIZE_WIDE = 2;    // 4x2

    public String id;
    public boolean isFolder;
    public String packageName;
    public String className;
    public String label;
    public int size;
    public int col;
    public int row;
    public final List<TileItem> children = new ArrayList<TileItem>();

    public TileItem() {
        this.id = UUID.randomUUID().toString();
        this.size = SIZE_MEDIUM;
    }

    public static TileItem createApp(String packageName, String className, String label,
                                     int size, int col, int row) {
        TileItem item = new TileItem();
        item.isFolder = false;
        item.packageName = packageName;
        item.className = className;
        item.label = label != null ? label : "";
        item.size = size;
        item.col = col;
        item.row = row;
        return item;
    }

    public static TileItem createFolder(String title, int size, int col, int row,
                                        TileItem first, TileItem second) {
        TileItem folder = new TileItem();
        folder.isFolder = true;
        folder.label = title != null && title.length() > 0 ? title : "nhóm";
        folder.size = size;
        folder.col = col;
        folder.row = row;
        if (first != null) {
            first.size = SIZE_SMALL;
            folder.children.add(first);
        }
        if (second != null) {
            second.size = SIZE_SMALL;
            folder.children.add(second);
        }
        return folder;
    }

    public int getSpanCols() {
        return getSpanCols(size);
    }

    public int getSpanRows() {
        return getSpanRows(size);
    }

    public static int getSpanCols(int size) {
        switch (size) {
            case SIZE_SMALL:
                return 1;
            case SIZE_WIDE:
                return 4;
            case SIZE_MEDIUM:
            default:
                return 2;
        }
    }

    public static int getSpanRows(int size) {
        switch (size) {
            case SIZE_SMALL:
                return 1;
            case SIZE_WIDE:
            case SIZE_MEDIUM:
            default:
                return 2;
        }
    }

    public int nextSize() {
        if (size == SIZE_SMALL) {
            return SIZE_MEDIUM;
        } else if (size == SIZE_MEDIUM) {
            return SIZE_WIDE;
        } else {
            return SIZE_SMALL;
        }
    }

    public String getComponentKey() {
        if (isFolder || packageName == null || className == null) {
            return "";
        }
        return packageName + "/" + className;
    }

    public boolean overlaps(TileItem other) {
        int c1 = col;
        int r1 = row;
        int c2 = col + getSpanCols();
        int r2 = row + getSpanRows();

        int o1 = other.col;
        int p1 = other.row;
        int o2 = other.col + other.getSpanCols();
        int p2 = other.row + other.getSpanRows();

        return c1 < o2 && c2 > o1 && r1 < p2 && r2 > p1;
    }
}
