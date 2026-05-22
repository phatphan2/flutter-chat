# 📱💬 Dự Án Chat Nội Bộ — Flutter (Android + Desktop Windows)

Xây dựng ứng dụng chat nội bộ đa nền tảng (Android + Windows Desktop) sử dụng Flutter, hỗ trợ nhắn tin thời gian thực, chia sẻ file, quản lý nhóm, và thông báo đẩy.

---

## 🏗️ Kiến Trúc Tổng Quan

```mermaid
graph TB
    subgraph Client["Flutter Client (Android + Desktop)"]
        UI["UI Layer<br/>Screens & Widgets"]
        State["State Management<br/>Riverpod"]
        Domain["Domain Layer<br/>Use Cases & Entities"]
        Data["Data Layer<br/>Repositories & Data Sources"]
        Local["Local DB<br/>Drift (SQLite)"]
    end

    subgraph Backend["Supabase Backend"]
        Auth["Supabase Auth<br/>Email/Password + JWT"]
        DB["PostgreSQL<br/>Messages, Users, Groups"]
        Realtime["Supabase Realtime<br/>WebSocket Channels"]
        Storage["Supabase Storage<br/>Files & Images"]
        Edge["Edge Functions<br/>Push Notifications"]
    end

    subgraph External["External Services"]
        FCM["Firebase Cloud Messaging<br/>Android Push"]
    end

    UI --> State
    State --> Domain
    Domain --> Data
    Data --> Local
    Data <-->|REST API| DB
    Data <-->|WebSocket| Realtime
    Data <-->|Upload/Download| Storage
    Auth -.->|JWT Token| Data
    Edge -->|Push| FCM
    FCM -->|Notification| Client
```

---

## 📋 Tech Stack Chi Tiết

| Thành phần | Công nghệ | Lý do chọn |
|-----------|-----------|------------|
| **Framework** | Flutter 3.x | Cross-platform Android + Desktop, một codebase duy nhất |
| **State Management** | Riverpod 2.x | Type-safe, reactive streams phù hợp cho real-time chat, testable |
| **Backend** | Supabase (self-host hoặc cloud) | PostgreSQL mạnh mẽ, realtime built-in, self-hostable cho dữ liệu nội bộ |
| **Real-time** | Supabase Realtime (WebSocket) | Tự động xử lý reconnection, channel-based pub/sub |
| **Local Database** | Drift (SQLite) | Type-safe SQL, reactive queries, hỗ trợ tốt Android + Windows |
| **Routing** | GoRouter | Declarative, deep linking, hoạt động tốt trên mọi platform |
| **Auth** | Supabase Auth | Email/password, JWT refresh, tích hợp sẵn RLS |
| **File Storage** | Supabase Storage | Tích hợp auth, RLS policies, image transformation |
| **Push (Android)** | Firebase Cloud Messaging | Tiêu chuẩn công nghiệp cho Android |
| **Notifications (Desktop)** | flutter_local_notifications + system_tray | Toast notifications + tray icon |
| **Code Generation** | freezed + json_serializable + drift_dev | Immutable models, JSON parsing, DB schema generation |
| **Window Management** | window_manager | Custom title bar, minimize to tray, window size |
| **DI** | Riverpod (built-in) | Không cần thêm package DI riêng |

---

## 📁 Cấu Trúc Dự Án

