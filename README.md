# Nokia X2 OS 2.5 Update 2 (Unofficial) — RM-1013

[![Device](https://img.shields.io/badge/Device-Nokia%20X2%20(RM--1013)-00b85c?style=flat-square)](https://akhoa1410.github.io/nokia-x-os-2.5/)
[![Android](https://img.shields.io/badge/Android-4.3%20(API%2018)-00bce4?style=flat-square)](https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest)
[![Base](https://img.shields.io/badge/Base-Stock%202.1.0.11%20Deodex-334155?style=flat-square)](https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest)
[![Maintainer](https://img.shields.io/badge/Maintainer-akhoa1410%20(Unofficial)-fa6800?style=flat-square)](https://github.com/akhoa1410)

> Bản ROM tùy biến phong cách **Windows Phone 8.1 × Nokia X** dành riêng cho **Nokia X2 Dual SIM (RM-1013 / `ara` / MSM8610)** trên nền Stock 2.1.0.11 Deodex (Android 4.3 API 18).
>
> *A polished, WP 8.1-inspired custom ROM for **Nokia X2 Dual SIM (RM-1013)** built on Stock 2.1.0.11 Deodexed (Android 4.3 API 18), featuring vertically centered dual-SIM status icons synced across Lockscreen & framework-res, an instant battery percentage toggle, edge-to-edge 2×2 WP 8.1 Folders with drag-to-Home extraction, floating bottom-right circular All Apps & Recents buttons, and a scrollable full-text Changelog.*

---

## Xem trước bộ icon thanh trạng thái / Status Bar Preview

![Xem trước bộ icon WP 8.1 đã căn tâm dọc (Wi-Fi · Sóng 2 SIM · Pin)](assets/preview_status_icons.png)

*Dải gióng tâm ngang `[Wi-Fi] [Sóng 2 SIM] [Pin]` (mốc chuẩn `stat_sys_battery_100.png`: `32×26`, `top=5, bottom=21, center_y=13.00`, nội suy `Image.BOX` không viền mờ).*

---

## Liên kết nhanh / Quick Links

- **Trang giới thiệu & Mô phỏng tương tác (GitHub Pages):** https://akhoa1410.github.io/nokia-x-os-2.5/
- **Tải ROM (Full ROM Update 2 & Patch Update 2 — Releases):** https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest
- **Báo lỗi / Góp ý (Issues):** https://github.com/akhoa1410/nokia-x-os-2.5/issues

---

## Thông tin bản dựng / Build Info

| Thuộc tính | Giá trị |
| :--- | :--- |
| **Tên ROM** | `Nokia X2 OS 2.5 Update 2 (Unofficial)` |
| **Thiết bị** | Nokia X2 Dual SIM (`RM-1013`, codename `ara`, board `MSM8610`) |
| **Phần cứng mục tiêu** | Qualcomm Snapdragon 200 · `1 GB RAM` · `480×800` (hdpi) |
| **Hệ điều hành nền** | Android `4.3` (API `18`), `JLS36C`, Stock `2.1.0.11` Deodexed (`0` tệp `.odex`) |
| **Maintainer** | `akhoa1410 (Unofficial)` |

---

## Chi tiết nâng cấp Update 2 / What's New in Update 2

| Hạng mục | Chi tiết kỹ thuật (`Update 2`) |
| :--- | :--- |
| **U2-1 · Căn tâm dọc & Giãn sóng 2 SIM** | Nâng cấp `scripts/gen_wp81_status_icons.py`: đo động mốc chuẩn `stat_sys_battery_100.png` (`32×26`, `bbox=(1, 5, 29, 21)`, `h=16`, `center_y=13.00`), dùng `Image.BOX` triệt tiêu viền mờ Lanczos. Thiết kế lại icon sóng 2 SIM giãn tự nhiên (`59×27`, `77×27`), `no_sim` (`×`), Wi-Fi (`30×26`) đồng bộ `layout_gravity="center_vertical"` (gỡ `paddingTop="4.0dip"` ở `wifi_combo_ex`). Xuất **367 PNG** đúng `WxH`: `SystemUI` (`299`), `Keyguard` (`17` pin/sạc màn hình khóa), `framework-res` (`51` pin dọc, CDMA/EVDO, Wi-Fi/WiMAX). |
| **U2-2 · Công tắc bật/tắt `%` pin tức thì** | Thêm `CheckBoxPreference` (`show_battery_percent`) trong *Cài đặt › Màn hình* (`nokia_show_battery_percent` trong `Settings.System`). Nhãn `@id/battery_percent_text` sát trái icon Pin trong `status_bar.xml` & `msim_status_bar.xml`, cập nhật tức thì qua `BatteryController$PercentObserver` ở cả màn hình chính lẫn màn hình khóa (không cần khởi động lại). |
| **U2-3 · Vá FC gộp nhóm & Folder 2×2 sát mép** | Phân tích `logs/launcher_fc.txt` và vá lỗi `NullPointerException` tại `ViewGroup.dispatchDraw(ViewGroup.java:2930)` (reset `activeItemIndex = -1`, kiểm tra biên `getChildDrawingOrder` & `removeRow`, xác minh `type` trong DB). Làm lại `view_item_folder.xml` & `AppsMenuFolder.drawFolderThumbnails`: 4 ô con 2×2 (và 3×2 tile rộng) bung kín sát mép khe mảnh `3px` chuẩn WP 8.1. Bổ sung `extractFromFolderToHome` hỗ trợ kéo app vượt khung `FolderPopup` ra thẳng màn hình chính (lưu DB bền vững, tự giải thể nhóm nếu chỉ còn 1 app). |
| **U2-4 · Cụm 2 nút tròn nổi góc dưới phải** | Đổi `page_apps_menu.xml` sang `RelativeLayout` với cụm **2 nút tròn `38×38dp`** nổi góc dưới phải (`<shape android:shape="oval">` API 18): nút trái `→` (`ic_home_applist.png`) gọi `LauncherActivity.openAppList()` mở mượt `AppsListFragment`, nút phải mở Đa nhiệm. Đặt `paddingBottom="76.0dip"` và `clipToPadding="false"` trên `CustomScrollView` (`view_folder.xml`) để hàng Tile cuối cuộn thoáng không bị che. |
| **U2-5 · Changelog ScrollView toàn văn** | Tạo `rom_changelog_view.xml` (`ScrollView` + `TextView` đa dòng không cắt chữ), cập nhật `ChangelogSettings.smali` kế thừa `android.app.Fragment` (không sửa `AndroidManifest.xml`). Nâng nhận diện song ngữ Anh/Việt và `build.prop` lên **`Nokia X2 OS 2.5 Update 2`**, giữ đầy đủ lịch sử `2.5 Update 1` và `2.5 RC1`. |

### Tính năng kế thừa từ Update 1 & RC1
- **Font WP 8.1 Static TrueType an toàn `libskia.so`:** 19/19 tệp `Open Sans` Static TTF (`\x00\x01\x00\x00`, không `fvar`, không `CFF`), đủ **134/134** dấu tiếng Việt + `€₫—–…•°×÷©®™`. Giữ nguyên 100% `system_fonts.xml` gốc của Nokia X2.
- **Lưới 4 cột chuẩn & Kéo-thả tự gộp nhóm:** Cố định 4 cột mượt mà, thả ô `1×1` vào vùng tâm `50%×50%` của ô khác tạo/thêm vào `AppsMenuFolder` bền vững trong SQLite (`content` + `folderitems`), lệch ra cạnh đổi chỗ mượt `140ms` (`DecelerateInterpolator`).
- **Đa nhiệm vuốt dọc & Clear All báo RAM:** Ngưỡng vuốt `25%`, hoạt ảnh `140–150ms`, đọc RAM trống/tổng theo thời gian thực và Toast dung lượng RAM đã giải phóng.
- **Tối ưu 1 GB RAM:** Hoạt ảnh `framework-res` `150–180ms` (`decelerate_quint`), `dalvik.vm.heapgrowthlimit=96m`, `dalvik.vm.heapsize=256m`, `persist.sys.purgeable_assets=1`, `windowsmgr.max_events_per_sec=90`, GPU HW UI.

---

## English Summary

**Nokia X2 OS 2.5 Update 2 (Unofficial)** by **akhoa1410** polishes the entire WP 8.1 × Nokia X experience on **Nokia X2 (RM-1013)** Stock `2.1.0.11` Deodexed (Android `4.3` API `18`):

- **Mathematically Centered Status Bar & Lockscreen Sync (U2-1):** 367 `Image.BOX`-rendered PNGs (`SystemUI`: 299, `Keyguard`: 17, `framework-res`: 51) aligned to `stat_sys_battery_100.png` (`top=5, bottom=21, center_y=13.00`), natural dual-SIM spacing, and removed Wi-Fi `paddingTop` offset.
- **Instant Battery Percentage Toggle (U2-2):** New *Settings › Display* checkbox (`nokia_show_battery_percent`) updating `@id/battery_percent_text` live on both Home and Lockscreen via `ContentObserver`.
- **Crash-Free Edge-to-Edge WP 8.1 Folders (U2-3):** Fixed `ViewGroup.dispatchDraw:2930` `NullPointerException`, redesigned 2×2/3×2 folder thumbnails flush to outer edges with hairline `3px` gaps, and added drag-out extraction from `FolderPopup` straight back to Home (auto-dissolving single-item folders).
- **Floating Bottom-Right Dual Circular Buttons (U2-4):** Two `38×38dp` oval buttons (`→` All Apps + Recents) with `paddingBottom="76dp"` and `clipToPadding="false"` so the last tile row scrolls completely clear.
- **Scrollable Changelog & Rebrand (U2-5):** Full-text `ScrollView` Changelog fragment (EN/VI, no `AndroidManifest.xml` changes) and `Nokia X2 OS 2.5 Update 2` branding across Settings and `build.prop`.

---

## Hướng dẫn Flash qua TWRP / TWRP Flashing Guide

> **⚠️ Cảnh báo sao lưu / Backup Warning:**
> **LUÔN tạo bản sao lưu TWRP (`Boot` + `System` + `Data`) trước khi flash!** Tuyệt đối **KHÔNG** flash bản dựng này lên thiết bị khác ngoài **Nokia X2 Dual SIM (RM-1013)**.
> *Always take a full TWRP backup (`Boot` + `System` + `Data`) before flashing. Only for RM-1013.*

### Cách 1: Patch Update 2 (Nâng cấp giữ nguyên dữ liệu)
*Áp dụng khi máy đang chạy nền **Stock 2.1.0.11**, **2.5 RC1** hoặc **2.5 Update 1**.*

1. Sao lưu dữ liệu quan trọng và tạo bản **TWRP Backup** (`Boot` + `System` + `Data`).
2. Tải gói **Patch Update 2** từ [GitHub Releases](https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest) và chép vào thẻ nhớ microSD.
3. Khởi động vào **TWRP** → `Install` → chọn file **Patch Update 2 ZIP** → kéo `Swipe to Confirm Flash`.
4. Chọn `Wipe Cache / Dalvik` (**KHÔNG** wipe Data để giữ nguyên ứng dụng & dữ liệu cá nhân).
5. Chọn `Reboot System` và đợi máy khởi động (1–3 phút). Vào *Cài đặt › Màn hình* để bật/tắt **Hiển thị phần trăm pin**.

### Cách 2: Full ROM Update 2 (Cài sạch 1 file ZIP)
*Cài mới hoàn toàn — sẽ xóa dữ liệu người dùng.*

1. Sao lưu danh bạ, ảnh, tin nhắn ra thẻ nhớ/máy tính và tạo **TWRP Backup** toàn bộ hệ thống ra thẻ nhớ ngoài.
2. Trong TWRP: `Wipe` → `Advanced Wipe` → tick chọn `Dalvik Cache`, `System`, `Data`, `Cache` → `Swipe to Wipe`.
3. Chọn `Install` → chọn file **Full ROM Update 2 ZIP** tải từ [GitHub Releases](https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest) → kéo `Swipe to Confirm Flash`.
4. Chọn `Reboot System` (lần khởi động đầu mất khoảng 2–5 phút để tối ưu Dalvik).

---

## Cấu trúc thư mục chính / Repository Layout

- `docs/` — Trang giới thiệu công khai GitHub Pages (`index.html`, `style.css`, `app.js`) kèm khung mô phỏng Nokia X2 (480×800) tương tác trực tiếp Update 2.
- `scripts/gen_wp81_status_icons.py` — Script Pillow tạo 367 icon căn tâm dọc cho `SystemUI`, `Keyguard` và `framework-res`.
- `assets/preview_status_icons.png` — Ảnh xem trước dải gióng tâm ngang `[Wi-Fi] [Sóng 2 SIM] [Pin]`.
- `assets/fonts/` — Bộ font `OpenSans-*.ttf` Static TrueType đủ 134/134 dấu tiếng Việt.
- `PROGRESS.md` — Nhật ký kỹ thuật chi tiết từng pha phát triển.

---

## Ghi nhận & Giấy phép / Credits & Disclaimer

- **Maintainer:** [akhoa1410](https://github.com/akhoa1410) (Unofficial Build)
- **Base:** Nokia X2 Stock `2.1.0.11` Deodexed (`RM-1013` / `ara`)
- **Typography:** Open Sans (Apache License 2.0)
- **Disclaimer:** Dự án cộng đồng phi lợi nhuận, không liên kết với Nokia/Microsoft. Người dùng tự chịu trách nhiệm sao lưu trước khi cài đặt.
