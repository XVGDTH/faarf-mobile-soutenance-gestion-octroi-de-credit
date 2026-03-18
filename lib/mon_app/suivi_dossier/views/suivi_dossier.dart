// import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
// import 'package:faarf/mon_app/chat/views/chat.dart';
// import 'package:faarf/mon_app/constantes/icones_user.dart';
// import 'package:faarf/mon_app/constantes/menu.dart';
// import 'package:flutter/material.dart';

// class SuiviDossier extends StatefulWidget {
//   const SuiviDossier({super.key});

//   @override
//   State<SuiviDossier> createState() => _SuiviDossierState();
// }

// class _SuiviDossierState extends State<SuiviDossier> {
//   int _selectedIndex = 1; // Index pour "Échéanciers" ou "Suivi"

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FB),
//       appBar: AppBar(
//         backgroundColor: AppColors.bordeaux,
//         elevation: 0,
//         title: const Text(
//           "Mes Demandes",
//           style: TextStyle(color: AppColors.blanc),
//         ),
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 15),
//             child: UserIcons.userAvatar(size: 35),
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // --- RÉSUMÉ RAPIDE ---
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(20),
//               color: Colors.blue,
//               child: const Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Vous avez 1 demande en cours",
//                     style: TextStyle(
//                       color: AppColors.blanc,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 5),
//                   Text(
//                     "Dernière mise à jour : Aujourd'hui à 10:45",
//                     style: TextStyle(color: AppColors.blanc, fontSize: 12),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 20),

//             // --- CARTE DE LA DEMANDE ACTUELLE ---
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: Container(
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: AppColors.blanc,
//                   borderRadius: BorderRadius.circular(20),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.05),
//                       blurRadius: 10,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               "Prêt Personnel",
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 16,
//                               ),
//                             ),
//                             Text(
//                               "N° de dossier : FAARF-98231",
//                               style: TextStyle(
//                                 color: Colors.grey,
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ],
//                         ),
//                         _buildStatusBadge("À l'étude", Colors.orange),
//                       ],
//                     ),
//                     const Divider(height: 30),
//                     _buildInfoRow("Montant demandé", "785620 fcfa"),
//                     const SizedBox(height: 10),
//                     _buildInfoRow("Durée", "12 mois"),
//                     const SizedBox(height: 10),
//                     _buildInfoRow("Mensualité", "3500 fcfa"),
//                     const SizedBox(height: 25),

//                     // Barre de progression du statut
//                     Row(
//                       children: [
//                         _buildProgressStep("Saisie", true),
//                         _buildProgressLine(true),
//                         _buildProgressStep("Étude", true, isCurrent: true),
//                         _buildProgressLine(false),
//                         _buildProgressStep("Réponse", false),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 30),

//             // --- SECTION ACTIONS ---
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20),
//               child: Text(
//                 "Actions disponibles",
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//               ),
//             ),
//             const SizedBox(height: 15),
//             _buildActionTile(
//               Icons.description_outlined,
//               "Voir mes documents envoyés",
//             ),

//             // _buildActionTile(
//             //   Icons.chat_bubble_outline,
//             //   "Contacter un conseiller",
//             // ),
//             _buildActionTile(
//               Icons.chat_bubble_outline,
//               "Contacter un conseiller",
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => const Chat()),
//                 );
//               },
//             ),

//             _buildActionTile(Icons.help_outline, "Questions fréquentes"),

//             const SizedBox(height: 30),
//           ],
//         ),
//       ),
//       // bottomNavigationBar: CustomBottomMenu(
//       //   currentIndex: _selectedIndex,
//       //   onTap: _onItemTapped,
//       // ),
//       bottomNavigationBar: CustomBottomMenu(
//         currentIndex: 2, // ✅ index fixe
//         onTap: (_) {},
//       ),
//     );
//   }

//   Widget _buildStatusBadge(String text, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(
//           color: color,
//           fontWeight: FontWeight.bold,
//           fontSize: 12,
//         ),
//       ),
//     );
//   }