```
d:\Chat\
├── lib/
│   ├── main.dart                           # Entry point
│   ├── main_development.dart               # Entry point cho dev env
│   ├── main_production.dart                # Entry point cho prod env
│   │
│   ├── app/                                # App-level configuration
│   │   ├── app.dart                        # MaterialApp.router widget
│   │   ├── router.dart                     # GoRouter routes definition
│   │   ├── theme/
│   │   │   ├── app_theme.dart              # ThemeData (light + dark)
│   │   │   ├── app_colors.dart             # Color palette
│   │   │   ├── app_text_styles.dart         # Typography
│   │   │   └── app_dimensions.dart         # Spacing, sizing
│   │   └── env/
│   │       ├── env.dart                    # Environment config interface
│   │       ├── env_dev.dart                # Dev configuration
│   │       └── env_prod.dart               # Prod configuration
│   │
│   ├── core/                               # Shared core utilities
│   │   ├── constants/
│   │   │   ├── api_constants.dart          # API endpoints
│   │   │   ├── app_constants.dart          # App-wide constants
│   │   │   └── storage_constants.dart      # Storage keys
│   │   ├── errors/
│   │   │   ├── failures.dart               # Failure classes
│   │   │   └── exceptions.dart             # Custom exceptions
│   │   ├── network/
│   │   │   ├── supabase_client.dart        # Supabase client singleton
│   │   │   ├── network_info.dart           # Connectivity checker
│   │   │   └── api_interceptor.dart        # Request/Response interceptor
│   │   ├── storage/
│   │   │   ├── local_storage.dart          # SharedPreferences wrapper
│   │   │   └── secure_storage.dart         # Flutter Secure Storage
│   │   └── utils/
│   │       ├── date_formatter.dart         # Date/time utilities
│   │       ├── file_utils.dart             # File helper functions
│   │       ├── validators.dart             # Input validators
│   │       └── platform_utils.dart         # Platform detection helpers
│   │
│   ├── features/                           # Feature modules (Clean Architecture)
│   │   │
│   │   ├── auth/                           # 🔐 Authentication
│   │   │   ├── data/
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── auth_remote_datasource.dart
│   │   │   │   │   └── auth_local_datasource.dart
│   │   │   │   ├── models/
│   │   │   │   │   └── user_model.dart
│   │   │   │   └── repositories/
│   │   │   │       └── auth_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── user_entity.dart
│   │   │   │   ├── repositories/
│   │   │   │   │   └── auth_repository.dart
│   │   │   │   └── usecases/
│   │   │   │       ├── login_usecase.dart
│   │   │   │       ├── register_usecase.dart
│   │   │   │       ├── logout_usecase.dart
│   │   │   │       └── get_current_user_usecase.dart
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   └── auth_provider.dart
│   │   │       ├── screens/
│   │   │       │   ├── login_screen.dart
│   │   │       │   ├── register_screen.dart
│   │   │       │   └── splash_screen.dart
│   │   │       └── widgets/
│   │   │           ├── auth_text_field.dart
│   │   │           └── auth_button.dart
│   │   │
│   │   ├── chat/                           # 💬 Chat (Core Feature)
│   │   │   ├── data/
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── chat_remote_datasource.dart
│   │   │   │   │   ├── chat_local_datasource.dart
│   │   │   │   │   └── chat_realtime_datasource.dart
│   │   │   │   ├── models/
│   │   │   │   │   ├── message_model.dart
│   │   │   │   │   ├── conversation_model.dart
│   │   │   │   │   └── attachment_model.dart
│   │   │   │   └── repositories/
│   │   │   │       └── chat_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── message_entity.dart
│   │   │   │   │   ├── conversation_entity.dart
│   │   │   │   │   └── attachment_entity.dart
│   │   │   │   ├── repositories/
│   │   │   │   │   └── chat_repository.dart
│   │   │   │   └── usecases/
│   │   │   │       ├── send_message_usecase.dart
│   │   │   │       ├── get_messages_usecase.dart
│   │   │   │       ├── get_conversations_usecase.dart
│   │   │   │       ├── delete_message_usecase.dart
│   │   │   │       ├── edit_message_usecase.dart
│   │   │   │       └── upload_attachment_usecase.dart
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── chat_provider.dart
│   │   │       │   ├── messages_provider.dart
│   │   │       │   └── realtime_provider.dart
│   │   │       ├── screens/
│   │   │       │   ├── conversations_screen.dart
│   │   │       │   └── chat_screen.dart
│   │   │       └── widgets/
│   │   │           ├── message_bubble.dart
│   │   │           ├── message_input.dart
│   │   │           ├── conversation_tile.dart
│   │   │           ├── attachment_preview.dart
│   │   │           ├── typing_indicator.dart
│   │   │           ├── message_reactions.dart
│   │   │           └── reply_preview.dart
│   │   │
│   │   ├── contacts/                       # 👥 Contacts
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       ├── screens/
│   │   │       │   └── contacts_screen.dart
│   │   │       └── widgets/
│   │   │           ├── contact_tile.dart
│   │   │           └── contact_search.dart
│   │   │
│   │   ├── groups/                         # 👥 Group Management
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       ├── screens/
│   │   │       │   ├── create_group_screen.dart
│   │   │       │   └── group_info_screen.dart
│   │   │       └── widgets/
│   │   │           ├── member_tile.dart
│   │   │           └── group_avatar.dart
│   │   │
│   │   ├── profile/                        # 👤 User Profile
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       ├── screens/
│   │   │       │   ├── profile_screen.dart
│   │   │       │   └── edit_profile_screen.dart
│   │   │       └── widgets/
│   │   │
│   │   └── settings/                       # ⚙️ Settings
│   │       ├── data/
│   │       ├── domain/
│   │       └── presentation/
│   │           ├── providers/
│   │           ├── screens/
│   │           │   └── settings_screen.dart
│   │           └── widgets/
│   │
│   └── shared/                             # Shared components
│       ├── widgets/
│       │   ├── app_avatar.dart             # User avatar widget
│       │   ├── app_loading.dart            # Loading indicator
│       │   ├── app_error.dart              # Error display
│       │   ├── app_empty.dart              # Empty state
│       │   ├── responsive_layout.dart      # Mobile/Desktop layout
│       │   └── online_indicator.dart       # Online status dot
│       └── models/
│           └── result.dart                 # Result<T> type (Either)
│
├── database/                               # Drift database definitions
│   ├── database.dart                       # Main database class
│   ├── tables/
│   │   ├── messages_table.dart
│   │   ├── conversations_table.dart
│   │   └── users_table.dart
│   └── daos/
│       ├── messages_dao.dart
│       └── conversations_dao.dart
│
├── test/                                   # Tests
│   ├── unit/
│   │   ├── features/
│   │   │   ├── auth/
│   │   │   └── chat/
│   │   └── core/
│   ├── widget/
│   │   ├── features/
│   │   │   ├── auth/
│   │   │   └── chat/
│   │   └── shared/
│   └── integration/
│       └── chat_flow_test.dart
│
├── assets/                                 # Static assets
│   ├── images/
│   ├── icons/
│   ├── fonts/
│   └── animations/                         # Lottie animations
│
├── android/                                # Android platform
├── windows/                                # Windows platform
├── supabase/                               # Supabase local config
│   ├── config.toml
│   ├── migrations/                         # SQL migrations
│   │   ├── 001_create_profiles.sql
│   │   ├── 002_create_conversations.sql
│   │   ├── 003_create_messages.sql
│   │   ├── 004_create_attachments.sql
│   │   └── 005_create_rls_policies.sql
│   └── functions/                          # Edge Functions
│       └── send-push-notification/
│           └── index.ts
│
├── pubspec.yaml
├── analysis_options.yaml
├── build.yaml                              # Build runner config
└── README.md
```

