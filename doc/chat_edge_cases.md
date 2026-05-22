# 🐛 Edge Cases Trong Ứng Dụng Chat — Danh Sách Toàn Diện

> [!NOTE]
> Mức độ nghiêm trọng: 🔴 Critical — 🟠 High — 🟡 Medium — 🟢 Low

---

## 1. 🌐 Mạng & Kết Nối (Network)

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 1.1 | **Mất mạng giữa chừng khi gửi tin nhắn** | User nhấn Send, mạng đứt ngay lúc đó. Tin nhắn ở trạng thái gì? Có retry không? | 🔴 |
| 1.2 | **Mất mạng kéo dài → reconnect** | Offline 30 phút, khi online lại phải sync tất cả tin nhắn bị miss mà không duplicate | 🔴 |
| 1.3 | **Mạng chập chờn (flaky connection)** | WiFi yếu, liên tục connect/disconnect. WebSocket reconnect storm, tin nhắn gửi trùng | 🔴 |
| 1.4 | **Chuyển mạng (WiFi → 4G)** | Đang chat qua WiFi, ra ngoài chuyển sang 4G. WebSocket connection phải re-establish | 🟠 |
| 1.5 | **Gửi tin offline → queue** | Gửi nhiều tin khi offline, khi online phải gửi đúng thứ tự, không mất, không trùng | 🔴 |
| 1.6 | **Timeout request** | Server phản hồi chậm (>30s). Client hiển thị gì? Có retry hay báo lỗi? | 🟠 |
| 1.7 | **DNS resolution failure** | Không resolve được domain của server (DNS bị block, VPN issues) | 🟡 |
| 1.8 | **Server downtime** | Backend Supabase sập. App cần hoạt động offline mode gracefully | 🟠 |
| 1.9 | **Rate limiting** | User gửi tin nhắn liên tục quá nhanh, bị server rate limit → 429 | 🟡 |
| 1.10 | **Proxy/Firewall chặn WebSocket** | Mạng công ty chặn WebSocket (port 443/wss). Fallback mechanism? | 🟠 |

---

## 2. 💬 Tin Nhắn (Messages)

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 2.1 | **Tin nhắn rỗng** | User gửi chuỗi toàn space/newline/zero-width character | 🟡 |
| 2.2 | **Tin nhắn cực dài** | User paste 100,000+ ký tự vào input. UI có bị vỡ? Có limit không? | 🟠 |
| 2.3 | **Ký tự đặc biệt & Unicode** | Emoji phức hợp (👨‍👩‍👧‍👦), RTL text (Arabic/Hebrew), ký tự điều khiển, combining characters | 🟠 |
| 2.4 | **Emoji mới chưa được hỗ trợ** | User gửi emoji Unicode 16.0 nhưng OS receiver chưa support → hiện ô vuông □ | 🟡 |
| 2.5 | **Tin nhắn chỉ có emoji** | 1 emoji duy nhất nên render to hơn (như Messenger, WhatsApp). Bao nhiêu emoji thì coi là "chỉ emoji"? | 🟢 |
| 2.6 | **SQL Injection trong nội dung tin nhắn** | User gửi `'; DROP TABLE messages; --` | 🔴 |
| 2.7 | **XSS trong nội dung tin nhắn** | User gửi `<script>alert('xss')</script>` hoặc HTML tags | 🔴 |
| 2.8 | **Link trong tin nhắn** | Auto-detect URLs, hiển thị preview. Nhưng URL có thể chứa ký tự đặc biệt, malicious links | 🟠 |
| 2.9 | **Tin nhắn chứa số điện thoại/email** | Có nên auto-detect và tạo link gọi/email không? False positive? | 🟢 |
| 2.10 | **Xóa tin nhắn đã được reply** | User A reply tin nhắn của B. B xóa tin gốc. Reply preview hiển thị gì? | 🟠 |
| 2.11 | **Edit tin nhắn sau khi người khác đã reply** | Nội dung gốc trong reply preview có cập nhật theo edit không? | 🟡 |
| 2.12 | **Xóa tin nhắn cuối cùng trong conversation** | Conversation preview (last message) hiển thị gì? Conversation có bị ẩn? | 🟡 |
| 2.13 | **Gửi cùng tin nhắn 2 lần (double-tap)** | User tap nút Send 2 lần nhanh → gửi trùng. Cần debounce + idempotency key | 🟠 |
| 2.14 | **Tin nhắn pending mãi không gửi được** | Stuck ở trạng thái "đang gửi" vĩnh viễn. Cần timeout + retry/fail mechanism | 🟠 |
| 2.15 | **Copy-paste rich text** | User paste formatted text (bold, italic, table) từ Word/Google Docs. Giữ format hay strip? | 🟡 |
| 2.16 | **Newline vs Send** | Enter = gửi hay xuống dòng? Shift+Enter? Khác nhau giữa mobile và desktop? | 🟡 |
| 2.17 | **Mention user (@user) bị rename** | Mention @John, sau đó John đổi tên thành Johnny. Hiển thị tên gì? | 🟡 |
| 2.18 | **Thứ tự tin nhắn** | Tin nhắn gửi từ máy khác nhau với clock skew. Server timestamp vs client timestamp? | 🔴 |

