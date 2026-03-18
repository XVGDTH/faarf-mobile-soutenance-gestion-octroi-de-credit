// import 'package:faarf/mon_app/constantes/couleurs.dart';
// import 'package:flutter/material.dart';

// class UserIcons {
//   UserIcons._();

//   /// Avatar utilisateur avec initiales
//   static Widget userAvatar({String initials = "SB", double size = 40}) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         color: AppColors.blanc.withOpacity(0.2),
//         shape: BoxShape.circle,
//         border: Border.all(color: AppColors.blanc, width: 1),
//       ),
//       child: Center(
//         child: Text(
//           initials,
//           style: TextStyle(
//             color: AppColors.blanc,
//             fontWeight: FontWeight.bold,
//             fontSize: size * 0.4,
//           ),
//         ),
//       ),
//     );
//   }

//   /// Icône personnalisée pour les sections (ex: cible/carte)
//   static Widget sectionIcon(IconData icon, {Color color = AppColors.bordeaux}) {
//     return Icon(icon, color: color, size: 24);
//   }
// }

import 'package:faarf/mon_app/constantes/couleurs.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:flutter/material.dart';

class UserIcons {
  UserIcons._();

  /// Avatar statique — utilise ce widget quand tu passes les initiales manuellement
  static Widget userAvatar({String initials = '--', double size = 40}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.blanc.withOpacity(0.2),
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.blanc, width: 1),
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            color: AppColors.blanc,
            fontWeight: FontWeight.bold,
            fontSize: size * 0.4,
          ),
        ),
      ),
    );
  }

  /// ✅ Avatar DYNAMIQUE — charge les initiales automatiquement depuis l'API
  static Widget userAvatarAuto({double size = 40}) {
    return _UserAvatarAuto(size: size);
  }

  /// Icône personnalisée pour les sections
  static Widget sectionIcon(IconData icon, {Color color = AppColors.bordeaux}) {
    return Icon(icon, color: color, size: 24);
  }
}

/// Widget interne avec state pour charger les initiales
class _UserAvatarAuto extends StatefulWidget {
  final double size;
  const _UserAvatarAuto({required this.size});

  @override
  State<_UserAvatarAuto> createState() => _UserAvatarAutoState();
}

class _UserAvatarAutoState extends State<_UserAvatarAuto> {
  String _initiales = '--';

  @override
  void initState() {
    super.initState();
    _chargerInitiales();
  }

  Future<void> _chargerInitiales() async {
    try {
      // ✅ Étape 1 — Cache local d'abord (instantané, pas d'attente réseau)
      final userCache = await ApiService.getUser();
      if (userCache != null && mounted) {
        final nom = userCache['nom'] ?? '';
        final prenom = userCache['prenom'] ?? '';
        setState(() {
          _initiales = _calculerInitiales(
            nom: nom,
            prenom: prenom,
            initiales: userCache['initiales'],
          );
        });
      }

      // ✅ Étape 2 — API pour données fraîches
      final response = await ApiService.getProfil();
      if (mounted && response['success'] == true) {
        final user = response['user'];
        setState(() {
          _initiales = _calculerInitiales(
            nom: user['nom'] ?? '',
            prenom: user['prenom'] ?? '',
            initiales: user['initiales'],
          );
        });
      }
    } catch (e) {
      debugPrint('Erreur chargement initiales: $e');
    }
  }

  /// Calcule les initiales depuis nom+prénom ou utilise le champ `initiales` si présent
  String _calculerInitiales({
    required String nom,
    required String prenom,
    String? initiales,
  }) {
    if (initiales != null && initiales.isNotEmpty) {
      return initiales.toUpperCase();
    }
    if (prenom.isNotEmpty && nom.isNotEmpty) {
      return '${prenom[0]}${nom[0]}'.toUpperCase();
    }
    if (prenom.isNotEmpty) return prenom[0].toUpperCase();
    if (nom.isNotEmpty) return nom[0].toUpperCase();
    return '--';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        color: AppColors.blanc.withOpacity(0.2),
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.blanc, width: 1),
      ),
      child: Center(
        child: Text(
          _initiales,
          style: TextStyle(
            color: AppColors.blanc,
            fontWeight: FontWeight.bold,
            fontSize: widget.size * 0.4,
          ),
        ),
      ),
    );
  }
}
