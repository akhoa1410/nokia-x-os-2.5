# Nokia X2 OS 2.5 Final (RM-1013 Stock 2.1 Base) — Tiến độ dự án

## Trạng thái tổng quan
- **Pha 0 — Khảo sát & bung mã nguồn nền Stock 2.1 đã Deodex**: **Hoàn thành**
- **Pha 1 — Nhận diện Nokia X OS 2.5 và Changelog trong Cài đặt**: **Hoàn thành**
- **Pha 2 — Phông chữ WP 8.1 và tối ưu độ mượt toàn hệ thống**: **Hoàn thành**
- **Pha 3 — Thiết kế lại bộ icon Pin, 2 SIM và Sóng mạng (`SystemUI`)**: **Hoàn thành**
- **Pha 4 — Nâng cấp Đa nhiệm & Nút Đa nhiệm ở đáy màn hình chính (`SystemUI` + `Launcher`)**: **Hoàn thành**
- **Pha U1-1 — Font WP 8.1 Static TTF toàn hệ thống (giữ `system_fonts.xml` gốc chống lỗi `libskia.so`)**: **Hoàn thành**
- **Pha U1-2 — Vẽ lại icon sóng 2 SIM, dấu × không SIM & Wi-Fi chuẩn WP 8.1 (`SystemUI`)**: **Hoàn thành**
- **Pha U1-3A — Gỡ tùy chọn lưới 6 cột & bỏ chữ "Đa nhiệm" ở đáy Home (`Settings` + `Launcher`)**: **Hoàn thành**
- **Pha U1-3B — Kéo-thả tự gộp nhóm ứng dụng (`AppsMenuFolder`) lưu DB bền vững (`Launcher`)**: **Hoàn thành**
- **Pha U1-4 — Rebrand `Nokia X2 OS 2.5 Update 1` & tách Changelog ra trang chính Cài đặt**: **Hoàn thành**
- **Pha U2-1 — Giãn sóng 2 SIM, căn tâm dọc Wi-Fi/Sóng/Pin & đồng bộ 100% Màn hình khóa (`SystemUI` + `Keyguard` + `framework-res`)**: **Hoàn thành**
- **Pha U2-2 — Công tắc hiển thị phần trăm pin tức thì (`Settings` + `SystemUI`)**: **Hoàn thành**
- **Pha U2-3 — Vá lỗi FC gộp nhóm, Folder 2×2 sát mép WP 8.1 & kéo-thả app từ nhóm ra Home (`Launcher`)**: **Hoàn thành**
- **Pha U2-4 — Cụm 2 nút tròn nổi góc dưới phải (`→` App List + Đa nhiệm) & cuộn không che Tile cuối (`Launcher`)**: **Hoàn thành**
- **Pha U2-5 — Trang Changelog `ScrollView` toàn văn & nâng nhận diện `Nokia X2 OS 2.5 Update 2` (`Settings` + `build.prop`)**: **Hoàn thành**
- **Pha U3-1 — Folder 2×2 ghép khít 0px, cụm 2 nút tròn WP 8.1 đưa vào Footer cuộn & hiệu ứng Turnstile/Zoom API 18 (`Launcher`)**: **Hoàn thành**
- **Pha U3-2 — App List đen tuyền `#000000`, thanh tìm kiếm phẳng 0dp, ô chữ cái accent `#1BA1E2` & công tắc tắt Fastlane (`Launcher`)**: **Hoàn thành**
- **Pha U3-3 — Action Center WP 8.1 nền đen `#000000` với 1 hàng 5 ô Quick Actions phẳng & thẻ thông báo tối (`SystemUI`)**: **Hoàn thành**
- **Pha U3-4 — Giao diện Settings Metro WP 8.1, tùy chọn tắt Fastlane / đồng hồ màn hình khóa & nâng nhận diện `Nokia X2 OS 2.5 Update 3` (`Settings` + `build.prop`)**: **Hoàn thành**
- **Pha U4-1 — Sửa triệt để đồng hồ Glance Screen mất phút (`104dp` dọc, `HH`/`h` + `mm`) & đồng bộ ngày số `dd/MM/yyyy` (`GlanceScreen` + `Keyguard`)**: **Hoàn thành**
- **Pha U4-2 — Phóng to cân đối icon Pin Màn hình khóa (~+25%, `fitCenter`) & thêm icon sóng Wi-Fi WP 8.1 kế bên (`Keyguard`)**: **Hoàn thành**
- **Pha U4-3 — Nới rộng tự nhiên 2 cột sóng SIM 1/SIM 2 (`3px` vạch / `3px` khe, `Y_BOTTOM=21`, tách rõ `×` và `1`/`2`) (`SystemUI`)**: **Hoàn thành**
- **Pha U4-4 — Hoàn thiện bộ 4 âm thanh WP 8.1, script dự phòng `gen_wp81_fallback_sounds.py` & bật âm thanh cắm sạc USB/AC trong `PowerUI` (`SystemUI`)**: **Hoàn thành**
- **Pha U4-5 — Cập nhật nhận diện bản dựng, Thông tin & Nhật ký thay đổi lên `Nokia X2 OS 2.5 Update 4` Pre-Final (`build.prop` + `WP81Settings` + `Settings` + `PROGRESS.md`)**: **Hoàn thành**
- **Mốc `v2.5-final` — Chốt phiên bản `Nokia X2 OS 2.5 Final` (`build.prop` + `WP81Settings` + `Settings`), đại tu trang giới thiệu tối giản `docs/` bằng ảnh chụp thật & đồng bộ `README.md`**: **Hoàn thành**
- **Lưu ý quy trình**: Tệp `AGENTS.md` chưa tồn tại trong thư mục gốc repository; toàn bộ thao tác Update 3 chỉ xử lý cục bộ trên mã nguồn đã giải nén (chưa build lại APK hay `git push`).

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