---

## 3. 🔄 Real-time & Đồng Bộ (Sync)

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 3.1 | **Race condition: 2 user gửi cùng lúc** | A và B gửi tin cùng millisecond. Thứ tự hiển thị phải consistent trên cả 2 devices | 🔴 |
| 3.2 | **Duplicate messages sau reconnect** | WebSocket reconnect, server gửi lại messages đã nhận. Cần dedup bằng message ID | 🔴 |
| 3.3 | **Message ordering khi sync** | Offline lâu, sync lại 500 tin nhắn. Phải insert đúng vị trí chronological | 🟠 |
| 3.4 | **Optimistic update rollback** | Hiển thị tin nhắn ngay (optimistic), nhưng server reject → phải rollback UI | 🟠 |
| 3.5 | **Stale data sau khi mở app từ background** | App nằm background 2 tiếng, resume → data cũ hiển thị trước khi sync xong | 🟠 |
| 3.6 | **Typing indicator bị stuck** | User A đang gõ, đột ngột mất mạng → B thấy "A đang gõ..." mãi. Cần timeout | 🟡 |
| 3.7 | **Presence (online status) không chính xác** | User kill app nhưng server chưa detect disconnect → hiện online sai | 🟡 |
| 3.8 | **Clock skew giữa client và server** | Đồng hồ máy user sai 5 phút → timestamps hiển thị sai, sort sai | 🟠 |
| 3.9 | **Conflict khi edit cùng lúc** | 2 admin cùng edit tên group cùng lúc. Last-write-wins hay cần conflict resolution? | 🟡 |
| 3.10 | **WebSocket reconnect backoff** | Server quá tải, 1000 clients cùng reconnect → thundering herd. Cần exponential backoff + jitter | 🔴 |
| 3.11 | **Partial sync failure** | Sync 100 messages, fail ở message #50. Resume từ #50 hay restart? | 🟠 |

---

