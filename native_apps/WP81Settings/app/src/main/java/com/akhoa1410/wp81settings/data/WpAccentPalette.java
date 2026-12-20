package com.akhoa1410.wp81settings.data;

/**
 * Authentic 20 Windows Phone 8.1 Accent Colors with Vietnamese display names.
 */
public final class WpAccentPalette {
    public static final class Entry {
        public final int color;
        public final String name;

        Entry(int color, String name) {
            this.color = color;
            this.name = name;
        }
    }

    public static final Entry[] COLORS = new Entry[]{
            new Entry(0xFFA4C400, "xanh chanh"),
            new Entry(0xFF60A917, "xanh lá"),
            new Entry(0xFF008A00, "xanh ngọc lục"),
            new Entry(0xFF00ABA9, "xanh mòng két"),
            new Entry(0xFF1BA1E2, "xanh dương"),
            new Entry(0xFF0078D7, "màu xanh cobalt"),
            new Entry(0xFF6A00FF, "tím chàm"),
            new Entry(0xFFAA00FF, "tím violet"),
            new Entry(0xFFF472D0, "hồng phấn"),
            new Entry(0xFFD80073, "hồng đậm"),
            new Entry(0xFFA20025, "đỏ thẫm"),
            new Entry(0xFFE51400, "đỏ"),
            new Entry(0xFFFA6800, "cam"),
            new Entry(0xFFF0A30A, "vàng hổ phách"),
            new Entry(0xFFE3C800, "vàng"),
            new Entry(0xFF825A2C, "nâu"),
            new Entry(0xFF6D8764, "xanh ô liu"),
            new Entry(0xFF647687, "xám thép"),
            new Entry(0xFF76608A, "tím hoa cà"),
            new Entry(0xFF87794E, "nâu xám")
    };

    private WpAccentPalette() {
    }

    public static String getNameForColor(int color) {
        int masked = color | 0xFF000000;
        for (int i = 0; i < COLORS.length; i++) {
            if (COLORS[i].color == masked) {
                return COLORS[i].name;
            }
        }
        return String.format("#%06X", (masked & 0x00FFFFFF));
    }
}
