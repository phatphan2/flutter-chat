/// App-wide string constants
abstract class AppConstants {
  AppConstants._();

  static const String appName = 'Chat App';
  static const String appVersion = '1.0.0';

  // Message limits
  static const int messageMaxLength = 10000;
  static const int messagePageSize = 50;
  static const int conversationPageSize = 30;
  static const int searchPageSize = 20;

  // File limits
  static const int maxFileSizeBytes = 100 * 1024 * 1024; // 100MB
  static const int maxImageSizeBytes = 10 * 1024 * 1024;  // 10MB
  static const int imageCompressQuality = 85;
  static const int imageThumbnailSize = 200;

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 60);
  static const Duration typingDebounce = Duration(milliseconds: 500);
  static const Duration typingTimeout = Duration(seconds: 5);
  static const Duration messageRetryDelay = Duration(seconds: 3);
  static const int messageMaxRetries = 3;

  // WebSocket
  static const Duration wsReconnectDelay = Duration(seconds: 2);
  static const int wsMaxReconnectAttempts = 10;

  // Pagination
  static const int initialMessageLoad = 50;
  static const int paginationThreshold = 10; // Load more when 10 items from top

  // Offline queue
  static const int offlineQueueMaxSize = 100;

  // UI
  static const Duration animationFast = Duration(milliseconds: 150);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  static const int maxReactionTypes = 6;

  // Desktop
  static const double minWindowWidth = 800;
  static const double minWindowHeight = 600;
  static const double defaultWindowWidth = 1280;
  static const double defaultWindowHeight = 800;
}