## 4. 📎 File & Media

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 4.1 | **Upload file lớn (>100MB)** | Timeout, memory overflow, progress tracking, resume upload | 🟠 |
| 4.2 | **Upload bị ngắt giữa chừng** | Mạng đứt khi đang upload 70%. Resumable upload? File rác trên server? | 🟠 |
| 4.3 | **File type không hợp lệ** | User gửi file .exe, .bat, .dll. Có whitelist/blacklist không? | 🔴 |
| 4.4 | **File bị rename extension** | User đổi malware.exe → photo.jpg rồi gửi. Cần validate MIME type thực | 🔴 |
| 4.5 | **Ảnh EXIF chứa GPS location** | Gửi ảnh chụp → lộ vị trí qua EXIF metadata. Cần strip EXIF? | 🟠 |
| 4.6 | **Ảnh cực lớn (50MP+)** | Ảnh 8000x6000px, 30MB. Cần compress/resize trước khi hiển thị | 🟠 |
| 4.7 | **Ảnh animated (GIF/WebP)** | GIF 50MB, 1000 frames. Memory issue khi render nhiều GIF cùng lúc | 🟡 |
| 4.8 | **Ảnh HEIC/HEIF** | iPhone chụp ảnh HEIC. Android/Windows có thể không hiển thị được → cần convert | 🟡 |
| 4.9 | **Video dài** | User gửi video 1GB. Cần limit, compress, streaming playback | 🟠 |
| 4.10 | **Thumbnail generation fail** | Server không thể tạo thumbnail cho file lạ. Hiển thị gì? Fallback icon? | 🟡 |
| 4.11 | **File bị xóa trên server** | Admin xóa file trên storage, nhưng tin nhắn vẫn reference. Hiển thị "File không còn tồn tại" | 🟡 |
| 4.12 | **Disk full trên client** | Download file nhưng ổ đĩa hết dung lượng | 🟡 |
| 4.13 | **Drag & drop nhiều files cùng lúc** | Desktop: kéo 20 files vào chat. Upload queue? Limit? UI preview? | 🟡 |
| 4.14 | **Clipboard paste image** | Ctrl+V ảnh từ clipboard. Detect được không? Format nào? | 🟡 |
| 4.15 | **SVG/PDF preview** | Có render inline không? SVG có thể chứa script malicious | 🟠 |
| 4.16 | **Zero-byte file** | User gửi file 0 bytes. Accept hay reject? | 🟢 |

---

## 5. 👥 Group Chat

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 5.1 | **Group quá đông (500+ members)** | Member list render chậm, mỗi tin nhắn phải check 500 subscriptions | 🟠 |
| 5.2 | **Bị kick khỏi group khi đang xem chat** | Đang đọc tin trong group, admin kick ra. Real-time update UI? | 🟠 |
| 5.3 | **Admin duy nhất rời group** | Group còn 10 người nhưng không ai là admin. Auto-promote? | 🔴 |
| 5.4 | **Thêm user đã bị block** | Admin thêm user C vào group, nhưng user B trong group đã block C | 🟡 |
| 5.5 | **Group không còn ai** | Tất cả members rời group. Xóa group? Giữ lại data? | 🟡 |
| 5.6 | **Tạo group với chính mình** | User tạo group nhưng chỉ thêm mình. Cho phép hay bắt buộc ≥2? | 🟢 |
| 5.7 | **Tên group rỗng hoặc quá dài** | Group name = "" hoặc 1000 ký tự | 🟡 |
| 5.8 | **Thêm user đã có trong group** | API phải idempotent, không tạo duplicate member | 🟡 |
| 5.9 | **Xóa group có 10,000 tin nhắn** | Cascade delete chậm, cần soft delete hoặc async cleanup | 🟠 |
| 5.10 | **Permission escalation** | Member tự gán role admin bằng cách tamper API request | 🔴 |
| 5.11 | **Đổi tên group liên tục** | Spam rename 100 lần → 100 system messages "X đã đổi tên group" | 🟡 |
| 5.12 | **Conversation 1-1 → thêm người → thành group** | Logic chuyển đổi type, UI thay đổi, history giữ nguyên? | 🟠 |

---

## 6. 🔐 Authentication & Session

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 6.1 | **Token hết hạn khi đang chat** | JWT expired giữa chừng. Silent refresh hay force re-login? | 🔴 |
| 6.2 | **Đăng nhập trên nhiều devices** | Cùng account trên 3 devices. Sync state? Limit devices? | 🟠 |
| 6.3 | **Đổi mật khẩu → revoke sessions** | Đổi password trên device A, device B phải bị logout? | 🟠 |
| 6.4 | **Account bị disable/ban** | Admin ban user đang online → phải force disconnect real-time | 🔴 |
| 6.5 | **Concurrent login conflict** | Login trên device mới, device cũ phải bị kick? | 🟡 |
| 6.6 | **Refresh token bị đánh cắp** | Attacker có refresh token → cần rotation + revocation | 🔴 |
| 6.7 | **Auto-login sau khi update app** | Update app xong mở lại, session còn valid không? | 🟡 |
| 6.8 | **Register với email đã tồn tại** | Thông báo rõ ràng nhưng không leak thông tin account exists | 🟠 |
| 6.9 | **Brute force login** | Thử password sai 1000 lần. Rate limit + account lockout | 🔴 |
| 6.10 | **Session hijacking** | Bind session to device fingerprint, detect anomalies | 🔴 |

