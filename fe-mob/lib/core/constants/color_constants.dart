import 'package:flutter/material.dart';

abstract class AppColors {
  // Backgrounds
  static const Color background = Color(0xFF0D1117);
  static const Color surface = Color(0xFF161B22);
  static const Color card = Color(0xFF1C2230);
  static const Color cardElevated = Color(0xFF21262D);
  static const Color divider = Color(0xFF30363D);

  // Primary
  static const Color primary = Color(0xFF0EA5E9);
  static const Color primaryLight = Color(0xFF38BDF8);
  static const Color primaryDark = Color(0xFF0284C7);
  static const Color primarySurface = Color(0x1A0EA5E9);

  // Semantic
  static const Color success = Color(0xFF10B981);
  static const Color successSurface = Color(0x1A10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningSurface = Color(0x1AF59E0B);
  static const Color danger = Color(0xFFEF4444);
  static const Color dangerSurface = Color(0x1AEF4444);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoSurface = Color(0x1A3B82F6);

  // Text
  static const Color textPrimary = Color(0xFFF0F6FC);
  static const Color textSecondary = Color(0xFF8B949E);
  static const Color textTertiary = Color(0xFF6E7681);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Status Colors
  static const Color statusDraft = Color(0xFF6E7681);
  static const Color statusPlanned = Color(0xFF8B5CF6);
  static const Color statusScheduled = Color(0xFF3B82F6);
  static const Color statusInProgress = Color(0xFF0EA5E9);
  static const Color statusOnHold = Color(0xFFF97316);
  static const Color statusCompleted = Color(0xFF10B981);
  static const Color statusCancelled = Color(0xFFEF4444);

  // Priority Colors
  static const Color priorityLow = Color(0xFF6E7681);
  static const Color priorityMedium = Color(0xFFF59E0B);
  static const Color priorityHigh = Color(0xFFF97316);
  static const Color priorityCritical = Color(0xFFEF4444);

  // Issue Type Colors
  static const Color issueEquipment = Color(0xFFEF4444);
  static const Color issueMaterial = Color(0xFFF97316);
  static const Color issueSafety = Color(0xFFF59E0B);
  static const Color issueProcess = Color(0xFF8B5CF6);
  static const Color issueQuality = Color(0xFF3B82F6);
  static const Color issueEnvironment = Color(0xFF10B981);
  static const Color issueOther = Color(0xFF6E7681);

  // OCR Confidence
  static const Color confidenceHigh = Color(0xFF10B981);
  static const Color confidenceMedium = Color(0xFFF59E0B);
  static const Color confidenceLow = Color(0xFFEF4444);
  static const Color confidenceHighlight = Color(0x33F59E0B);
}
