import 'package:flutter/material.dart';

// ════════════════════════════════════════════
//  PALETTE GLOBALE — couleur.dart
//  Usage : import 'couleur.dart';
//  Puis   : color: AppColors.bordeaux
// ════════════════════════════════════════════
class AppColors {
  // Constructeur privé — classe utilitaire non instanciable
  AppColors._();

  // ── Famille bordeaux ──────────────────────
  static const Color bordeaux = Color(0xFF7A0000);
  static const Color bordeauxDark = Color(0xFF4A0000);

  // ── Famille jaune / or ────────────────────
  static const Color jaune = Color(0xFFFFD700);
  static const Color jauneVif = Color(0xFFFFCC00);

  // ── Famille orange ────────────────────────
  static const Color orange = Color(0xFFE55A00);

  // ── Famille noirs ─────────────────────────
  static const Color noir = Color(0xFF0D0D0D);
  static const Color noirChaud = Color(0xFF1C0A00);

  // ── Blanc ─────────────────────────────────
  static const Color blanc = Color(0xFFFFFFFF);
}