---

## 7. 📱🖥️ UI/UX

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 7.1 | **Scroll position khi nhận tin nhắn mới** | Đang scroll lên đọc tin cũ → tin mới đến → scroll xuống hay giữ nguyên vị trí? | 🟠 |
| 7.2 | **Load tin nhắn cũ (pagination)** | Scroll lên đầu → load thêm 50 tin. Scroll position nhảy? Flickering? | 🟠 |
| 7.3 | **Keyboard resize trên mobile** | Bàn phím mở ra → chat list phải scroll lên, input không bị che | 🟠 |
| 7.4 | **Emoji keyboard vs system keyboard** | Chuyển giữa emoji picker và keyboard, layout nhảy lung tung | 🟡 |
| 7.5 | **Dark mode switch mid-chat** | Chuyển dark↔light mode, chat bubbles có render lại đúng không? | 🟢 |
| 7.6 | **Font size accessibility** | User set font size lớn (200%) trên OS. UI có bị overflow/clip? | 🟠 |
| 7.7 | **Screen reader (TalkBack/Narrator)** | Accessibility: message bubbles có đọc đúng thứ tự, nội dung? | 🟡 |
| 7.8 | **Landscape mode trên mobile** | UI có responsive đúng khi xoay ngang? Input bar? | 🟡 |
| 7.9 | **Desktop window resize cực nhỏ** | Thu nhỏ window xuống 300x200px. UI responsive hay bị vỡ? | 🟡 |
| 7.10 | **Multi-monitor (Desktop)** | Kéo app sang monitor có DPI khác. Rendering scale? | 🟡 |
| 7.11 | **Long-press vs right-click** | Mobile: long-press menu. Desktop: right-click context menu. Cùng chức năng? | 🟡 |
| 7.12 | **Swipe to reply (mobile)** | Swipe gesture conflict với back navigation hoặc drawer | 🟡 |
| 7.13 | **Avatar user chưa có ảnh** | Hiển thị initials? Random color? Placeholder? | 🟢 |
| 7.14 | **Username quá dài** | "Nguyễn Trần Phương Thảo Phúc Hậu" → overflow text trong conversation tile | 🟡 |
| 7.15 | **Empty state** | Chưa có conversation nào, chưa có contact nào, chưa có tin nhắn. Hiển thị gì? | 🟢 |
| 7.16 | **List flickering khi real-time update** | Tin nhắn mới đến → list rebuild → flicker. Cần key-based rendering | 🟠 |
| 7.17 | **Input text quá dài hiện multi-line** | Input field expand khi nhập nhiều dòng, nhưng max height bao nhiêu? | 🟡 |

---

## 8. 🔔 Notifications

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 8.1 | **Notification khi đang ở trong conversation đó** | Đang xem chat với A, A gửi tin → không nên show notification | 🟠 |
| 8.2 | **100 tin nhắn trong 1 group → 100 notifications** | Cần group/stack notifications thay vì spam 100 cái | 🟠 |
| 8.3 | **Notification cho tin nhắn đã đọc** | Đọc trên device A, device B vẫn show notification → sync read state | 🟡 |
| 8.4 | **Notification sound khi đang họp** | Respect Do Not Disturb mode của OS | 🟡 |
| 8.5 | **User tắt notification permission** | App xử lý gracefully, hiển thị in-app prompt để bật lại | 🟡 |
| 8.6 | **Notification hiện nội dung nhạy cảm** | Lock screen hiện preview tin nhắn. Option ẩn nội dung? | 🟠 |
| 8.7 | **FCM token expired/rotated** | Token cũ không còn valid, cần refresh và update server | 🟠 |
| 8.8 | **Desktop: app minimized to tray** | Tin nhắn đến khi app ở tray. Toast notification + tray badge | 🟡 |
| 8.9 | **Notification cho tin nhắn mình tự gửi** | Từ device khác sync qua → không nên notify chính mình | 🟡 |
| 8.10 | **Muted conversation vẫn nhận notification** | Logic mute phải apply cả server-side (không gửi FCM) | 🟡 |