---

## Pha 2: Phông chữ WP 8.1 & Tối ưu độ mượt toàn hệ thống

### 1. Kiểm tra & bổ sung bộ font WP 8.1 chuẩn tiếng Việt (`100%`)
- Đã viết `scripts/check_vn_font.py` (sử dụng `fontTools`) kiểm tra 186 ký tự Latin & tiếng Việt chuẩn.
- Kết quả kiểm tra bộ `assets/fonts/selawk*.ttf` ban đầu: chỉ đạt `90/186` (`48.4%`), thiếu `96` ký tự tiếng Việt (`ĨĩŨũƠơƯư` và các nguyên âm mang dấu hỏi/ngã/nặng/mũ kép).
- Đã bổ sung bộ font tĩnh `OpenSans-*.ttf` (Apache 2.0, phong cách Humanist WP 8.1) vào `assets/fonts/` với 12 tệp trọng số (`Light`, `LightItalic`, `Regular`, `Italic`, `SemiBold`, `SemiBoldItalic`, `Bold`, `BoldItalic`, `Condensed{Regular,Italic,Bold,BoldItalic}`): kiểm tra bằng `python3 scripts/check_vn_font.py assets/fonts/OpenSans-*.ttf` đạt **`186/186` (`100.0%`)** trên toàn bộ 12 tệp.

### 2. Ánh xạ font & `system_fonts.xml` cho màn 480x800
- Ánh xạ vào `patch_out/ready/fonts/` (giữ nguyên `AndroidEmoji.ttf` và `DroidSansFallback.ttf` gốc):
  - `NokiaPureS40LATN_Lt.ttf`, `Roboto-Light.ttf`, `Roboto-Thin.ttf` ← `OpenSans-Light.ttf`
  - `Roboto-LightItalic.ttf`, `Roboto-ThinItalic.ttf` ← `OpenSans-LightItalic.ttf`
  - `NokiaPureS40LATN_Rg.ttf`, `Roboto-Regular.ttf` ← `OpenSans-Regular.ttf`
  - `NokiaPureS40LATN_Bd.ttf` ← `OpenSans-SemiBold.ttf` (thanh mảnh chuẩn WP 8.1 trên 480x800)
  - `Roboto-Italic.ttf` ← `OpenSans-Italic.ttf`
  - `Roboto-Bold.ttf` ← `OpenSans-Bold.ttf`
  - `Roboto-BoldItalic.ttf` ← `OpenSans-BoldItalic.ttf`
  - `RobotoCondensed-{Regular,Italic,Bold,BoldItalic}.ttf` ← `OpenSans-Condensed{Regular,Italic,Bold,BoldItalic}.ttf`