---

## 🗄️ Database Schema (PostgreSQL — Supabase)

```mermaid
erDiagram
    profiles {
        uuid id PK "references auth.users.id"
        text username UK "unique username"
        text display_name
        text avatar_url
        text status_message
        text email
        bool is_online
        timestamp last_seen
        timestamp created_at
        timestamp updated_at
    }

    conversations {
        uuid id PK
        text type "direct | group"
        text name "null for direct chats"
        text avatar_url "group avatar"
        text description
        uuid created_by FK
        timestamp created_at
        timestamp updated_at
    }

    conversation_members {
        uuid id PK
        uuid conversation_id FK
        uuid user_id FK
        text role "admin | member"
        timestamp joined_at
        timestamp last_read_at "for unread count"
        bool is_muted
        bool is_pinned
    }

    messages {
        uuid id PK
        uuid conversation_id FK
        uuid sender_id FK
        text content
        text type "text | image | file | audio | system"
        uuid reply_to_id FK "nullable, for replies"
        bool is_edited
        bool is_deleted
        jsonb metadata "extra data"
        timestamp created_at
        timestamp updated_at
    }

    attachments {
        uuid id PK
        uuid message_id FK
        text file_name
        text file_url
        text file_type "mime type"
        bigint file_size "bytes"
        text thumbnail_url "for images/videos"
        timestamp created_at
    }

    message_reactions {
        uuid id PK
        uuid message_id FK
        uuid user_id FK
        text emoji
        timestamp created_at
    }

    push_tokens {
        uuid id PK
        uuid user_id FK
        text token
        text platform "android | windows"
        timestamp created_at
        timestamp updated_at
    }

    profiles ||--o{ conversation_members : "participates in"
    conversations ||--o{ conversation_members : "has members"
    conversations ||--o{ messages : "contains"
    profiles ||--o{ messages : "sends"
    messages ||--o{ attachments : "has"
    messages ||--o{ message_reactions : "receives"
    messages ||--o| messages : "replies to"
    profiles ||--o{ message_reactions : "reacts"
    profiles ||--o{ push_tokens : "has tokens"
```