//   Widget _buildInfoRow(String label, String value) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(label, style: const TextStyle(color: Colors.grey)),
//         Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
//       ],
//     );
//   }

//   Widget _buildProgressStep(
//     String label,
//     bool isDone, {
//     bool isCurrent = false,
//   }) {
//     return Column(
//       children: [
//         Container(
//           width: 30,
//           height: 30,
//           decoration: BoxDecoration(
//             color: isCurrent
//                 ? AppColors.jaune
//                 : (isDone ? Colors.green : Colors.grey.shade300),
//             shape: BoxShape.circle,
//             border: isCurrent
//                 ? Border.all(color: AppColors.blanc, width: 2)
//                 : null,
//           ),
//           child: Icon(
//             isDone && !isCurrent ? Icons.check : Icons.access_time,
//             size: 16,
//             color: isDone || isCurrent ? AppColors.blanc : Colors.grey,
//           ),
//         ),
//         const SizedBox(height: 5),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 10,
//             color: isCurrent ? AppColors.noir : Colors.grey,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildProgressLine(bool isDone) {
//     return Expanded(
//       child: Container(
//         height: 2,
//         color: isDone ? Colors.green : Colors.grey.shade300,
//         margin: const EdgeInsets.only(bottom: 15),
//       ),
//     );
//   }

//   // Widget _buildActionTile(IconData icon, String title) {
//   //   return Padding(
//   //     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
//   //     child: ListTile(
//   //       leading: Icon(icon, color: AppColors.bordeaux),
//   //       title: Text(title, style: const TextStyle(fontSize: 14)),
//   //       trailing: const Icon(Icons.chevron_right, size: 20),
//   //       tileColor: AppColors.blanc,
//   //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//   //       onTap: () {},
//   //     ),
//   //   );
//   // }
//   Widget _buildActionTile(IconData icon, String title, {VoidCallback? onTap}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
//       child: ListTile(
//         leading: Icon(icon, color: AppColors.bordeaux),
//         title: Text(title, style: const TextStyle(fontSize: 14)),
//         trailing: const Icon(Icons.chevron_right, size: 20),
//         tileColor: AppColors.blanc,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         onTap: onTap ?? () {},
//       ),
//     );
//   }
// }

import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:faarf/mon_app/chat/views/chat.dart';
import 'package:faarf/mon_app/constantes/icones_user.dart';
import 'package:faarf/mon_app/constantes/menu.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:flutter/material.dart';

class SuiviDossier extends StatefulWidget {
  const SuiviDossier({super.key});

  @override
  State<SuiviDossier> createState() => _SuiviDossierState();
}

class _SuiviDossierState extends State<SuiviDossier> {
  bool _isLoading = true;
  Map<String, dynamic>? _demande;
  List<dynamic> _documents = [];
  String _initiales = '--';
  String _statutLabel = "À l'étude";
  String _numeroContrat = '';

  @override
  void initState() {
    super.initState();
    _chargerSuivi();
  }