- Cập nhật `patch_out/ready/etc/system_fonts.xml` (đồng bộ về `src_mod/system/etc/system_fonts.xml`): bổ sung đủ 4 biến thể (`Rg`, `Bd`, `Italic`, `BoldItalic`) cho family mặc định `sans-serif` / `nokia pure` và tách `sans-serif-condensed` dùng bộ `RobotoCondensed-*.ttf`.

### 3. Tinh chỉnh animation & `integers.xml` trong `decompiled/framework-res/`
- Chỉnh 8 tệp trong `decompiled/framework-res/res/anim/` về thời lượng `150`–`180ms` với `@interpolator/decelerate_quint`:
  - `activity_open_enter.xml` (`160ms`/`180ms`), `activity_open_exit.xml` (`180ms`), `activity_close_enter.xml`, `activity_close_exit.xml` (`150ms` + `20ms` offset / `170ms`), `task_open_enter.xml` (`180ms` / `150ms` + `30ms` offset), `task_open_exit.xml` (`170ms`), `task_close_enter.xml` (`170ms`), `task_close_exit.xml` (`160ms`).
- Chỉnh `decompiled/framework-res/res/values/integers.xml`: `config_shortAnimTime=150`, `config_mediumAnimTime=220`.
- Build bằng `java -jar tools/apktool.jar b -c --use-aapt1 decompiled/framework-res` và căn chỉnh bằng `zipalign -f -v 4` (`Verification successful`) ra `patch_out/ready/framework/framework-res.apk` (`17M`).

### 4. Tinh chỉnh `patch_out/ready/build.prop` (Snapdragon 200 + 1 GB RAM)
- `dalvik.vm.heapstartsize=8m`, `dalvik.vm.heapgrowthlimit=96m`, `dalvik.vm.heapsize=256m` (cập nhật cả dòng `36m` cũ ở đầu tệp), `persist.sys.purgeable_assets=1`.
- `debug.sf.hw=1`, `persist.sys.ui.hw=1`, `windowsmgr.max_events_per_sec=90`, `ro.max.fling_velocity=12000`, `ro.min.fling_velocity=8000`.
- Đồng bộ toàn bộ tệp sửa sang `src_mod/framework-res/`, `src_mod/system/etc/system_fonts.xml`, `src_mod/system/build.prop`.

---

## Pha 3: Thiết kế lại bộ icon Pin, 2 SIM và Sóng mạng (`SystemUI`)

### 1. Quét & định danh bộ icon thực tế của Nokia X2 (`drawable-hdpi-v4/`)
- Kiểm tra `MSimNetworkController.smali`, `TelephonyIcons.smali`, `BatteryController.smali` và `msim_signal_cluster_view.xml`: xác định toàn bộ nhóm icon sử dụng trên thanh trạng thái Nokia X2 gồm cả nhóm chuẩn `stat_sys_*` và nhóm mở rộng của Nokia (`n_status_*`, `status_sim*`).
- Giữ nguyên toàn bộ `28` tệp `.9.png` trong `decompiled/SystemUI/res/drawable-hdpi-v4/`.

