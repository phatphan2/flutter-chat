/// Spacing và sizing tokens
abstract class AppDimensions {
  AppDimensions._();

  // ─── Spacing ──────────────────────────────────────────
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 48;

  // ─── Border Radius ────────────────────────────────────
  static const double radiusXs = 4;
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 20;
  static const double radiusRound = 100;

  // ─── Icon Sizes ───────────────────────────────────────
  static const double iconSm = 16;
  static const double iconMd = 20;
  static const double iconLg = 24;
  static const double iconXl = 32;

  // ─── Avatar Sizes ─────────────────────────────────────
  static const double avatarXs = 24;
  static const double avatarSm = 32;
  static const double avatarMd = 40;
  static const double avatarLg = 48;
  static const double avatarXl = 64;
  static const double avatarXxl = 96;

  // ─── Chat Specific ────────────────────────────────────
  static const double messageBubbleMaxWidth = 0.75; // 75% of screen width
  static const double inputBarMinHeight = 52;
  static const double inputBarMaxHeight = 150;
  static const double conversationTileHeight = 72;

  // ─── Desktop Layout ───────────────────────────────────
  static const double sidebarWidth = 72;
  static const double conversationPanelWidth = 320;
  static const double detailPanelWidth = 300;
  static const double desktopBreakpoint = 900;
  static const double tabletBreakpoint = 600;

  // ─── Bottom Nav ───────────────────────────────────────
  static const double bottomNavHeight = 64;

  // ─── App Bar ──────────────────────────────────────────
  static const double appBarHeight = 56;
}
