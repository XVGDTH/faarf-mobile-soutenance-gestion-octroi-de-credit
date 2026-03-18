// // import 'package:faarf/mon_app/chat/views/chat.dart';
// // import 'package:faarf/mon_app/constantes/couleurs.dart';
// // import 'package:faarf/mon_app/suivi_dossier/views/suivi_dossier.dart';
// // import 'package:faarf/mon_app/profil_&_securite/views/profil_et_securite.dart';
// // import 'package:flutter/material.dart';
// // import 'package:faarf/mon_app/prendre_credit/views/prendre_credit.dart';

// // class CustomBottomMenu extends StatelessWidget {
// //   final int currentIndex;
// //   final Function(int) onTap;

// //   const CustomBottomMenu({
// //     super.key,
// //     required this.currentIndex,
// //     required this.onTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return BottomNavigationBar(
// //       currentIndex: currentIndex,
// //       onTap: (index) {
// //         // Navigation spéciale pour l'index 1 (Prendre un crédit)
// //         if (index == 1) {
// //           Navigator.push(
// //             context,
// //             MaterialPageRoute(builder: (context) => const PrendreCredit()),
// //           );
// //         } else {
// //           switch (index) {
// //             case 0:
// //               // Accueil
// //               onTap(0);
// //               break;
// //             case 2:
// //               // Écheance
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(
// //                   builder: (context) => const SuiviDossier(),
// //                 ), // Remplacez par votre page
// //               );
// //               break;
// //             case 3:
// //               // Mes transactions
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(
// //                   builder: (context) => const MonProfil(),
// //                 ), // Remplacez par votre page
// //               );
// //               break;
// //             case 4:
// //               // Chat
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(
// //                   builder: (context) => const Chat(),
// //                 ), // Remplacez par votre page
// //               );
// //               break;
// //             default:
// //               onTap(index);
// //           }

// //           // Comportement standard pour les autres onglets
// //           onTap(index);
// //         }
// //       },
// //       type: BottomNavigationBarType.fixed,
// //       backgroundColor: AppColors.blanc,
// //       selectedItemColor: AppColors.bordeaux,
// //       unselectedItemColor: AppColors.noir.withOpacity(0.5),
// //       selectedLabelStyle: const TextStyle(
// //         fontWeight: FontWeight.bold,
// //         fontSize: 12,
// //       ),
// //       unselectedLabelStyle: const TextStyle(fontSize: 12),
// //       items: [
// //         BottomNavigationBarItem(
// //           icon: Icon(Icons.home_outlined),
// //           activeIcon: Icon(Icons.home),
// //           label: 'Accueil',
// //         ),

// //         BottomNavigationBarItem(
// //           icon: Icon(Icons.calendar_today_outlined),
// //           activeIcon: Icon(Icons.calendar_today), // ✅ Simplifié
// //           label: 'Prendre un crédit',
// //         ),

// //         BottomNavigationBarItem(
// //           icon: Icon(Icons.account_balance_wallet_outlined),
// //           activeIcon: Icon(Icons.account_balance_wallet),
// //           label: 'Suivi de crédit',
// //         ),

// //         BottomNavigationBarItem(
// //           icon: Icon(Icons.credit_card_outlined),
// //           activeIcon: Icon(Icons.credit_card),
// //           label: 'Profil & Sécurité',
// //         ),

// //         BottomNavigationBarItem(
// //           icon: Icon(Icons.local_offer_outlined),
// //           activeIcon: Icon(Icons.local_offer),
// //           label: 'Chat',
// //         ),
// //       ],
// //     );
// //   }
// // }

// import 'package:faarf/mon_app/constantes/couleurs.dart';
// import 'package:faarf/mon_app/notifications/views/notifications.dart';
// import 'package:faarf/mon_app/suivi_dossier/views/suivi_dossier.dart';
// import 'package:faarf/mon_app/profil_&_securite/views/profil_et_securite.dart';
// import 'package:flutter/material.dart';
// import 'package:faarf/mon_app/prendre_credit/views/prendre_credit.dart';

// class CustomBottomMenu extends StatelessWidget {
//   final int currentIndex;
//   final Function(int) onTap;

//   const CustomBottomMenu({
//     super.key,
//     required this.currentIndex,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return BottomNavigationBar(
//       currentIndex: currentIndex,
//       onTap: (index) {
//         switch (index) {
//           case 0:
//             // Accueil — on remonte à la racine plutôt que de pusher
//             Navigator.of(context).popUntil((route) => route.isFirst);
//             break;
//           case 1:
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => const PrendreCredit()),
//             );
//             break;
//           case 2:
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => const SuiviDossier()),
//             );
//             break;
//           case 3:
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => const MonProfil()),
//             );
//             break;
//           case 4:
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => const NotificationsPage(),
//               ),
//             );
//             break;
//         }
//       },
//       type: BottomNavigationBarType.fixed,
//       backgroundColor: AppColors.blanc,
//       selectedItemColor: AppColors.bordeaux,
//       unselectedItemColor: AppColors.noir.withOpacity(0.5),
//       selectedLabelStyle: const TextStyle(
//         fontWeight: FontWeight.bold,
//         fontSize: 12,
//       ),
//       unselectedLabelStyle: const TextStyle(fontSize: 12),
//       items: const [
//         BottomNavigationBarItem(
//           icon: Icon(Icons.home_outlined),
//           activeIcon: Icon(Icons.home),
//           label: 'Accueil',
//         ),