### 2. Sinh SVG & PNG phẳng chuẩn Windows Phone 8.1 (`scripts/gen_wp_icons.py`)
- Viết `scripts/gen_wp_icons.py` (sử dụng `cairosvg` + `Pillow`), lưu `84` bản vẽ nguồn SVG vào `assets/icons_svg/{battery,signal,sim,data}/` và xuất `84` tệp PNG RGBA đúng kích thước `WxH` vào `decompiled/SystemUI/res/drawable-hdpi-v4/`:
  - **Pin ngang (`32x26`)**: `stat_sys_battery_{0,15,28,43,57,71,85,100}.png`, `stat_sys_battery_charge_anim*.png` và `n_status_batterycharging_done.png` (viền mảnh sáng, chuyển đỏ `#E51400` ở mức `0%` và cam `#FA6800` ở mức `15%`, tia sét cyan `#00BCE4` viền tách nền khi sạc).
  - **Sóng mạng (`29x26` / `36x26` / `28x26`)**: `stat_sys_signal_{0..4}(_fully).png` (4 vạch bậc thang vuông cân đối: vạch trống mờ 30%, vạch bắt sóng trắng `#FFFFFF`), `stat_sys_signal_null.png`, `stat_sys_signal_flightmode.png`.
  - **SIM 1 / SIM 2 / Không SIM (`36x26`, `29x26`, `26x27`, `20x26`, `18x27`)**: `status_simone(_accent).png`, `status_simtwo(_accent).png`, `status_nosim.png`, `stat_sys_no_sim.png`, `stat_sys_no_sim{1,2}_new.png`, `status_sim_offline.png`, `n_status_locked_sim.png`.
  - **Mạng & luồng dữ liệu**: `stat_sys_data_{connected,fully_connected}_{e,g,3g,h,1x,4g,lte,roam}.png` (`8x11`/`9x11`/`16x11`/`30x27`), `n_status_network_mode_h_plus(_accent).png` (`16x11`), `n_status_network_*.png` (`29x26`/`36x26`), và `n_status_data_{1..4}.png`, `n_status_data_sim{1,2}_{1..4}.png` (`26x26`).

### 3. Biên dịch & Lưu trữ nguồn
- Biên dịch thử `decompiled/SystemUI` bằng `java -jar tools/apktool.jar b -c` và `zipalign -f -v 4` (`Verification successful`) ra `patch_out/ready/app/SystemUI.apk` (`2,7M`).
- Đã chép `84` PNG sửa vào `src_mod/SystemUI/res/drawable-hdpi-v4/`, giữ nguyên script tại `scripts/gen_wp_icons.py` và SVG gốc tại `assets/icons_svg/`.

---

## Pha 4: Nâng cấp Đa nhiệm & Nút Đa nhiệm ở đáy màn hình chính

### 1. Vuốt đóng nhẹ/nhạy trên từng thẻ đa nhiệm (`SystemUI`)
- Tinh chỉnh `SwipeHelper.smali`: giảm `SWIPE_ESCAPE_VELOCITY` về `45.0f`, rút ngắn `DEFAULT_ESCAPE_ANIMATION_DURATION` (`140ms`), `MAX_ESCAPE_ANIMATION_DURATION` (`220ms`), `snapChild` (`150ms`) và hạ ngưỡng khoảng cách vuốt đóng thẻ xuống `25%` (`0.25`).
- Rút ngắn hoạt ảnh mở/đóng trình đa nhiệm trong `decompiled/SystemUI/res/anim/` (`recent_app_delete.xml` `140ms`; `recents_launch_from_launcher_{enter,exit}.xml`, `recents_return_to_launcher_{enter,exit}.xml`, `wallpaper_recents_launch_from_launcher_{enter,exit}.xml` `150ms` với `@android:interpolator/decelerate_quint`).
- Tích hợp `SwipeHelper$Callback` vào `NokiaRecentsHorizontalScrollView.smali` (hướng dọc `1`, `onInterceptTouchEvent`, `onTouchEvent`, `getChildAtPosition`, `canChildBeDismissed`, `onBeginDrag`, `onDragCancelled`, reset `translationY` trong `onChildDismissed`) để hỗ trợ vuốt lên/xuống đóng trực tiếp từng thẻ trên màn hình dọc của Nokia X2 bên cạnh nút `X`.