---

## 🔐 Row Level Security (RLS) Policies

```sql
-- Profiles: Users can read all profiles, update only their own
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Profiles are viewable by authenticated users"
    ON profiles FOR SELECT USING (auth.role() = 'authenticated');
CREATE POLICY "Users can update own profile"
    ON profiles FOR UPDATE USING (auth.uid() = id);

-- Conversations: Only members can see conversations
ALTER TABLE conversations ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Members can view conversations"
    ON conversations FOR SELECT USING (
        id IN (SELECT conversation_id FROM conversation_members WHERE user_id = auth.uid())
    );

-- Messages: Only conversation members can read/write messages
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Members can view messages"
    ON messages FOR SELECT USING (
        conversation_id IN (
            SELECT conversation_id FROM conversation_members WHERE user_id = auth.uid()
        )
    );
CREATE POLICY "Members can insert messages"
    ON messages FOR INSERT WITH CHECK (
        sender_id = auth.uid() AND
        conversation_id IN (
            SELECT conversation_id FROM conversation_members WHERE user_id = auth.uid()
        )
    );
```

---

## 🎨 UI/UX Design System

### Color Palette (Dark Mode Primary)

| Token | Light Mode | Dark Mode | Usage |
|-------|-----------|-----------|-------|
| `primary` | `#6366F1` (Indigo) | `#818CF8` | Primary actions, links |
| `primaryContainer` | `#E0E7FF` | `#312E81` | Primary backgrounds |
| `secondary` | `#8B5CF6` (Violet) | `#A78BFA` | Accent elements |
| `surface` | `#FFFFFF` | `#1E1E2E` | Card backgrounds |
| `surfaceVariant` | `#F1F5F9` | `#2A2A3E` | Input fields, dividers |
| `background` | `#F8FAFC` | `#0F0F1A` | Page backgrounds |
| `onSurface` | `#1E293B` | `#E2E8F0` | Primary text |
| `onSurfaceVariant` | `#64748B` | `#94A3B8` | Secondary text |
| `sent_bubble` | `#6366F1` | `#4F46E5` | User's message bubbles |
| `received_bubble` | `#F1F5F9` | `#2A2A3E` | Other's message bubbles |
| `online` | `#22C55E` | `#4ADE80` | Online status |
| `error` | `#EF4444` | `#F87171` | Error states |

### Typography (Google Fonts — Inter)

| Style | Size | Weight | Usage |
|-------|------|--------|-------|
| `headlineLarge` | 28sp | Bold (700) | Screen titles |
| `headlineMedium` | 22sp | SemiBold (600) | Section headers |
| `titleLarge` | 18sp | SemiBold (600) | Conversation names |
| `titleMedium` | 16sp | Medium (500) | Contact names |
| `bodyLarge` | 16sp | Regular (400) | Message text |
| `bodyMedium` | 14sp | Regular (400) | Secondary text |
| `bodySmall` | 12sp | Regular (400) | Timestamps, captions |
| `labelLarge` | 14sp | Medium (500) | Buttons |

### Layout — Responsive Design

```mermaid
graph LR
    subgraph Mobile["📱 Android (< 600dp)"]
        M1["Conversations List"] -->|Navigate| M2["Chat Screen"]
    end

    subgraph Desktop["🖥️ Desktop (≥ 900dp)"]
        D1["Sidebar<br/>280px"]
        D2["Conversations<br/>320px"]
        D3["Chat Panel<br/>Flexible"]
        D4["Details Panel<br/>300px (toggle)"]
        D1 --- D2 --- D3 --- D4
    end
```

**Desktop Layout (3-panel)**:
- **Sidebar trái (280px)**: Navigation icons (Chat, Contacts, Groups, Settings), user avatar
- **Panel giữa (320px)**: Danh sách conversations, search bar
- **Panel chính (flexible)**: Chat messages, input area
- **Panel phải (300px, toggle)**: Thông tin conversation, members, shared files