---

## 9. 🔍 Tìm Kiếm (Search)

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 9.1 | **Tìm kiếm tiếng Việt có dấu** | "hoa" phải match "hoà", "hòa", "hoá"? Diacritics-insensitive? | 🟠 |
| 9.2 | **Tìm kiếm trong 100,000+ tin nhắn** | Performance, cần full-text search index (PostgreSQL tsvector) | 🟠 |
| 9.3 | **Search debounce** | User gõ nhanh "hello" → không fire 5 queries (h, he, hel, hell, hello) | 🟡 |
| 9.4 | **Search kết quả rỗng** | Empty state UI, suggestion? | 🟢 |
| 9.5 | **Search tin nhắn đã bị xóa** | Tin đã soft-delete có nên xuất hiện trong search? | 🟡 |
| 9.6 | **Search highlight** | Highlight keyword trong kết quả. Nhưng keyword nằm trong emoji/link? | 🟡 |
| 9.7 | **Navigate đến tin nhắn trong context** | Click kết quả search → scroll đến đúng vị trí tin nhắn đó trong chat | 🟠 |
| 9.8 | **Regex/special chars trong search** | User nhập `.*` hoặc `(test)`. Escape regex hay support? | 🟡 |

---

## 10. 🛡️ Bảo Mật (Security)

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 10.1 | **MITM attack** | Attacker intercept traffic. Cần TLS/SSL, certificate pinning | 🔴 |
| 10.2 | **Tin nhắn bị tamper trên đường truyền** | Message integrity check (HMAC) | 🔴 |
| 10.3 | **API abuse: gửi tin vào conversation không thuộc về mình** | RLS + server-side validation | 🔴 |
| 10.4 | **Deeplink injection** | Malicious deeplink mở app và trigger hành vi không mong muốn | 🟠 |
| 10.5 | **Screenshot/Screen recording** | Có cần chặn screenshot cho tin nhắn nhạy cảm? (FLAG_SECURE) | 🟡 |
| 10.6 | **Clipboard sniffing** | User copy tin nhắn nhạy cảm → clipboard accessible by other apps | 🟡 |
| 10.7 | **Reverse engineering APK** | Obfuscate code, không hardcode API keys, certificate pinning | 🔴 |
| 10.8 | **Replay attack** | Attacker replay request gửi tin nhắn cũ. Cần nonce/timestamp check | 🟠 |
| 10.9 | **Data leak qua log** | Tin nhắn bị log ra console/file trong debug mode → tắt trong production | 🟠 |
| 10.10 | **Insecure local storage** | Database local không encrypt → ai có quyền truy cập device đọc được hết | 🟠 |

---