### 2. Nút Xóa tất cả (Clear All) + RAM trống + Toast giải phóng RAM (`SystemUI`)
- Bổ sung thanh đáy `recents_footer` (`48dp`) vào `res/layout/status_bar_recent_panel.xml` và `res/layout-land/status_bar_recent_panel.xml` gồm nhãn hiển thị RAM trống/tổng (`@id/recents_ram_info`) và nút phẳng WP cyan `@id/recents_clear_all` (`res/drawable/recents_clear_all_btn_bg.xml`).
- Bổ sung ID (`recents_footer`, `recents_ram_info`, `recents_clear_all`) và chuỗi song ngữ Anh/Việt (`recents_clear_all`, `recents_ram_info_format`, `recents_ram_freed_toast`, `recents_ram_cleared_toast`) vào `values/ids.xml`, `values/strings.xml`, `values-vi/strings.xml` và `values/public.xml`.
- Cập nhật `RecentsPanelView.smali` (cùng `RecentsPanelView$3.smali`, `RecentsPanelView$4.smali`, `RecentsPanelView$5.smali`):
  - `updateRamInfo()` đọc `ActivityManager.MemoryInfo` (`availMem` / `totalMem` theo MB) cập nhật khi mở Recents, sau khi vuốt thẻ (`250ms` delay) và thay đổi danh sách tác vụ.
  - `clearAllTasks()` đo `availMem` trước khi dọn, gọi `RecentTasksLoader.remove` + `ActivityManager.removeTask(..., 1)` cho toàn bộ tác vụ, đóng panel (`dismissAndGoBack()`) và hiển thị `Toast` sau `250ms` báo lượng RAM đã giải phóng (`Đã giải phóng %1$d MB RAM (Trống: %2$d MB)`).

### 3. Nút Đa nhiệm gọn ở đáy màn hình chính (`Launcher`)
- Tạo icon phẳng `res/drawable-hdpi-v4/ic_home_recents.png` (`24x24`) và nền selector `res/drawable/home_recents_btn_bg.xml`.
- Thêm thanh đáy gọn chứa nút `@id/home_recents_btn` (`Đa nhiệm` / `Recents`) vào `res/layout/page_apps_menu.xml` (đặt `FolderView` với `layout_height="0.0dip"`, `layout_weight="1.0"`).
- Cập nhật `AppsMenuPage.smali` triển khai `View$OnClickListener` mở thẳng `com.android.systemui` / `com.android.systemui.recent.RecentsActivity` với action `com.android.systemui.recent.action.TOGGLE_RECENTS` và flags `0x10800000`.

### 4. Biên dịch, căn chỉnh & đồng bộ nguồn
- Biên dịch và `zipalign -f -v 4` (`Verification successful`):
  - `patch_out/ready/app/SystemUI.apk` (`2,7M`)
  - `patch_out/ready/app/Launcher.apk` (`726K`)
- Đồng bộ toàn bộ `20` tệp sửa của `SystemUI` sang `src_mod/SystemUI/` và `8` tệp sửa của `Launcher` sang `src_mod/Launcher/`.

---

## Nokia X2 OS 2.5 Update 1 (Maintainer: `akhoa1410 (Unofficial)`)

### Pha U1-1: Font WP 8.1 Static TrueType toàn hệ thống (an toàn `libskia.so`)
- Kiểm định Python bắt buộc cho `assets/fonts/`: phát hiện `selawk*.ttf` chỉ có `38/134` glyph tiếng Việt (thiếu `ơư` và dấu kép — không đạt); chọn bộ **`OpenSans-*.ttf`** Static TrueType (`00010000`, `fvar=False`, `CFF=False`, đủ `134/134` dấu tiếng Việt + `€₫—–…•°×÷©®™`).
- Ánh xạ **19/19** tệp `.ttf` PASS (`17` tệp trong `patch_out/ready/fonts/` gồm `NokiaPureS40LATN_{Rg,Bd,Lt}.ttf`, `Roboto-*.ttf`, `RobotoCondensed-*.ttf`, `DroidSans.ttf`, `DroidSans-Bold.ttf` + `2` tệp trong `decompiled/SystemUI/assets/fonts/AndroidClock{,2}.ttf`).
- **Xóa `patch_out/ready/etc/system_fonts.xml`** để giữ nguyên 100% `system_fonts.xml` gốc của Nokia X2, triệt tiêu rủi ro SIGSEGV `libskia.so`.

