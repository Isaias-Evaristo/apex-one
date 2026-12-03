import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  // Identidade Pega Noturna
  static const ink = Color(0xFF15191E);
  static const accent = Color(0xFF28A99E);
  static const warmPearl = Color(0xFFF7F5EF);
  static const graphite = Color(0xFF20242A);
  static const gold = Color(0xFFD4A84B);

  // Superfícies e textos
  static const surface = Color(0xFFFFFFFF);
  static const surfaceSoft = Color(0xFFF0F4F2);
  static const textSecondary = Color(0xFF5F6B66);
  static const textMuted = Color(0xFF7B8580);
  static const border = Color(0xFFDDE5E1);
  static const shadow = Color(0x1F15191E);

  // Cores dos cartões
  static const cardPine = Color(0xFF276B64);
  static const cardCopper = Color(0xFFC66A3D);
  static const cardPlum = Color(0xFF744A68);
  static const cardSlate = Color(0xFF3C5667);

  // Compatibilidade com as telas atuais
  static const primary = accent;
  static const navy = ink;
  static const white = surface;
  static const backgroundStart = warmPearl;
  static const backgroundEnd = Color(0xFFE8F1ED);
  static const progressTrack = Color(0xFFD6E3DE);
}