//         BottomNavigationBarItem(
//           icon: Icon(Icons.calendar_today_outlined),
//           activeIcon: Icon(Icons.calendar_today),
//           label: 'Prendre un crédit',
//         ),

//         BottomNavigationBarItem(
//           icon: Icon(Icons.account_balance_wallet_outlined),
//           activeIcon: Icon(Icons.account_balance_wallet),
//           label: 'Suivi de crédit',
//         ),

//         BottomNavigationBarItem(
//           icon: Icon(Icons.credit_card_outlined),
//           activeIcon: Icon(Icons.credit_card),
//           label: 'Profil & Sécurité',
//         ),

//         BottomNavigationBarItem(
//           icon: Icon(Icons.chat_bubble_outline),
//           activeIcon: Icon(Icons.chat_bubble),
//           label: 'Messages',
//         ),
//       ],
//     );
//   }
// }

import 'package:faarf/mon_app/constantes/couleurs.dart';
import 'package:faarf/mon_app/notifications/views/notifications.dart';
import 'package:faarf/mon_app/suivi_dossier/views/suivi_dossier.dart';
import 'package:faarf/mon_app/profil_&_securite/views/profil_et_securite.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:faarf/mon_app/prendre_credit/views/prendre_credit.dart';

class CustomBottomMenu extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomMenu({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<CustomBottomMenu> createState() => _CustomBottomMenuState();
}

class _CustomBottomMenuState extends State<CustomBottomMenu> {
  int _notifNonLues = 0;

  @override
  void initState() {
    super.initState();
    _chargerNonLues();
  }

  Future<void> _chargerNonLues() async {
    try {
      final result = await ApiService.getNotifications();
      if (mounted && result['success'] == true) {
        setState(() => _notifNonLues = result['non_lues'] ?? 0);
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: widget.currentIndex,
      onTap: (index) {
        switch (index) {
          case 0:
            Navigator.of(context).popUntil((route) => route.isFirst);
            break;
          case 1:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PrendreCredit()),
            );
            break;
          case 2:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SuiviDossier()),
            );
            break;
          case 3:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MonProfil()),
            );
            break;
          case 4:
            // ✅ Remet à 0 visuellement puis recharge au retour
            setState(() => _notifNonLues = 0);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NotificationsPage()),
            ).then((_) => _chargerNonLues());
            break;
        }
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.blanc,
      selectedItemColor: AppColors.bordeaux,
      unselectedItemColor: AppColors.noir.withOpacity(0.5),
      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 12,
      ),
      unselectedLabelStyle: const TextStyle(fontSize: 12),
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Accueil',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.calendar_today_outlined),
          activeIcon: Icon(Icons.calendar_today),
          label: 'Prendre un crédit',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.account_balance_wallet_outlined),
          activeIcon: Icon(Icons.account_balance_wallet),
          label: 'Suivi de crédit',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.credit_card_outlined),
          activeIcon: Icon(Icons.credit_card),
          label: 'Profil & Sécurité',
        ),

        // ✅ Notifications avec badge rouge
        BottomNavigationBarItem(
          icon: _badgeIcone(Icons.notifications_outlined, actif: false),
          activeIcon: _badgeIcone(Icons.notifications, actif: true),
          label: 'Notifications',
        ),
      ],
    );
  }

  /// Icône avec badge rouge si notifications non lues
  Widget _badgeIcone(IconData icone, {required bool actif}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(icone),
        if (_notifNonLues > 0)
          Positioned(
            top: -5,
            right: -8,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
              child: Text(
                _notifNonLues > 99 ? '99+' : '$_notifNonLues',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}