**Mobile Layout (single-panel)**:
- Bottom navigation bar
- Full-screen views với page transitions

---

## 📦 Dependencies (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State Management
  flutter_riverpod: ^2.5.0
  riverpod_annotation: ^2.3.0

  # Routing
  go_router: ^14.0.0

  # Backend
  supabase_flutter: ^2.5.0

  # Local Database
  drift: ^2.18.0
  sqlite3_flutter_libs: ^0.5.0

  # Code Generation Models
  freezed_annotation: ^2.4.0
  json_annotation: ^4.9.0

  # UI
  google_fonts: ^6.2.0
  flutter_svg: ^2.0.0
  cached_network_image: ^3.3.0
  shimmer: ^3.0.0
  lottie: ^3.1.0

  # File Handling
  file_picker: ^8.0.0
  image_cropper: ^7.0.0
  path_provider: ^2.1.0
  open_file: ^3.3.0

  # Notifications
  flutter_local_notifications: ^17.0.0
  firebase_messaging: ^15.0.0       # Android only
  firebase_core: ^3.0.0             # Android only

  # Desktop Specific
  window_manager: ^0.3.0
  system_tray: ^2.0.0
  desktop_drop: ^0.4.0              # Drag & drop files
  hotkey_manager: ^0.2.0            # Keyboard shortcuts

  # Utilities
  intl: ^0.19.0                     # Date formatting
  timeago: ^3.7.0                   # "2 phút trước"
  url_launcher: ^6.3.0
  flutter_secure_storage: ^9.2.0
  connectivity_plus: ^6.0.0
  share_plus: ^9.0.0                # Share content
  emoji_picker_flutter: ^2.2.0      # Emoji picker
  flutter_linkify: ^6.0.0           # Auto-detect links
  uuid: ^4.4.0
  collection: ^1.18.0
  rxdart: ^0.28.0                   # Reactive extensions
  logger: ^2.4.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.0
  riverpod_generator: ^2.4.0
  freezed: ^2.5.0
  json_serializable: ^6.8.0
  drift_dev: ^2.18.0
  mockito: ^5.4.0
  mocktail: ^1.0.0
  integration_test:
    sdk: flutter
  flutter_lints: ^4.0.0
