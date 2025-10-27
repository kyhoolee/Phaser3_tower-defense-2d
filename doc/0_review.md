# Tổng quan dự án

## Giới thiệu về project
- `typescript-tower-defense-2d` là một game tower defense 2D được xây dựng bằng Phaser 3 + TypeScript, bundler Webpack 5 và Matter.js để xử lý vật lý.
- Trò chơi tải sẵn bản đồ từ Tiled, sprite atlas cho kẻ địch/tháp/dựng hình, đồng thời kích hoạt các plugin `phaser-matter-collision-plugin` và `AnimatedTiles` để quản lý va chạm và hoạt ảnh gạch động.
- Kiến trúc chia thành hai scene chính: `GameScene` phụ trách gameplay cốt lõi và `OverlayScene` hiển thị HUD, nút điều khiển và các thông số (tiền, máu, wave).

## Khung logic chính
- Khởi tạo game (`src/game.ts`): định nghĩa cấu hình Phaser (kích thước canvas 2560×1408, vật lý Matter, FPS 30), đăng ký plugin và nạp `GameScene`, `OverlayScene`.
- Tải tài nguyên (`src/lib/Loader.ts`): gom logic load atlas, tilemap, metadata (wavedata/mapdata) và tạo animation key cho sprite.
- Gameplay loop (`src/scenes/GameScene.ts`):
  - Khi create: dựng tilemap qua `Utils.renderMap`, đọc `mapdata` để xác định điểm spawn/goal và path di chuyển; khởi tạo HUD, icon kéo-thả tháp.
  - `update`: spawn `Scorpion`/`Larvae` luân phiên, cập nhật danh sách `AutoRemoveList` cho enemies/projectiles, vòng qua các tháp đã đặt để bắn.
  - Xử lý va chạm: đăng ký collider giữa projectiles và enemies, trừ máu, sinh hiệu ứng nổ, xóa đạn; trừ máu người chơi khi enemy tới đích.
  - Quản lý tiền/máu/wave thông qua các sự kiện `updateMoney`, `updateHealth`, `updateWave` bắn sang OverlayScene.
- UI Scene (`src/scenes/OverlayScene.ts`): nạp icon HUD, dựng frame trang trí, đăng ký lắng nghe sự kiện từ `GameScene`, tạo các nút Pause/Settings.
- Tháp (`src/objects/Tower.ts` + `src/objects/towers/*`): lớp trừu tượng lo state tháp (cấp độ, menu nâng cấp/bán, animation xây dựng), khóa mục tiêu gần nhất qua `getNearestBloon`, sinh projectile theo cấu hình `TowerParams` từng cấp. Ví dụ `CrossBow` bắn arrow đơn/đôi/ba theo cấp.
- Biểu tượng kéo-thả (`src/objects/TowerIcons.ts` + `src/objects/icons/*`): cho phép kéo icon từ HUD, kiểm tra va chạm gạch (`GameScene.checkCollision`), tạo instance tháp khi thả hợp lệ, trừ tiền xây dựng.
- Kẻ địch (`src/objects/Enemy.ts` + `src/objects/Enemies/*`): di chuyển theo path với `follower.t`, đổi hoạt ảnh theo hướng, có thanh máu `HealthBar`, khi chết trả tiền thưởng.
- Đạn (`src/objects/Projectile.ts` + `src/objects/projectiles/*`): dùng Matter body để di chuyển về phía mục tiêu, đăng ký với `AutoRemoveList`, tự hủy khi va chạm.
- Tiện ích khác: `AutoRemoveList` tự loại đối tượng chết khỏi mảng; `LayerDepth` chuẩn hóa depth render; `Utils.createPath` xây path từ map config.

## Cách chạy repo
- Yêu cầu: Node.js LTS (>=16) và npm.
- Cài dependency: `npm install`.
- Chạy chế độ phát triển (Webpack Dev Server với HMR): `npm start` → mở `http://localhost:8080/`.
- Build production (lint + bundle vào `dist/`): `npm run build`.
- Các script khác: `npm run lint` để kiểm tra ESLint.
