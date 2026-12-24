# DIVINE UI (Steal An Egg v5.30)

Bộ project chia folder cho Antigravity / IDE, gồm giao diện dark-mode theo ảnh tham chiếu, module Auto Train (Treadmill) theo người chơi, bộ đọc dữ liệu `Pen`/`StoredEggs`/`Inventory`/`Packages.Net`, và file bundle chạy nhanh trên executor.

## Cấu trúc thư mục
- `antigravity.json`: cấu hình project
- `src/init.lua`: entry point
- `src/core/ThemeManager.lua`: 8 theme màu (`Nightfall`, `Moonstone`, `Stardust`, `Eclipse`, `NebulaRose`, `Polaris`, `Comet`, `Dawnlight`)
- `src/core/ConfigManager.lua`: lưu/đọc config JSON
- `src/core/NetReader.lua`: parse attribute & listener `Packages.Net`
- `src/features/AutoTrain.lua`: auto train theo `Base<n>.Treadmill.Belt` + debounce
- `src/features/ServerTools.lua`: hop/rejoin/join Job ID/copy Job ID
- `src/features/WebhookNotifier.lua`: gửi Discord webhook
- `src/features/OptimizeTools.lua`: tối ưu đồ họa, FPS, 3D rendering, ẩn pet/trứng
- `dist/divine_bundle.lua`: bản gộp 1 file để paste vào executor
