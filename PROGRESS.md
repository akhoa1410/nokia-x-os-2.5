# Nokia X OS 2.5 (RM-1013 Stock 2.1 Base) — Tiến độ dự án

## Trạng thái tổng quan
- **Pha 0 — Khảo sát & bung mã nguồn nền Stock 2.1 đã Deodex**: **Hoàn thành**
- **Pha 1 — Nhận diện Nokia X OS 2.5 và Changelog trong Cài đặt**: **Hoàn thành**
- **Lưu ý quy trình**: Tệp `AGENTS.md` chưa tồn tại trong thư mục gốc repository tại thời điểm thực hiện Pha 0; toàn bộ thao tác chỉ xử lý cục bộ trên mã nguồn ROM đã giải nén (không chạm thiết bị).

---

## Pha 0: Khảo sát & Decompile nền Stock 2.1

### 1. Thông tin bản ROM nền (`rom_work/system/build.prop`)
- **Phiên bản phần mềm**: `apps.setting.product.outswver=2.1.0.11`
- **Android / Build**: `4.3` (SDK `18`), `ro.build.id=JLS36C`, incremental `394`, build date `Fri Aug 15 11:25:12 EEST 2014`
- **Thiết bị / Bo mạch**: `ro.product.brand=Nokia`, `ro.product.board=MSM8610`, `ro.product.product=ara`
- **Kiểm tra Deodex**:
  - `rom_work/system/app/`: `97` tệp `.apk` (không có thư mục `priv-app/`, không có `.apk` trong `vendor/`).
  - `rom_work/system/framework/`: `43` tệp `.jar` và `1` tệp `.apk`.
  - Tổng số tệp `.odex` còn lại trong `rom_work/system/`: `0`.

### 2. Nạp Framework vào Apktool
- Danh sách `.apk` trong `rom_work/system/framework/`: chỉ có `framework-res.apk`.
- Đã chạy `java -jar tools/apktool.jar if rom_work/system/framework/framework-res.apk` (Apktool `2.9.3`).
- Kết quả: cài đặt thành công vào `/home/ankhoa/.local/share/apktool/framework/1.apk`.

### 3. Định danh và Decompile 5 tệp mục tiêu vào `decompiled/`

| Thành phần | Đường dẫn nguồn | Package / Định danh (`AndroidManifest.xml`) | Thư mục đã decompile | Trạng thái |
| :--- | :--- | :--- | :--- | :--- |
| Home Launcher (Tiles/Fastlane) | `rom_work/system/app/Launcher.apk` | `com.nokia.homescreen` (`.LauncherActivity`, `HOME`/`LAUNCHER`, `.fastlane.provider.FastlaneProvider`) | `decompiled/Launcher/` | Hoàn thành |
| System UI | `rom_work/system/app/SystemUI.apk` | `com.android.systemui` | `decompiled/SystemUI/` | Hoàn thành |
| Settings | `rom_work/system/app/Settings.apk` | `com.android.settings` | `decompiled/Settings/` | Hoàn thành |
| Framework Resources | `rom_work/system/framework/framework-res.apk` | `android` | `decompiled/framework-res/` | Hoàn thành |
| Android Policy | `rom_work/system/framework/android.policy.jar` | `classes.dex` (`smali/` & `original/`) | `decompiled/android.policy/` | Hoàn thành |

### 4. Khảo sát hệ thống Font

#### Danh sách font trong `rom_work/system/fonts/` (`97` mục, tổng `47M`)
- **Nokia Pure S40**: `NokiaPureS40LATN_Rg.ttf`, `NokiaPureS40LATN_Bd.ttf`, `NokiaPureS40LATN_Lt.ttf` cùng các biến thể ngôn ngữ (`ARAB`, `ARMN`, `BENG`, `CYRL`, `DEVA`, `ETHI`, `GEOR`, `GREK`, `HANS`, `HANT`, `HEBR`, `KHMR`, `KNDA`, `SINH`, `TAML`, `THAI`).
- **Roboto**: `Roboto-Regular.ttf`, `Roboto-Bold.ttf`, `Roboto-Italic.ttf`, `Roboto-BoldItalic.ttf`, `Roboto-Light.ttf`, `Roboto-LightItalic.ttf`, `Roboto-Thin.ttf`, `Roboto-ThinItalic.ttf`, `RobotoCondensed-{Regular,Bold,Italic,BoldItalic}.ttf`.
- **Droid**: `DroidSans.ttf` (symlink -> `Roboto-Regular.ttf`), `DroidSans-Bold.ttf` (symlink -> `Roboto-Bold.ttf`), `DroidSansMono.ttf`, `DroidSerif-{Regular,Bold,Italic,BoldItalic}.ttf`, `DroidSansFallback.ttf`, `DroidNaskh-Regular.ttf`, `DroidNaskhUI-Regular.ttf`, các font vùng `DroidSans*`.
- **Noto Sans & Khác**: `NotoSans{Bengali,Gujarati,Kannada,Malayalam,Telugu}{UI,}-{Regular,Bold}.ttf`, `AndroidClock*.ttf`, `Clockopia.ttf`, `AndroidEmoji.ttf`, `NanumGothic.ttf`, `MTLmr3m.ttf`, `Quivira.ttf`, `Zawgyi-One.ttf`, `lohit_or.ttf`, `lohit_pa.ttf`.