### Pha U1-2: Vẽ lại icon sóng 2 SIM, không SIM & Wi-Fi chuẩn WP 8.1 (`SystemUI`)
- Tạo script `scripts/gen_wp81_status_icons.py` (Pillow, RGBA căn pixel đúng `WxH` gốc, `#FFFFFF` đạt / `#66FFFFFF` chưa đạt) và xuất ảnh xem trước 4× tại `assets/preview_status_icons.png`.
- Cập nhật **298 PNG** trong `decompiled/SystemUI/res/drawable-*/` (`drawable-hdpi-v4`: 254, `drawable-ldrtl-hdpi-v4`: 12, `drawable-ldrtl-sw720dp-hdpi-v13`: 11, `drawable-sw720dp-hdpi-v13`: 21):
  - Cột sóng thường & 2 SIM bậc thang đứng gọn sắc nét, bỏ khung SIM thô, chỉ số `1`/`2`/`1R`/`2R` tinh tế ở góc trên trái.
  - Trạng thái chưa lắp SIM / null / offline: 4 vạch mờ + dấu **`×`** trắng sắc nét góc trên trái.
  - Icon Wi-Fi: chấm đáy + 3 vòng cung đồng tâm bo đều (gỡ màu xanh Holo bản `_fully`).
- Giữ nguyên 100% **55/55** icon Pin (`*batt*.png`).

### Pha U1-3A: Gỡ tùy chọn lưới 6 cột & nút Đa nhiệm gọn chỉ icon
- `decompiled/Settings/`: gỡ hoàn toàn `home_grid_columns` / `nokia_home_grid_columns` khỏi `display_settings.xml`, `DisplaySettings.smali`, `values/arrays.xml`, `values-vi/arrays.xml`, `values/strings.xml`, `values-vi/strings.xml`.
- `decompiled/Launcher/`: cố định 4 cột mặc định trong `HomeConfig.smali` (`getGridColumns=4`, `getGridMenuMargin=0x7f07001c`, `getTileCellSize=0x7f07001e`, `getTileHalfGap=0`); thay `TextView` chữ `"Đa nhiệm"` ở `page_apps_menu.xml` bằng `ImageView` căn giữa chỉ icon (`48×30dp`, `@drawable/ic_home_recents`).
- Giữ nguyên 100% hoạt ảnh 140ms `DecelerateInterpolator` trong `MenuGridView$6.smali`.

### Pha U1-3B: Kéo-thả tự gộp nhóm ứng dụng (`Launcher`)
- `AppsMenuContent.smali`: thêm `mergeIntoFolder(IIILjava/lang/String;)I` chạy trong SQLite transaction an toàn (`CONFLICT_IGNORE = 4`): thả app (`type=1`) vào app khác tự tạo `AppsMenuFolder` (`type=5`, `w=1, h=1, available=1`) tại vị trí/màu ô đích và gán cả 2 app vào `folderitems` (`pos_x = -1, pos_y = -1` trong `content`); thả vào folder sẵn có (`type=5`) thêm trực tiếp vào `folderitems`.
- `MenuGridView.smali`: thêm `findMergeTarget(II)` (vùng tâm 50%×50%, bỏ qua Widget/mép màn hình) và `mergeItemsIntoFolder(...)` (gỡ view trước khi phát `notifyChanged(3, -1)` để `updatePositions()` không ghi đè DB và `clearCache=true` cập nhật ảnh xem trước nhóm tức thì). Lệch ra cạnh/khoảng trống vẫn giữ sắp xếp mượt 140ms.

