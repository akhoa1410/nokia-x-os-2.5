package com.akhoa1410.wp81launcher.util;

import com.akhoa1410.wp81launcher.model.TileItem;

import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/**
 * Pure 4-column WP 8.1 Start Screen grid layout, collision resolution, and gravity compaction.
 */
public final class GridMath {
    public static final int COLUMNS = 4;

    private GridMath() {
    }

    public static int clampColForSize(int col, int size) {
        int span = TileItem.getSpanCols(size);
        if (col < 0) {
            return 0;
        }
        int maxCol = COLUMNS - span;
        return col > maxCol ? maxCol : col;
    }

    public static int getTotalRows(List<TileItem> tiles) {
        int max = 0;
        for (int i = 0; i < tiles.size(); i++) {
            TileItem t = tiles.get(i);
            int end = t.row + t.getSpanRows();
            if (end > max) {
                max = end;
            }
        }
        return max;
    }

    public static void sortByPosition(List<TileItem> tiles) {
        Collections.sort(tiles, new Comparator<TileItem>() {
            @Override
            public int compare(TileItem a, TileItem b) {
                if (a.row != b.row) {
                    return a.row - b.row;
                }
                return a.col - b.col;
            }
        });
    }

    /**
     * Pushes colliding tiles downward starting from the anchor tile's footprint.
     */
    public static void resolveCollisions(List<TileItem> tiles, TileItem anchor) {
        if (anchor != null) {
            anchor.col = clampColForSize(anchor.col, anchor.size);
            if (anchor.row < 0) {
                anchor.row = 0;
            }
        }
        sortByPosition(tiles);
        boolean changed = true;
        int guard = 0;
        while (changed && guard < 120) {
            changed = false;
            guard++;
            for (int i = 0; i < tiles.size(); i++) {
                TileItem a = tiles.get(i);
                for (int j = 0; j < tiles.size(); j++) {
                    if (i == j) {
                        continue;
                    }
                    TileItem b = tiles.get(j);
                    if (!a.overlaps(b)) {
                        continue;
                    }
                    TileItem mover = (b == anchor) ? a : b;
                    TileItem fixed = (mover == a) ? b : a;
                    mover.row = fixed.row + fixed.getSpanRows();
                    changed = true;
                }
            }
        }
    }

    /**
     * Pulls tiles gently upward to close empty full/partial row gaps while preserving horizontal columns.
     */
    public static void compactUpward(List<TileItem> tiles) {
        sortByPosition(tiles);
        boolean changed = true;
        int guard = 0;
        while (changed && guard < 120) {
            changed = false;
            guard++;
            for (int i = 0; i < tiles.size(); i++) {
                TileItem t = tiles.get(i);
                while (t.row > 0) {
                    t.row--;
                    if (collidesAny(tiles, t)) {
                        t.row++;
                        break;
                    } else {
                        changed = true;
                    }
                }
            }
        }
    }

    public static boolean collidesAny(List<TileItem> tiles, TileItem target) {
        for (int i = 0; i < tiles.size(); i++) {
            TileItem other = tiles.get(i);
            if (other == target) {
                continue;
            }
            if (target.overlaps(other)) {
                return true;
            }
        }
        return false;
    }

    public static int[] findFirstFreeSlot(List<TileItem> tiles, int size) {
        int spanCols = TileItem.getSpanCols(size);
        int maxRow = getTotalRows(tiles) + 4;
        TileItem probe = new TileItem();
        probe.size = size;
        for (int r = 0; r <= maxRow; r++) {
            for (int c = 0; c <= COLUMNS - spanCols; c++) {
                probe.col = c;
                probe.row = r;
                if (!collidesAny(tiles, probe)) {
                    return new int[]{c, r};
                }
            }
        }
        return new int[]{0, getTotalRows(tiles)};
    }
}