  Future<void> _chargerSuivi() async {
    try {
      final result = await ApiService.getSuiviDossier();
      if (result['success'] == true && mounted) {
        setState(() {
          _demande = result['demande'];
          _documents = result['demande']['documents'] ?? [];
          _initiales = result['user']['initiales'] ?? '--';
          _statutLabel = result['demande']['statut_label'] ?? "À l'étude";
          _numeroContrat = result['demande']['numero_contrat'] ?? '';
          _isLoading = false;
        });
      } else {
        if (mounted) setState(() => _isLoading = false);
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // ── Couleur du badge selon statut ──
  Color _couleurStatut(String statut) {
    switch (statut) {
      case 'approuve':
        return Colors.green;
      case 'rejete':
        return Colors.red;
      case 'signe':
        return Colors.blue;
      default:
        return Colors.orange;
    }
  }

  // ── Étapes de progression ──
  int _etapeActuelle() {
    switch (_demande?['statut']) {
      case 'documents_soumis':
        return 1;
      case 'kyc_valide':
        return 2;
      case 'signe':
        return 3;
      case 'approuve':
        return 3;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: AppColors.bordeaux,
        elevation: 0,
        title: const Text(
          "Mes Demandes",
          style: TextStyle(color: AppColors.blanc),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            // ✅ Initiales dynamiques dans l'avatar
            child: UserIcons.userAvatar(size: 35, initials: _initiales),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _demande == null
          ? _buildAucuneDemande()
          : RefreshIndicator(
              onRefresh: _chargerSuivi,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── RÉSUMÉ RAPIDE ──
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      color: Colors.blue,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Vous avez 1 demande en cours",
                            style: TextStyle(
                              color: AppColors.blanc,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "Dernière mise à jour : ${_formatDate(_demande!['created_at'])}",
                            style: const TextStyle(
                              color: AppColors.blanc,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ── CARTE DEMANDE ──
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.blanc,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Prêt Personnel",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      "N° : ${_numeroContrat.isNotEmpty ? _numeroContrat : 'En cours'}",
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                _buildStatusBadge(
                                  _statutLabel,
                                  _couleurStatut(_demande!['statut']),
                                ),
                              ],
                            ),
                            const Divider(height: 30),
                            // ✅ Données dynamiques depuis l'API
                            _buildInfoRow(
                              "Montant demandé",
                              "${_formatMontant(_demande!['montant'])} FCFA",
                            ),
                            const SizedBox(height: 10),
                            _buildInfoRow(
                              "Durée",
                              "${_demande!['duree']} mois",
                            ),
                            const SizedBox(height: 10),
                            _buildInfoRow(
                              "Mensualité",
                              "${_formatMontant(_demande!['mensualite'])} FCFA/mois",
                            ),
                            const SizedBox(height: 10),
                            _buildInfoRow(
                              "Frais de service",
                              "${_formatMontant(_demande!['frais_service'])} FCFA",
                            ),
                            const SizedBox(height: 25),

                            // ── Barre de progression ──
                            Row(
                              children: [
                                _buildProgressStep(
                                  "Saisie",
                                  _etapeActuelle() >= 0,
                                  isCurrent: _etapeActuelle() == 0,
                                ),
                                _buildProgressLine(_etapeActuelle() >= 1),
                                _buildProgressStep(
                                  "Documents",
                                  _etapeActuelle() >= 1,
                                  isCurrent: _etapeActuelle() == 1,
                                ),
                                _buildProgressLine(_etapeActuelle() >= 2),
                                _buildProgressStep(
                                  "Étude",
                                  _etapeActuelle() >= 2,
                                  isCurrent: _etapeActuelle() == 2,
                                ),
                                _buildProgressLine(_etapeActuelle() >= 3),
                                _buildProgressStep(
                                  "Réponse",
                                  _etapeActuelle() >= 3,
                                  isCurrent: _etapeActuelle() == 3,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // ── ACTIONS ──
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        "Actions disponibles",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    // ✅ Voir documents envoyés
                    _buildActionTile(
                      Icons.description_outlined,
                      "Voir mes documents envoyés",
                      badge: _documents.isNotEmpty
                          ? '${_documents.length}'
                          : null,
                      onTap: _documents.isEmpty
                          ? null
                          : () => _ouvrirDocuments(),
                    ),

                    _buildActionTile(
                      Icons.chat_bubble_outline,
                      "Contacter un conseiller",
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const Chat()),
                      ),
                    ),

                    _buildActionTile(
                      Icons.help_outline,
                      "Questions fréquentes",
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
      bottomNavigationBar: CustomBottomMenu(currentIndex: 2, onTap: (_) {}),
    );
  }

  // ── Dialog documents ──
  // void _ouvrirDocuments() {
  //   showModalBottomSheet(
  //     context: context,
  //     backgroundColor: Colors.white,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  //     ),
  //     builder: (_) => Padding(
  //       padding: const EdgeInsets.all(20),
  //       child: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           const Text(
  //             "Mes documents envoyés",
  //             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
  //           ),
  //           const SizedBox(height: 15),
  //           ..._documents
  //               .map(
  //                 (doc) => Container(
  //                   margin: const EdgeInsets.only(bottom: 10),
  //                   padding: const EdgeInsets.all(14),
  //                   decoration: BoxDecoration(
  //                     color: Colors.green.shade50,
  //                     borderRadius: BorderRadius.circular(12),
  //                     border: Border.all(color: Colors.green.shade200),
  //                   ),
  //                   child: Row(
  //                     children: [
  //                       Icon(Icons.check_circle, color: Colors.green.shade600),
  //                       const SizedBox(width: 12),
  //                       Expanded(
  //                         child: Column(
  //                           crossAxisAlignment: CrossAxisAlignment.start,
  //                           children: [
  //                             Text(
  //                               doc['label'] ?? doc['type'],
  //                               style: const TextStyle(
  //                                 fontWeight: FontWeight.w600,
  //                                 fontSize: 14,
  //                               ),
  //                             ),
  //                             Text(
  //                               doc['nom_fichier'] ?? '',
  //                               style: TextStyle(
  //                                 color: Colors.grey.shade600,
  //                                 fontSize: 12,
  //                               ),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                       Icon(
  //                         Icons.insert_drive_file_outlined,
  //                         color: Colors.grey.shade500,
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               )
  //               .toList(),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  void _ouvrirDocuments() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true, // ✅ Fix overflow — permet la hauteur dynamique
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.6, // 60% de l'écran au départ
        minChildSize: 0.4,
        maxChildSize: 0.92, // max 92% de l'écran
        expand: false,
        builder: (_, scrollController) => Column(
          children: [
            // ── Barre de drag ──
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Mes documents (${_documents.length})",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(),
            // ✅ Liste scrollable — plus d'overflow
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                itemCount: _documents.length,
                itemBuilder: (_, index) {
                  final doc = _documents[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green.shade600),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                doc['label'] ?? doc['type'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                doc['nom_fichier'] ?? '',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.insert_drive_file_outlined,
                          color: Colors.grey.shade500,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAucuneDemande() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.folder_open, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 20),
          Text(
            "Aucune demande en cours",
            style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
          ),
          const SizedBox(height: 10),
          Text(
            "Commencez par faire une demande de prêt",
            style: TextStyle(color: Colors.grey.shade400, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // ── Helpers ──
  String _formatMontant(dynamic val) {
    if (val == null) return '0';
    final num = double.tryParse(val.toString()) ?? 0;
    return num.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]} ',
    );
  }

  String _formatDate(dynamic dateStr) {
    if (dateStr == null) return '';
    final date = DateTime.tryParse(dateStr.toString());
    if (date == null) return '';
    return "${date.day}/${date.month}/${date.year} à ${date.hour}:${date.minute.toString().padLeft(2, '0')}";
  }

  Widget _buildStatusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildProgressStep(
    String label,
    bool isDone, {
    bool isCurrent = false,
  }) {
    return Column(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: isCurrent
                ? AppColors.jaune
                : (isDone ? Colors.green : Colors.grey.shade300),
            shape: BoxShape.circle,
          ),
          child: Icon(
            isDone && !isCurrent ? Icons.check : Icons.access_time,
            size: 14,
            color: isDone || isCurrent ? AppColors.blanc : Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 9,
            color: isCurrent ? AppColors.noir : Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressLine(bool isDone) {
    return Expanded(
      child: Container(
        height: 2,
        color: isDone ? Colors.green : Colors.grey.shade300,
        margin: const EdgeInsets.only(bottom: 15),
      ),
    );
  }

  Widget _buildActionTile(
    IconData icon,
    String title, {
    String? badge,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: ListTile(
        leading: Icon(icon, color: AppColors.bordeaux),
        title: Text(title, style: const TextStyle(fontSize: 14)),
        trailing: badge != null
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.shade600,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : const Icon(Icons.chevron_right, size: 20),
        tileColor: AppColors.blanc,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onTap: onTap ?? () {},
      ),
    );
  }
}