### Pha U1-4: Nhận diện `Nokia X2 OS 2.5 Update 1` & Changelog độc lập
- `patch_out/ready/build.prop`: cập nhật `ro.product.platform=Nokia X2 OS 2.5 Update 1`, thêm `ro.rom.version` và `ro.rom.maintainer=akhoa1410 (Unofficial)`.
- `decompiled/Settings/`:
  - Đổi `process_kernel_label` sang `Nokia X2 OS 2.5 Update 1` (Anh/Việt).
  - Gỡ `rom_changelog` khỏi `res/xml/device_info_settings.xml`.
  - Tách **Nhật ký thay đổi (Changelog)** thành mục độc lập trên trang chính Cài đặt (`res/xml/settings_headers.xml` → `com.android.settings.ChangelogSettings` + `res/xml/rom_changelog_settings.xml`, không sửa `AndroidManifest.xml`), trình bày đầy đủ từ `2.5 Update 1` đến `2.5 RC1` (song ngữ Anh/Việt, sửa ghi chú font chính xác là Open Sans).

---

## Nokia X2 OS 2.5 Update 2 (Maintainer: `akhoa1410 (Unofficial)`)

### Pha U2-1: Giãn tự nhiên sóng 2 SIM, căn tâm dọc & đồng bộ Màn hình khóa
- Nâng cấp `scripts/gen_wp81_status_icons.py`: đo động mốc chuẩn `stat_sys_battery_100.png` (`32×26`, `bbox=(1, 5, 29, 21)`, `h=16`, `center_y=13.00`), dùng `Image.BOX` triệt tiêu viền mờ Lanczos.
- Thiết kế lại icon sóng 2 SIM (`59×27`, `77×27`), `no_sim` (`26×27`, `18×27`, `20×26`, `36×26`, `38×27`) và Wi-Fi (`30×26`) đạt `top=5, bottom=21, center_y=13.00` khớp tuyệt đối mốc Pin.
- Đồng bộ `android:layout_gravity="center_vertical"` trong `signal_cluster_view.xml`, `status_bar.xml`, `msim_status_bar.xml` (xóa `paddingTop="4.0dip"` ở `wifi_combo_ex`), và `msim_signal_cluster_view.xml`.
- Xuất **367 PNG** đúng `WxH`: `SystemUI` (`299`), `Keyguard` (`17` pin/sạc màn hình khóa), `framework-res` (`51` pin dọc, CDMA/EVDO, Wi-Fi/WiMAX). Cập nhật `assets/preview_status_icons.png` với dải gióng tâm ngang `[Wi-Fi] [Sóng 2 SIM] [Pin]`.

### Pha U2-2: Hiển thị phần trăm pin tùy chọn tức thì (`Settings` + `SystemUI`)
- `Settings`: thêm `CheckBoxPreference` (`show_battery_percent`) vào `display_settings.xml` và `DisplaySettings.smali`, lưu `Settings.System` khóa `nokia_show_battery_percent` (`0`/`1`).
- `SystemUI`: thêm `TextView` `@id/battery_percent_text` sát trái icon Pin trong `status_bar.xml` & `msim_status_bar.xml`; gắn `BatteryController$PercentObserver` (`ContentObserver`) trong `BatteryController.smali` và `attachPercentView` trong `NokiaBaseStatusBar.smali` / `PhoneStatusBar.smali` (cập nhật ngay cả màn hình chính lẫn màn hình khóa).

