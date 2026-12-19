# Nokia X2 OS 2.5 Update 1 (Unofficial) — RM-1013

[![Device](https://img.shields.io/badge/Device-Nokia%20X2%20(RM--1013)-00b85c?style=flat-square)](https://akhoa1410.github.io/nokia-x-os-2.5/)
[![Android](https://img.shields.io/badge/Android-4.3%20(API%2018)-00bce4?style=flat-square)](https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest)
[![Base](https://img.shields.io/badge/Base-Stock%202.1.0.11%20Deodex-334155?style=flat-square)](https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest)
[![Maintainer](https://img.shields.io/badge/Maintainer-akhoa1410%20(Unofficial)-fa6800?style=flat-square)](https://github.com/akhoa1410)

> Bản ROM tùy biến phong cách **Windows Phone 8.1 × Nokia X** dành riêng cho **Nokia X2 Dual SIM (RM-1013 / `ara` / MSM8610)** trên nền Stock 2.1.0.11 Deodex (Android 4.3 API 18).
>
> *A lightweight, WP 8.1-inspired custom ROM for **Nokia X2 Dual SIM (RM-1013)** built on Stock 2.1.0.11 Deodexed (Android 4.3 API 18), featuring full Vietnamese static TTF typography, redesigned WP 8.1 status bar icons, persistent drag-to-folder on a crisp 4-column Start grid, and a smooth swipe Recents panel with live RAM readout.*

---

## Liên kết nhanh / Quick Links

- **Trang giới thiệu & Mô phỏng tương tác (GitHub Pages):** https://akhoa1410.github.io/nokia-x-os-2.5/
- **Tải ROM (Full ROM & Patch Update — Releases):** https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest
- **Báo lỗi / Góp ý (Issues):** https://github.com/akhoa1410/nokia-x-os-2.5/issues

---

## Thông tin bản dựng / Build Info

| Thuộc tính | Giá trị |
| :--- | :--- |
| **Tên ROM** | `Nokia X2 OS 2.5 Update 1 (Unofficial)` |
| **Thiết bị** | Nokia X2 Dual SIM (`RM-1013`, codename `ara`, board `MSM8610`) |
| **Phần cứng mục tiêu** | Qualcomm Snapdragon 200 · `1 GB RAM` · `480×800` (hdpi) |
| **Hệ điều hành nền** | Android `4.3` (API `18`), `JLS36C`, Stock `2.1.0.11` Deodexed (`0` tệp `.odex`) |
| **Maintainer** | `akhoa1410 (Unofficial)` |

---

## Tính năng nổi bật / Key Features

| Tính năng | Chi tiết (`Update 1`) |
| :--- | :--- |
| **Font WP 8.1 toàn hệ thống** | Bộ **`Open Sans`** Static TrueType (`\x00\x01\x00\x00`, không `fvar`, không `CFF`), kiểm định **19/19 PASS** đủ **134/134** dấu tiếng Việt + `€₫—–…•°×÷©®™`. Giữ nguyên 100% `system_fonts.xml` gốc của Nokia X2 để triệt tiêu lỗi SIGSEGV `libskia.so`. |
| **Icon thanh trạng thái WP 8.1** | Vẽ lại **298 PNG** RGBA căn pixel đúng kích thước gốc (`scripts/gen_wp81_status_icons.py`): cột sóng 2 SIM bậc thang kèm số `1`/`2`/`1R`/`2R` tinh tế, dấu **`×`** trắng khi chưa lắp SIM, 3 vòng cung Wi-Fi đồng tâm (`#FFFFFF` / `#66FFFFFF`), giữ nguyên **55/55** icon Pin WP 8.1. |
| **Lưới 4 cột chuẩn & Kéo-thả gộp nhóm** | Gỡ tùy chọn lưới 6 cột khỏi Settings & Launcher. Kéo thả ô ứng dụng (`type=1`) vào vùng tâm **50%×50%** của ô khác sẽ tự tạo/thêm vào `AppsMenuFolder` lưu bền vững trong `launcher_menu.db` (`content` + `folderitems`). Lệch ra cạnh vẫn đổi chỗ mượt **140ms** (`DecelerateInterpolator`). |
| **Nút Đa nhiệm gọn chỉ icon** | Bỏ chữ `"Đa nhiệm"` ở đáy Home, thay bằng nút chỉ icon căn giữa **`48×30dp`** (`@drawable/ic_home_recents`) không che Tile cuối. |
| **Trình đa nhiệm & Dọn RAM** | Vuốt dọc nhạy đóng từng thẻ (ngưỡng `25%`), hoạt ảnh `140–150ms`, hiển thị RAM trống/tổng theo thời gian thực và nút **Xóa tất cả** kèm Toast báo dung lượng RAM đã giải phóng. |
| **Tối ưu 1 GB RAM** | Tinh chỉnh `framework-res` (`150–180ms`, `decelerate_quint`), `dalvik.vm.heapgrowthlimit=96m`, `dalvik.vm.heapsize=256m`, `persist.sys.purgeable_assets=1`, `windowsmgr.max_events_per_sec=90`, GPU HW UI. |
| **Changelog độc lập** | Tách **Nhật ký thay đổi (Changelog)** thành mục độc lập ngay trên trang chính Cài đặt (`ChangelogSettings` Fragment, song ngữ EN/VI, không sửa `AndroidManifest.xml`). |

---

## English Summary

**Nokia X2 OS 2.5 Update 1 (Unofficial)** by **akhoa1410** is a focused polish release on top of **Nokia X2 (RM-1013)** Stock `2.1.0.11` Deodexed (Android `4.3` API `18`):

- **Safe System-Wide WP 8.1 Typography:** 19/19 verified Static TrueType `Open Sans` font files (`00010000`, no `fvar`, 134/134 Vietnamese glyphs). Keeps 100% stock `system_fonts.xml` to prevent `libskia.so` SIGSEGV crashes. *(Microsoft's `Selawik` was rejected because it only covers 38/134 Vietnamese glyphs.)*
- **Redesigned WP 8.1 Status Bar Icons:** 298 pixel-aligned RGBA PNGs covering stepped dual-SIM signal bars (`1`/`2`/`1R`/`2R`), crisp white `×` for no-SIM/null states, concentric Wi-Fi arcs, while keeping all 55 flat WP 8.1 battery icons intact.
- **Persistent Drag-to-Folder on 4-Column Grid:** Removed the 6-column option; dropping an app onto the inner 50%×50% center of another app or folder atomically creates/updates an `AppsMenuFolder` in SQLite (`content` + `folderitems`), preserving smooth `140ms` reordering when dropped on edges/gaps.
- **Icon-Only Home Recents Button & Swipe Recents:** Centered `48×30dp` icon-only Recents button on the Start screen, vertical swipe-to-dismiss cards, live free/total RAM readout, and one-tap Clear All with freed RAM toast.
- **Standalone Changelog:** Rebranded to `Nokia X2 OS 2.5 Update 1` with Changelog moved to a standalone top-level entry in Settings (`EN`/`VI`).

---

## Hướng dẫn Flash qua TWRP / TWRP Flashing Guide

> **⚠️ Cảnh báo sao lưu / Backup Warning:**
> **LUÔN tạo bản sao lưu TWRP (`Boot` + `System` + `Data`) trước khi flash!** Tuyệt đối **KHÔNG** flash bản dựng này lên thiết bị khác ngoài **Nokia X2 Dual SIM (RM-1013)**.
> *Always take a full TWRP backup (`Boot` + `System` + `Data`) before flashing. Only for RM-1013.*

### Cách 1: Patch Update (Nâng cấp giữ nguyên dữ liệu)
*Áp dụng khi máy đang chạy nền Stock 2.1.0.11 hoặc Nokia X OS 2.5 RC1.*

1. Sao lưu TWRP (`Boot` + `System` + `Data`).
2. Tải gói `Patch Update` từ [Releases](https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest) và chép vào thẻ nhớ microSD.
3. Khởi động vào **TWRP** → `Install` → chọn file Patch ZIP → `Swipe to Confirm Flash`.
4. Chọn `Wipe Cache / Dalvik` (**không** wipe Data).
5. `Reboot System` và đợi máy khởi động (1–3 phút).

### Cách 2: Full ROM (Cài sạch 1 file ZIP)
*Cài mới hoàn toàn — sẽ xóa dữ liệu người dùng.*

1. Sao lưu dữ liệu cá nhân & tạo **TWRP Backup** ra thẻ nhớ ngoài.
2. Trong TWRP: `Wipe` → `Advanced Wipe` → chọn `Dalvik Cache`, `System`, `Data`, `Cache` → `Swipe to Wipe`.
3. Chọn `Install` → chọn file `Full ROM` tải từ [Releases](https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest) → `Swipe to Confirm Flash`.
4. Chọn `Reboot System` (lần khởi động đầu mất khoảng 2–5 phút để tối ưu Dalvik).

---

## Cấu trúc thư mục chính / Repository Layout

- `docs/` — Trang giới thiệu công khai GitHub Pages (`index.html`, `style.css`, `app.js`) kèm khung mô phỏng Nokia X2 (480×800) tương tác trực tiếp.
- `scripts/gen_wp81_status_icons.py` — Script Pillow tạo 298 icon cột sóng 2 SIM, không SIM (`×`) và Wi-Fi WP 8.1.
- `assets/preview_status_icons.png` — Ảnh xem trước phóng to 4× trên nền đen của bộ icon mới.
- `assets/fonts/` — Bộ font `OpenSans-*.ttf` Static TrueType đủ 134/134 dấu tiếng Việt.
- `PROGRESS.md` — Nhật ký kỹ thuật chi tiết từng pha phát triển.

---

## Ghi nhận & Giấy phép / Credits & Disclaimer

- **Maintainer:** [akhoa1410](https://github.com/akhoa1410) (Unofficial Build)
- **Base:** Nokia X2 Stock `2.1.0.11` Deodexed (`RM-1013` / `ara`)
- **Typography:** Open Sans (Apache License 2.0)
- **Disclaimer:** Dự án cộng đồng phi lợi nhuận, không liên kết với Nokia/Microsoft. Người dùng tự chịu trách nhiệm sao lưu trước khi cài đặt.
