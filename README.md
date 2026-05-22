# Chat Nội Bộ — Flutter App

Ứng dụng chat nội bộ đa nền tảng xây dựng bằng Flutter, hỗ trợ Android và Windows Desktop.

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter 3.x |
| State Management | Riverpod 2.x |
| Routing | GoRouter |
| Backend | Supabase |
| Local Database | Drift (SQLite) |
| Real-time | Supabase Realtime (WebSocket) |
| Push (Android) | Firebase Cloud Messaging |

## 🚀 Cài đặt & Chạy

### Yêu cầu
- Flutter SDK ≥ 3.19.0
- Dart ≥ 3.3.0
- Android Studio / VS Code
- Supabase project (cloud hoặc self-hosted)

### Setup

```bash
# 1. Cài dependencies
flutter pub get

# 2. Tạo file .env (copy từ .env.example)
cp .env.example .env
# Điền SUPABASE_URL và SUPABASE_ANON_KEY

# 3. Chạy code generation
dart run build_runner build --delete-conflicting-outputs

# 4. Chạy app
flutter run -d windows     # Desktop
flutter run -d android     # Android
```

### Chạy tests

```bash
flutter test test/unit/
flutter test test/widget/
flutter test integration_test/
```

## 📁 Cấu Trúc Project

```
lib/
├── app/           # App config (router, theme, env)
├── core/          # Shared utilities, constants, errors
├── features/      # Feature modules (Clean Architecture)
│   ├── auth/      # Đăng nhập / Đăng ký
│   ├── chat/      # Nhắn tin, cuộc trò chuyện
│   ├── contacts/  # Danh bạ
│   ├── groups/    # Nhóm chat
│   ├── profile/   # Hồ sơ người dùng
│   └── settings/  # Cài đặt
└── shared/        # Widgets & models dùng chung
```

## 🔐 Cấu hình Supabase

1. Tạo project tại [supabase.com](https://supabase.com)
2. Chạy migrations trong `supabase/migrations/`
3. Copy `SUPABASE_URL` và `SUPABASE_ANON_KEY` vào `.env`

## 📱 Platforms

- ✅ Android (API 21+)
- ✅ Windows Desktop
- 🔜 iOS / macOS (kế hoạch tương lai)