## 11. ⚡ Hiệu Năng (Performance)

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 11.1 | **Conversation có 50,000+ tin nhắn** | Lazy loading, virtualized list, pagination. Không load tất cả vào RAM | 🔴 |
| 11.2 | **500 conversations trong list** | Rendering performance, cần ListView.builder không phải Column | 🟠 |
| 11.3 | **100 ảnh trong chat view** | Memory pressure, cần image caching + dispose khi offscreen | 🟠 |
| 11.4 | **Memory leak từ stream subscriptions** | WebSocket stream, Riverpod listeners không được dispose → memory leak | 🔴 |
| 11.5 | **App chạy 24/7 trên Desktop** | Memory tăng dần theo thời gian (leak), cần profiling | 🟠 |
| 11.6 | **Database local phình to** | 2 năm chat → SQLite file 2GB. Cần cleanup strategy, archive old messages | 🟡 |
| 11.7 | **Animation jank khi scroll nhanh** | 60fps phải được duy trì, tránh rebuild không cần thiết | 🟡 |
| 11.8 | **Startup time trên thiết bị yếu** | Cold start >5s trên điện thoại cũ. Lazy initialization, splash screen | 🟡 |
| 11.9 | **Battery drain** | WebSocket keep-alive, background sync → hao pin trên Android | 🟠 |
| 11.10 | **Concurrent heavy operations** | Upload file + sync messages + render UI cùng lúc → jank | 🟡 |

---

## 12. 📱🖥️ Đa Nền Tảng (Cross-Platform)

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 12.1 | **File path khác nhau** | Android: `/data/data/...`, Windows: `C:\Users\...`. Dùng path_provider | 🟠 |
| 12.2 | **Permission model khác nhau** | Android cần runtime permissions (camera, storage). Windows không cần | 🟡 |
| 12.3 | **Keyboard shortcuts chỉ có trên Desktop** | Ctrl+C, Ctrl+V, Ctrl+Enter. Không có trên mobile | 🟡 |
| 12.4 | **Touch vs Mouse input** | Hover effects chỉ trên Desktop. Long-press chỉ trên mobile | 🟡 |
| 12.5 | **Notification behavior khác nhau** | FCM trên Android, local notification trên Windows. Logic riêng | 🟠 |
| 12.6 | **Font rendering khác nhau** | Cùng font nhưng render khác trên Android vs Windows | 🟢 |
| 12.7 | **Camera/Microphone access** | Chụp ảnh gửi chat: Android dùng camera plugin, Desktop dùng webcam? | 🟡 |
| 12.8 | **App lifecycle khác nhau** | Android: onPause/onResume. Desktop: minimize/restore, close ≠ quit | 🟠 |
| 12.9 | **Sharing intent (Android)** | Share ảnh từ Gallery vào app chat. Desktop không có tương đương | 🟡 |
| 12.10 | **Auto-start on boot** | Desktop: option tự khởi động cùng Windows. Android: không phổ biến | 🟢 |
| 12.11 | **Tray icon (Desktop only)** | Close window ≠ quit app, minimize to tray. Cần educate user | 🟡 |

---

## 13. 🗃️ Dữ Liệu (Data Integrity)

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 13.1 | **Local DB bị corrupt** | App crash giữa write → SQLite corrupt. Cần WAL mode + recovery | 🔴 |
| 13.2 | **Migration schema fail** | Update app, database migration fail → app crash loop. Cần rollback strategy | 🔴 |
| 13.3 | **Conflict giữa local và remote data** | Edit profile offline, đồng thời edit trên device khác. Merge strategy? | 🟠 |
| 13.4 | **Orphaned data** | Message reference conversation đã bị xóa. Foreign key violation? | 🟡 |
| 13.5 | **Soft delete vs Hard delete** | Xóa tin nhắn: giữ record (soft) hay xóa hẳn (hard)? GDPR compliance? | 🟠 |
| 13.6 | **Backup & restore** | User đổi điện thoại, muốn restore chat history. Supported? | 🟡 |
| 13.7 | **Data export** | User muốn export toàn bộ chat history. Format? JSON? PDF? | 🟢 |
| 13.8 | **Clear cache vs Clear data** | Clear cache chỉ xóa media cache. Clear data xóa cả DB local → phải re-sync | 🟡 |

---

