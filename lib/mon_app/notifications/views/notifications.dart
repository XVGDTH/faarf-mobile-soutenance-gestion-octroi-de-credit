// import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
// import 'package:faarf/mon_app/constantes/menu.dart';
// import 'package:faarf/mon_app/services/api_service.dart';
// import 'package:flutter/material.dart';

// class NotificationModel {
//   final String title;
//   final String description;
//   final DateTime date;
//   final bool isRead;
//   final IconData icon;
//   final Color iconColor;

//   NotificationModel({
//     required this.title,
//     required this.description,
//     required this.date,
//     required this.isRead,
//     required this.icon,
//     required this.iconColor,
//   });
// }

// class NotificationsPage extends StatefulWidget {
//   const NotificationsPage({super.key});

//   @override
//   State<NotificationsPage> createState() => _NotificationsPageState();
// }

// class _NotificationsPageState extends State<NotificationsPage> {
//   List<dynamic> _notifications = [];
//   int _nonLues = 0;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _chargerNotifications();
//   }

//   Future<void> _chargerNotifications() async {
//     try {
//       final result = await ApiService.getNotifications();
//       if (result['success'] == true && mounted) {
//         setState(() {
//           _notifications = result['notifications'];
//           _nonLues = result['non_lues'];
//           _isLoading = false;
//         });
//       }
//     } catch (e) {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }

//   Future<void> _toutLire() async {
//     await ApiService.toutLire();
//     _chargerNotifications();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F7FA),
//       appBar: AppBar(
//         backgroundColor: AppColors.bordeaux,
//         elevation: 0,
//         title: Text(
//           _nonLues > 0 ? 'Notifications ($_nonLues)' : 'Mes Notifications',
//           style: const TextStyle(color: AppColors.blanc),
//         ),
//         actions: [
//           TextButton(
//             onPressed: _toutLire,
//             child: const Text(
//               'Tout lire',
//               style: TextStyle(color: AppColors.blanc),
//             ),
//           ),
//         ],
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : _notifications.isEmpty
//           ? const Center(child: Text('Aucune notification'))
//           : RefreshIndicator(
//               onRefresh: _chargerNotifications,
//               child: ListView.builder(
//                 padding: const EdgeInsets.symmetric(vertical: 10),
//                 itemCount: _notifications.length,
//                 itemBuilder: (context, index) {
//                   final notif = _notifications[index];
//                   return _buildNotificationItem(notif);
//                 },
//               ),
//             ),
//       bottomNavigationBar: CustomBottomMenu(currentIndex: 4, onTap: (_) {}),
//     );
//   }

//   Widget _buildNotificationItem(Map<String, dynamic> notif) {
//     final bool isRead = notif['est_lue'] == true;
//     return GestureDetector(
//       onTap: () async {
//         if (!isRead) {
//           await ApiService.marquerNotificationLue(notif['id']);
//           _chargerNotifications();
//         }
//       },
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
//         padding: const EdgeInsets.all(15),
//         decoration: BoxDecoration(
//           color: isRead ? AppColors.blanc : Colors.blue.withOpacity(0.05),
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(
//             color: isRead ? Colors.grey.shade200 : Colors.blue.withOpacity(0.2),
//           ),
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: Colors.blue.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 isRead ? Icons.notifications : Icons.notifications_active,
//                 color: isRead ? Colors.grey : Colors.blue,
//                 size: 24,
//               ),
//             ),
//             const SizedBox(width: 15),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Expanded(
//                         child: Text(
//                           notif['titre'] ?? '',
//                           style: TextStyle(
//                             fontWeight: isRead
//                                 ? FontWeight.w500
//                                 : FontWeight.bold,
//                             fontSize: 15,
//                           ),
//                         ),
//                       ),
//                       if (!isRead)
//                         Container(
//                           width: 8,
//                           height: 8,
//                           decoration: const BoxDecoration(
//                             color: Colors.blue,
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                     ],
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     notif['description'] ?? '',
//                     style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     notif['created_at'] != null
//                         ? _formatDate(notif['created_at'])
//                         : '',
//                     style: const TextStyle(color: Colors.grey, fontSize: 11),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   String _formatDate(String dateStr) {
//     final date = DateTime.parse(dateStr).toLocal();
//     return '${date.day}/${date.month} à ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
//   }
// }

import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:faarf/mon_app/constantes/menu.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  List<dynamic> _notifications = [];
  int _nonLues = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _chargerNotifications();
  }

  Future<void> _chargerNotifications() async {
    try {
      final result = await ApiService.getNotifications();
      if (result['success'] == true && mounted) {
        setState(() {
          _notifications = result['notifications'];
          _nonLues = result['non_lues'] ?? 0;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _toutLire() async {
    await ApiService.toutLire();
    _chargerNotifications();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: AppColors.bordeaux,
        elevation: 0,
        title: Row(
          children: [
            const Text(
              'Notifications',
              style: TextStyle(
                color: AppColors.blanc,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            // ✅ Badge non lues dans le titre
            if (_nonLues > 0) ...[
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$_nonLues non lu${_nonLues > 1 ? 'es' : 'e'}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (_nonLues > 0)
            TextButton.icon(
              onPressed: _toutLire,
              icon: const Icon(
                Icons.done_all,
                color: AppColors.blanc,
                size: 16,
              ),
              label: const Text(
                'Tout lire',
                style: TextStyle(color: AppColors.blanc, fontSize: 13),
              ),
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _notifications.isEmpty
          ? _buildVide()
          : RefreshIndicator(
              onRefresh: _chargerNotifications,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 10),
                itemCount: _notifications.length,
                itemBuilder: (_, index) =>
                    _buildNotificationItem(_notifications[index]),
              ),
            ),
      bottomNavigationBar: CustomBottomMenu(currentIndex: 4, onTap: (_) {}),
    );
  }

  Widget _buildVide() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.notifications_off_outlined,
            size: 64,
            color: Colors.grey.withOpacity(0.4),
          ),
          const SizedBox(height: 12),
          const Text(
            'Aucune notification',
            style: TextStyle(color: Colors.grey, fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(Map<String, dynamic> notif) {
    final bool isRead = notif['est_lue'] == true;

    return GestureDetector(
      onTap: () async {
        if (!isRead) {
          await ApiService.marquerNotificationLue(notif['id']);
          _chargerNotifications();
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isRead ? AppColors.blanc : Colors.blue.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isRead ? Colors.grey.shade200 : Colors.blue.withOpacity(0.2),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icône
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isRead
                    ? Colors.grey.withOpacity(0.1)
                    : Colors.blue.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isRead ? Icons.notifications : Icons.notifications_active,
                color: isRead ? Colors.grey : Colors.blue,
                size: 24,
              ),
            ),
            const SizedBox(width: 15),

            // Contenu
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          notif['titre'] ?? '',
                          style: TextStyle(
                            fontWeight: isRead
                                ? FontWeight.w500
                                : FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      // ✅ Point rouge si non lue
                      if (!isRead)
                        Container(
                          width: 9,
                          height: 9,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    notif['description'] ?? '',
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    notif['created_at'] != null
                        ? _formatDate(notif['created_at'])
                        : '',
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(String dateStr) {
    final date = DateTime.parse(dateStr).toLocal();
    return '${date.day}/${date.month} à '
        '${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
