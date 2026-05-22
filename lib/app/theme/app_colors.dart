import 'package:flutter/material.dart';

/// Design token — toàn bộ màu sắc của app
abstract class AppColors {
  AppColors._();

  // ─── Primary (Indigo) ─────────────────────────────────
  static const primary = Color(0xFF6366F1);
  static const primaryDark = Color(0xFF818CF8);
  static const primaryContainer = Color(0xFFE0E7FF);
  static const primaryContainerDark = Color(0xFF312E81);

  // ─── Secondary (Violet) ───────────────────────────────
  static const secondary = Color(0xFF8B5CF6);
  static const secondaryDark = Color(0xFFA78BFA);

  // ─── Surface (Light) ──────────────────────────────────
  static const surfaceLight = Color(0xFFFFFFFF);
  static const surfaceVariantLight = Color(0xFFF1F5F9);
  static const backgroundLight = Color(0xFFF8FAFC);
  static const onSurfaceLight = Color(0xFF1E293B);
  static const onSurfaceVariantLight = Color(0xFF64748B);

  // ─── Surface (Dark) ───────────────────────────────────
  static const surfaceDark = Color(0xFF1E1E2E);
  static const surfaceVariantDark = Color(0xFF2A2A3E);
  static const backgroundDark = Color(0xFF0F0F1A);
  static const onSurfaceDark = Color(0xFFE2E8F0);
  static const onSurfaceVariantDark = Color(0xFF94A3B8);

  // ─── Chat Bubbles ─────────────────────────────────────
  static const sentBubble = Color(0xFF6366F1);
  static const sentBubbleDark = Color(0xFF4F46E5);
  static const receivedBubble = Color(0xFFF1F5F9);
  static const receivedBubbleDark = Color(0xFF2A2A3E);
  static const sentBubbleText = Color(0xFFFFFFFF);
  static const receivedBubbleText = Color(0xFF1E293B);
  static const receivedBubbleTextDark = Color(0xFFE2E8F0);

  // ─── Status ───────────────────────────────────────────
  static const online = Color(0xFF22C55E);
  static const onlineDark = Color(0xFF4ADE80);
  static const away = Color(0xFFF59E0B);
  static const busy = Color(0xFFEF4444);
  static const offline = Color(0xFF94A3B8);

  // ─── Semantic ─────────────────────────────────────────
  static const error = Color(0xFFEF4444);
  static const errorDark = Color(0xFFF87171);
  static const success = Color(0xFF22C55E);
  static const warning = Color(0xFFF59E0B);
  static const info = Color(0xFF3B82F6);

  // ─── Message Status ───────────────────────────────────
  static const messageSent = Color(0xFF94A3B8);         // ✓
  static const messageDelivered = Color(0xFF94A3B8);    // ✓✓
  static const messageRead = Color(0xFF6366F1);         // ✓✓ biru
  static const messageFailed = Color(0xFFEF4444);       // ✗

  // ─── Gradient ─────────────────────────────────────────
  static const List<Color> primaryGradient = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
  ];
}