## 14. ⏰ Thời Gian & Timezone

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 14.1 | **Users ở multiple timezones** | User VN (UTC+7) chat với user US (UTC-5). Hiển thị giờ local mỗi user | 🟠 |
| 14.2 | **Đổi timezone** | User đi du lịch, timezone thay đổi. Timestamps hiện đúng? | 🟡 |
| 14.3 | **Daylight Saving Time** | Một số nước đổi giờ mùa hè. "2 giờ trước" tính đúng? | 🟡 |
| 14.4 | **"Hôm nay" vs "Hôm qua" boundary** | Tin nhắn lúc 23:59 → reload lúc 00:01 → "Hôm nay" hay "Hôm qua"? | 🟡 |
| 14.5 | **Relative time display** | "vừa xong" → "2 phút trước" → "14:30" → "Hôm qua" → "20/05/2026" | 🟢 |
| 14.6 | **User chỉnh sai đồng hồ** | Đồng hồ máy sai 1 năm. Tin nhắn hiển thị "from the future"? | 🟡 |
| 14.7 | **Server time vs display time** | Store UTC trên server, convert sang local time trên client | 🟡 |

---

## 15. 🔀 Concurrency & Race Conditions

| # | Edge Case | Mô tả | Mức độ |
|---|-----------|-------|--------|
| 15.1 | **Đọc tin nhắn trên 2 devices cùng lúc** | Read receipt sync: device A mark read, device B cũng phải cập nhật | 🟡 |
| 15.2 | **2 admin cùng kick 1 member** | Concurrent kick → double system message? Error trên request thứ 2? | 🟡 |
| 15.3 | **Gửi tin + bị kick cùng lúc** | User gửi tin nhắn vào group đúng lúc bị kick. Tin có được chấp nhận? | 🟡 |
| 15.4 | **Delete conversation + nhận tin mới cùng lúc** | Tin nhắn mới đến cho conversation đã deleted. Re-create? Ignore? | 🟠 |
| 15.5 | **Edit message + delete message cùng lúc** | User A edit, user B (admin) delete cùng tin. Ai thắng? | 🟡 |
| 15.6 | **Rapid reaction toggle** | Like → unlike → like → unlike nhanh. Server nhận đúng state cuối? | 🟡 |
| 15.7 | **Multiple file uploads + message send** | Gửi tin kèm 5 ảnh. Nếu 3 upload thành công, 2 fail? Partial send? | 🟠 |

---

## 📊 Tổng Kết

| Category | Số lượng | 🔴 Critical | 🟠 High | 🟡 Medium | 🟢 Low |
|----------|---------|------------|---------|-----------|--------|
| Mạng & Kết nối | 10 | 3 | 4 | 2 | 1 |
| Tin nhắn | 18 | 2 | 6 | 8 | 2 |
| Real-time & Sync | 11 | 3 | 4 | 4 | 0 |
| File & Media | 16 | 2 | 5 | 7 | 2 |
| Group Chat | 12 | 2 | 3 | 5 | 2 |
| Auth & Session | 10 | 4 | 3 | 3 | 0 |
| UI/UX | 17 | 0 | 5 | 8 | 4 |
| Notifications | 10 | 0 | 3 | 7 | 0 |
| Tìm kiếm | 8 | 0 | 3 | 4 | 1 |
| Bảo mật | 10 | 4 | 3 | 3 | 0 |
| Hiệu năng | 10 | 2 | 4 | 4 | 0 |
| Đa nền tảng | 11 | 0 | 3 | 5 | 3 |
| Dữ liệu | 8 | 2 | 2 | 3 | 1 |
| Thời gian | 7 | 0 | 1 | 4 | 2 |
| Concurrency | 7 | 0 | 2 | 5 | 0 |
| **TỔNG** | **165** | **24** | **51** | **72** | **18** |

> [!IMPORTANT]
> **24 edge cases Critical** cần được handle ngay từ Phase 1-2 (đặc biệt: network resilience, message dedup, auth security, SQL injection).

> [!TIP]
> **Chiến lược xử lý:**
> - 🔴 **Critical**: Bắt buộc xử lý trong sprint đầu tiên, viết unit test cover
> - 🟠 **High**: Xử lý trong sprint tương ứng của từng feature
> - 🟡 **Medium**: Xử lý trong phase Polish (Phase 6) hoặc backlog
> - 🟢 **Low**: Nice-to-have, fix khi có thời gian