#### Cấu hình `rom_work/system/etc/system_fonts.xml`
- **`sans-serif`** (default family; gồm `sans-serif`, `arial`, `helvetica`, `tahoma`, `verdana`, `nokia pure`, `sans-serif-condensed`): ánh xạ tới `NokiaPureS40LATN_Rg.ttf` và `NokiaPureS40LATN_Bd.ttf`.
- **`sans-serif-light`**: `Roboto-Light.ttf`, `Roboto-LightItalic.ttf`.
- **`sans-serif-thin`**: `Roboto-Thin.ttf`, `Roboto-ThinItalic.ttf`.
- **`serif`**: `DroidSerif-Regular.ttf`, `DroidSerif-Bold.ttf`, `DroidSerif-Italic.ttf`, `DroidSerif-BoldItalic.ttf`.
- **`Droid Sans`**: `DroidSans.ttf`, `DroidSans-Bold.ttf`.
- **`monospace`**: `DroidSansMono.ttf`.
- *(Ghi chú: Thư mục `rom_work/system/etc/fallback_fonts.xml` cũng tồn tại song song; `assets/fonts/` đã chứa bộ font `selawk*.ttf` sẵn sàng cho pha thay font.)*

---

## Pha 1: Nhận diện Nokia X OS 2.5 & Changelog trong Cài đặt

### 1. Rebrand `build.prop` & `Settings` strings
- Đã sao chép `rom_work/system/build.prop` sang `patch_out/ready/build.prop` và đổi `ro.product.platform=Nokia X software platform 2.1` → `ro.product.platform=Nokia X OS 2.5` (giữ bản sao nguồn tại `src_mod/system/build.prop`).
- Đã cập nhật `process_kernel_label` trong `decompiled/Settings/res/values/strings.xml` và `decompiled/Settings/res/values-vi/strings.xml` từ `Nokia X software platform` → `Nokia X OS 2.5`.

### 2. Thông tin phát triển & Changelog lồng trực tiếp (`device_info_settings.xml`)
- Chỉnh sửa `decompiled/Settings/res/xml/device_info_settings.xml` (không chạm `AndroidManifest.xml`):
  - Ngay dưới mục `platform_version` (`Nokia X OS 2.5`), bổ sung mục `rom_maintainer`:
    - Tiêu đề: `Phát triển / Bản dựng` (`Maintainer / Build`)
    - Nội dung: `akhoa1410 (Unofficial)`
  - Bổ sung `<PreferenceScreen>` lồng trực tiếp `rom_changelog` mang tên `Nhật ký cập nhật (Changelog 2.5)` (`Changelog (v2.5)`), gồm thông tin bản dựng `akhoa1410` và 5 nhóm nâng cấp:
    1. `Hiệu năng & Hoạt ảnh 1 GB RAM` (`Performance & 1 GB RAM Animations`)
    2. `Nút Đa nhiệm + Xóa tất cả RAM` (`Recents Button & Clear All RAM`)
    3. `Lưới Tiles 4/6 cột mượt chuẩn WP` (`Smooth 4/6-Column Tile Grid`)
    4. `Phông chữ WP 8.1 tiếng Việt` (`WP 8.1 Vietnamese Typography`)
    5. `Bộ icon Pin / 2 SIM / Sóng mới` (`New Battery / Dual SIM / Signal Icons`)

### 3. Đóng gói & Lưu trữ nguồn chỉnh sửa
- Biên dịch `decompiled/Settings` bằng `java -jar tools/apktool.jar b -c` và căn chỉnh bằng `zipalign -f -v 4` (`Verification successful`) ra `patch_out/ready/app/Settings.apk` (`16M`).
- Đã đồng bộ các tệp đã sửa sang:
  - `src_mod/Settings/res/values/strings.xml`
  - `src_mod/Settings/res/values-vi/strings.xml`
  - `src_mod/Settings/res/xml/device_info_settings.xml`
  - `src_mod/system/build.prop`