```

---

## 🚀 Phân Chia Phases

### Phase 1 — Foundation & Auth (Tuần 1-2)

> [!IMPORTANT]
> Phase nền tảng — tất cả phases sau đều phụ thuộc vào phase này.

| Task | Chi tiết | Ước tính |
|------|---------|---------|
| 🏗️ Khởi tạo dự án Flutter | `flutter create`, cấu hình platforms, pubspec.yaml | 2h |
| 🎨 Theme System | Colors, typography, dimensions, light/dark mode | 4h |
| 📁 Project Structure | Tạo folder structure theo Clean Architecture | 2h |
| 🔌 Supabase Setup | Tạo project, cấu hình client, env variables | 3h |
| 🗄️ Database Migrations | Tạo tables, indexes, RLS policies trên Supabase | 4h |
| 🗃️ Drift Local DB | Define tables, DAOs, database class | 4h |
| 🔐 Auth — Domain | Entities, repository interface, use cases | 3h |
| 🔐 Auth — Data | Remote/local datasources, repository impl | 4h |
| 🔐 Auth — UI | Login, Register, Splash screens | 6h |
| 🛣️ Router Setup | GoRouter với auth guard, route definitions | 3h |
| 🔧 Core Utilities | Network info, storage, validators, error handling | 4h |
| ✅ Testing | Unit tests cho auth use cases & repository | 4h |

**Deliverable**: App có thể đăng nhập/đăng ký, navigate giữa các screens.

---

### Phase 2 — Chat Core (Tuần 3-4)

> [!IMPORTANT]
> Core feature — chức năng chat 1-1 đầy đủ.

| Task | Chi tiết | Ước tính |
|------|---------|---------|
| 💬 Chat — Domain | Message, Conversation entities, use cases | 4h |
| 💬 Chat — Data (Remote) | Supabase queries cho messages, conversations | 5h |
| 💬 Chat — Data (Local) | Drift DAOs cho offline caching | 4h |
| 🔄 Realtime | Supabase Realtime subscription cho messages | 5h |
| 📋 Conversations List | Screen hiển thị danh sách cuộc trò chuyện | 5h |
| 💬 Chat Screen | Message list, input bar, send message | 8h |
| 🫧 Message Bubbles | Sent/received bubbles, timestamps, status | 4h |
| ✏️ Edit/Delete Messages | Chỉnh sửa và xóa tin nhắn | 3h |
| ↩️ Reply to Messages | Quote reply với preview | 3h |
| ⌨️ Typing Indicator | Realtime typing status via Supabase Presence | 3h |
| 🔢 Unread Count | Tracking và hiển thị số tin nhắn chưa đọc | 3h |
| 📱 Responsive Layout | Mobile single-panel, Desktop multi-panel | 6h |
| ✅ Testing | Unit + Widget tests cho chat features | 5h |

**Deliverable**: Chat 1-1 hoạt động đầy đủ với real-time, responsive layout.

---

### Phase 3 — Contacts & Groups (Tuần 5-6)

| Task | Chi tiết | Ước tính |
|------|---------|---------|
| 👥 Contacts — Domain & Data | Fetch users, search, add contacts | 4h |
| 👥 Contacts — UI | Contacts list, search, user profile preview | 5h |
| 🟢 Online Status | Real-time online/offline presence | 3h |
| 👥 Groups — Domain & Data | Create group, add/remove members, roles | 5h |
| 👥 Groups — UI | Create group screen, group info, member list | 6h |
| 🖼️ Group Avatar | Upload/edit group avatar | 2h |
| 📢 System Messages | "User X joined group", "Group name changed" | 3h |
| 🔍 Search | Global search (users, messages, conversations) | 4h |
| ✅ Testing | Tests cho contacts & groups | 4h |

**Deliverable**: Quản lý contacts, tạo group chat, online status.

---

### Phase 4 — File Sharing & Media (Tuần 7-8)

| Task | Chi tiết | Ước tính |
|------|---------|---------|
| 📎 File Picker Integration | Select files từ device (Android + Desktop) | 3h |
| ⬆️ File Upload | Upload lên Supabase Storage với progress | 4h |
| 🖼️ Image Messages | Gửi/nhận ảnh với preview, full-screen viewer | 5h |
| 📄 Document Messages | Gửi/nhận documents (PDF, DOC, etc.) | 3h |
| 🎵 Audio Messages | Record & gửi voice messages (optional) | 5h |
| 📥 File Download | Download và mở files | 3h |
| 🖱️ Drag & Drop (Desktop) | Kéo thả files vào chat | 3h |
| 🗂️ Shared Files Panel | Xem tất cả files trong conversation | 3h |
| 🗜️ Image Compression | Compress ảnh trước khi upload | 2h |
| ✅ Testing | Tests cho file features | 3h |

**Deliverable**: Chia sẻ file/ảnh đầy đủ, drag & drop trên Desktop.

---

### Phase 5 — Notifications & Desktop Polish (Tuần 9-10)

| Task | Chi tiết | Ước tính |
|------|---------|---------|
| 🔔 FCM Setup (Android) | Firebase project, FCM integration | 4h |
| 🔔 Edge Function | Supabase Edge Function trigger push on new message | 4h |
| 🔔 Local Notifications (Desktop) | Toast notifications on new messages | 3h |
| 🔔 System Tray | Tray icon, unread badge, minimize to tray | 4h |
| ⌨️ Keyboard Shortcuts | Ctrl+Enter send, Ctrl+K search, Esc, etc. | 3h |
| 🪟 Window Management | Custom title bar, remember size/position | 3h |
| 😀 Emoji & Reactions | Emoji picker, message reactions | 4h |
| 📌 Pin Conversations | Pin important conversations to top | 2h |
| 🔇 Mute Conversations | Mute notifications per conversation | 2h |
| 🌙 Dark/Light Mode Toggle | Theme switching với persistence | 2h |
| ✅ Testing | Integration tests | 4h |

**Deliverable**: Push notifications, Desktop-native experience, emoji reactions.

---

### Phase 6 — Profile, Settings & Polish (Tuần 11-12)

| Task | Chi tiết | Ước tính |
|------|---------|---------|
| 👤 User Profile | View/edit profile, avatar upload | 4h |
| ⚙️ Settings | Notification preferences, theme, language | 3h |
| 🌐 Localization | Vietnamese + English support | 4h |
| 💅 UI Polish | Animations, transitions, loading states | 6h |
| 🐛 Bug Fixes | Fix issues from testing | 8h |
| 📝 README & Docs | Setup guide, API docs, architecture docs | 4h |
| 🏗️ Build & Distribution | Android APK/AAB, Windows MSIX/Installer | 4h |
| 🧪 Final Testing | End-to-end testing, performance profiling | 6h |

**Deliverable**: App hoàn thiện, sẵn sàng deploy.

---

## ⚡ Key Features Summary

### MVP (Phase 1-3)
- [x] Đăng nhập / Đăng ký
- [x] Chat 1-1 real-time
- [x] Chat nhóm
- [x] Danh sách contacts
- [x] Online/offline status
- [x] Unread message count
- [x] Reply to message
- [x] Edit/Delete message
- [x] Typing indicator
- [x] Responsive layout (Mobile + Desktop)
- [x] Dark/Light mode
- [x] Offline message caching

### Full Version (Phase 4-6)
- [x] File/Image sharing
- [x] Drag & drop (Desktop)
- [x] Push notifications (Android)
- [x] Desktop notifications + System tray
- [x] Emoji reactions
- [x] Pin/Mute conversations
- [x] Global search
- [x] User profile management
- [x] Keyboard shortcuts (Desktop)
- [x] Localization (VI/EN)

### Future (Post v1.0)
- [ ] Voice/Video calls (WebRTC)
- [ ] End-to-End Encryption (Signal Protocol)
- [ ] Message threads
- [ ] Channels (Slack-style)
- [ ] Bot integration
- [ ] Admin panel (web)
- [ ] iOS & macOS support
- [ ] Read receipts
- [ ] Message forwarding
- [ ] Giphy/Sticker integration

---

## User Review Required

> [!IMPORTANT]
> **Backend Choice**: Kế hoạch này sử dụng **Supabase** làm backend. Nếu bạn muốn sử dụng **Firebase** hoặc **custom backend (Node.js/Dart)**, kiến trúc sẽ thay đổi đáng kể. Bạn có đồng ý với Supabase không?

> [!IMPORTANT]
> **Self-hosted vs Cloud**: Supabase có thể self-host (Docker) hoặc dùng cloud (supabase.com). Cho ứng dụng nội bộ, bạn muốn phương án nào?

> [!WARNING]
> **Thời gian ước tính**: Tổng ~12 tuần cho 1 developer full-time. Nếu team có nhiều người, thời gian có thể giảm đáng kể bằng cách phát triển song song các features.

## Open Questions

> [!IMPORTANT]
> 1. **Quy mô người dùng**: Ứng dụng phục vụ bao nhiêu người dùng? (10, 100, 1000+?) — Ảnh hưởng đến thiết kế database và caching strategy.
> 2. **Voice/Video call**: Có cần tích hợp gọi thoại/video ngay từ đầu không? Nếu có sẽ cần WebRTC và tăng đáng kể complexity.
> 3. **Admin panel**: Có cần trang quản trị web để quản lý users, groups không?
> 4. **Deployment**: App sẽ được phân phối như thế nào? (Play Store, sideload APK, Microsoft Store, direct download?)
> 5. **Ngôn ngữ giao diện**: Mặc định tiếng Việt hay tiếng Anh?

---

## Verification Plan

### Automated Tests
```bash
# Unit tests
flutter test test/unit/

# Widget tests
flutter test test/widget/

# Integration tests
flutter test integration_test/

# Code coverage
flutter test --coverage
```

### Manual Verification
- **Real-time**: Mở 2 instances, gửi tin nhắn giữa 2 accounts, verify hiển thị tức thời
- **Offline**: Tắt mạng → gửi tin → bật mạng → verify sync thành công
- **Desktop**: Test tray icon, keyboard shortcuts, drag & drop, window resize
- **Android**: Test notifications khi app ở background, file sharing từ gallery
- **Performance**: Profiling với Flutter DevTools, đảm bảo 60fps scrolling với 10k+ messages