### Pha U2-3: Vá lỗi FC gộp nhóm, Folder 2×2 sát mép WP 8.1 & kéo-thả ra màn hình chính (`Launcher`)
- Phân tích `logs/launcher_fc.txt`: vá lỗi `NullPointerException` tại `ViewGroup.dispatchDraw(ViewGroup.java:2930)` bằng cách reset `activeItemIndex = -1` trước `removeView`, thêm kiểm tra biên `getChildDrawingOrder` & `removeRow` trong `MenuGridView.smali`, và xác minh `type` trực tiếp trong DB ở `AppsMenuContent.mergeIntoFolder`.
- Làm lại `view_item_folder.xml` & `AppsMenuFolder.drawFolderThumbnails`: lưới 2×2 (và 3×2 tile rộng) bung kín sát mép với khe mảnh `3px` chuẩn WP 8.1, xử lý sạch 1–3 app.
- Thêm `AppsMenuContent.extractFromFolderToHome` và kéo-thả vượt khung `FolderPopup.smali` ra thẳng màn hình chính (lưu DB bền vững, tự giải thể nhóm nếu chỉ còn 1 app).

### Pha U2-4: Cụm 2 nút tròn nổi WP 8.1 & cuộn không che Tile cuối (`Launcher`)
- Đổi `page_apps_menu.xml` sang `RelativeLayout` với 2 nút tròn `38×38dp` nổi góc dưới phải (`home_recents_btn_bg.xml` `<shape android:shape="oval">` API 18): nút trái `→` (`ic_home_applist.png`) gọi `LauncherActivity.openAppList()` mở mượt `AppsListFragment`, nút phải mở Đa nhiệm.
- Đặt `paddingBottom="76.0dip"` và `clipToPadding="false"` trên `CustomScrollView` trong `view_folder.xml` để hàng Tile cuối cuộn thoáng hoàn toàn trên 2 nút tròn.

### Pha U2-5: Trang Changelog cuộn toàn văn & nhận diện `Nokia X2 OS 2.5 Update 2`
- Tạo `decompiled/Settings/res/layout/rom_changelog_view.xml` (`ScrollView` + `TextView` đa dòng không cắt chữ) và sửa `ChangelogSettings.smali` kế thừa `android.app.Fragment`, inflate trực tiếp layout mới (không đụng `AndroidManifest.xml`).
- Cập nhật song ngữ Anh/Việt (`strings.xml`, `values-vi/strings.xml`) và `patch_out/ready/build.prop` sang `Nokia X2 OS 2.5 Update 2`, giữ đầy đủ lịch sử `2.5 Update 1` và `2.5 RC1`.


---

## Mốc `v2.5-final` — Nokia X2 OS 2.5 Final (Maintainer: `akhoa1410`)

- **Chốt nhận diện bản dựng:** Cập nhật `patch_out/ready/build.prop` (`ro.product.platform`, `ro.rom.version`, `ro.rom.maintainer=akhoa1410`), `native_apps/WP81Settings/` (`AndroidManifest.xml`, `MainActivity.java`, `AboutActivity.java`, `ChangelogActivity.java`, `SettingsTheme.java`) và `decompiled/Settings/res/values{,-vi}/strings.xml` sang **`Nokia X2 OS 2.5 Final`** (loại bỏ toàn bộ nhãn RC / Pre-Final / Update 4 trong giao diện Thông tin & Nhật ký thay đổi).
- **Đại tu trang giới thiệu `docs/`:** Xóa sạch mã nguồn simulator tương tác cũ; thiết kế lại `docs/index.html`, `docs/style.css` theo phong cách Metro phẳng tối giản (`#000000` / `#0078D7`), hiển thị 5 ảnh chụp màn hình thật `480×800` trong `docs/screenshots/` (`home.png`, `applist.png`, `settings.png`, `action_center.png`, `lockscreen.png`) kèm lightbox xem ảnh lớn gọn nhẹ trong `docs/app.js`.
- **Đồng bộ `README.md`:** Cập nhật toàn bộ tiêu đề, bảng thông số, hàng ảnh chụp thực tế, link trang giới thiệu, link tải duy nhất bản **2.5 Final** và hướng dẫn flash TWRP.
- **Giữ nguyên thành phần đã ổn định:** Không sửa logic của `WP81Launcher`, `SystemUI`, `Keyguard`; không tự build lại APK hay chạy lệnh `git`.
