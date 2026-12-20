# Nokia X2 OS 2.5 Final

Bản ROM tùy biến phong cách **Windows Phone 8.1** dành cho **Nokia X2 Dual SIM (RM-1013)** trên nền Stock `2.1.0.11` Deodex (Android 4.3, API 18).

- **Trang giới thiệu:** https://akhoa1410.github.io/nokia-x-os-2.5/
- **Tải bản dựng duy nhất (Final 2.5 — Full ROM & Patch):** https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest
- **Báo lỗi / Góp ý:** https://github.com/akhoa1410/nokia-x-os-2.5/issues

---

## Ảnh chụp màn hình thực tế

| Màn hình chính WP 8.1 | Danh sách ứng dụng & Tìm kiếm | Cài đặt giao diện Pivot | Action Center & Độ sáng | Màn hình khóa & Glance |
| :---: | :---: | :---: | :---: | :---: |
| ![Màn hình chính WP 8.1](docs/screenshots/home.png) | ![Danh sách ứng dụng & Tìm kiếm](docs/screenshots/applist.png) | ![Cài đặt giao diện Pivot](docs/screenshots/settings.png) | ![Action Center & Độ sáng](docs/screenshots/action_center.png) | ![Màn hình khóa & Glance](docs/screenshots/lockscreen.png) |

---

## Thông số thiết bị & bản dựng

| Thuộc tính | Giá trị |
| :--- | :--- |
| **Tên ROM** | `Nokia X2 OS 2.5 Final` |
| **Thiết bị hỗ trợ** | Nokia X2 Dual SIM (`RM-1013`, codename `ara`, board `MSM8610`) |
| **Phần cứng mục tiêu** | Qualcomm Snapdragon 200 · `1 GB RAM` · `480×800` |
| **Hệ điều hành nền** | Android `4.3` (API `18`), `JLS36C`, Stock `2.1.0.11` Deodex |
| **Maintainer** | [akhoa1410](https://github.com/akhoa1410) |

---

## Tính năng chính

- **Launcher & Tile WP 8.1:** Lưới Start 4 cột với 3 cỡ Tile (`1×1`, `2×2`, `4×2`), Live Folder ghép khít `0px` bung tại chỗ, kéo-thả ra màn hình chính, Parallax Wallpaper `0.4×` và chuyển cảnh 3D Turnstile.
- **App List & Tìm kiếm:** Nền đen tuyền phẳng, thanh tìm kiếm `0dp` hỗ trợ tiếng Việt không dấu, bảng Jump List chữ cái và tùy chọn tắt Fastlane.
- **WP81Settings:** Giao diện Pivot (`hệ thống` ↔ `ứng dụng`), bảng 20 màu Accent động, công tắc phẳng, trang Thông tin và Nhật ký thay đổi riêng.
- **Action Center:** Bảng thông báo nền đen với 5 ô Quick Actions phẳng, thanh chỉnh độ sáng mượt kèm dấu tích Tự động, nút `tất cả cài đặt` và `xóa tất cả`.
- **Thanh trạng thái, Màn hình khóa & Glance:** Đồng bộ đồng hồ `HH:mm`, ngày số `dd/MM/yyyy`, icon Wi-Fi WP 8.1, Pin sạc cân đối, 2 cột sóng SIM tách thoáng và công tắc hiện `%` pin tức thì.
- **Âm thanh & Tối ưu:** Bộ 4 âm thanh WP 8.1 gốc (Khóa, Mở khóa, Cắm sạc, Pin yếu), âm thanh cắm sạc USB/AC trong PowerUI, bộ font Static TrueType đủ dấu tiếng Việt, đa nhiệm vuốt dọc kèm nút Xóa tất cả báo RAM và tối ưu hoạt ảnh `150–180ms` cho 1 GB RAM.

---

## Hướng dẫn Flash qua TWRP

> **Lưu ý:** Luôn tạo bản sao lưu TWRP (`Boot` + `System` + `Data`) trước khi flash. Chỉ dùng cho **Nokia X2 Dual SIM (RM-1013)**.

### 1. Patch Update (Nâng cấp giữ dữ liệu)
Dành cho máy đang chạy **Stock 2.1.0.11** hoặc bản Nokia X2 OS 2.5 cũ hơn.

1. Chép file **Patch Update ZIP** tải từ [Releases](https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest) vào thẻ nhớ microSD.
2. Vào **TWRP** → `Install` → chọn file Patch ZIP → vuốt để flash.
3. Chọn `Wipe Cache / Dalvik` (không wipe Data).
4. Chọn `Reboot System` (khởi động mất 1–3 phút).

### 2. Full ROM (Cài sạch)
Cài mới toàn bộ hệ thống — sẽ xóa dữ liệu người dùng.

1. Sao lưu dữ liệu cá nhân và chép file **Full ROM ZIP** tải từ [Releases](https://github.com/akhoa1410/nokia-x-os-2.5/releases/latest) vào thẻ nhớ microSD.
2. Vào **TWRP** → `Wipe` → `Advanced Wipe` → chọn `Dalvik Cache`, `System`, `Data`, `Cache` → vuốt để xóa.
3. Chọn `Install` → chọn file Full ROM ZIP → vuốt để flash.
4. Chọn `Reboot System` (lần đầu khởi động mất 2–5 phút).

---

## Ghi nhận

- **Maintainer:** [akhoa1410](https://github.com/akhoa1410)
- **Nền tảng:** Nokia X2 Stock `2.1.0.11` Deodex (`RM-1013`)
- Dự án cộng đồng phi lợi nhuận, không liên kết với Nokia/Microsoft. Người dùng tự chịu trách nhiệm sao lưu trước khi cài đặt.
