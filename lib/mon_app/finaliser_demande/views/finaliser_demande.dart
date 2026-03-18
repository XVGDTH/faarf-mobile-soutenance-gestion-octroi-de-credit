// import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
// import 'package:faarf/mon_app/constantes/icones_user.dart';
// import 'package:faarf/mon_app/constantes/menu.dart';
// import 'package:flutter/material.dart';

// class FinaliserDemande extends StatefulWidget {
//   const FinaliserDemande({super.key});

//   @override
//   State<FinaliserDemande> createState() => _FinaliserDemandeState();
// }

// class _FinaliserDemandeState extends State<FinaliserDemande> {
//   int _selectedIndex = 2;

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.blanc,
//       appBar: AppBar(
//         backgroundColor: AppColors.bordeaux,
//         elevation: 0,
//         automaticallyImplyLeading:
//             false, // On empêche le retour arrière après finalisation
//         title: const Text(
//           "Demande envoyée",
//           style: TextStyle(color: AppColors.blanc),
//         ),
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 15),
//             child: UserIcons.userAvatar(size: 35),
//           ),
//         ],
//       ),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 30),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // Icône de succès animée (statique ici)
//               Container(
//                 width: 100,
//                 height: 100,
//                 decoration: BoxDecoration(
//                   color: Colors.green.withOpacity(0.1),
//                   shape: BoxShape.circle,
//                 ),
//                 child: const Icon(
//                   Icons.check_circle_rounded,
//                   color: Colors.green,
//                   size: 80,
//                 ),
//               ),
//               const SizedBox(height: 30),

//               const Text(
//                 "Merci Salomon !",
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.noir,
//                 ),
//               ),
//               const SizedBox(height: 15),

//               const Text(
//                 "Votre demande de crédit a bien été réceptionnée.",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 16, color: AppColors.noir),
//               ),
//               const SizedBox(height: 10),

//               const Text(
//                 "Nos conseillers analysent actuellement vos justificatifs. Nous vous reviendrons après étude de votre dossier sous 24h à 48h par appel et/ou message.",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 14, color: Colors.grey, height: 1.5),
//               ),

//               const SizedBox(height: 50),

//               // Bouton pour revenir à l'accueil
//               SizedBox(
//                 width: double.infinity,
//                 height: 55,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     // Retour à l'accueil (Home)
//                     Navigator.of(context).popUntil((route) => route.isFirst);
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.bordeaux,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                   ),
//                   child: const Text(
//                     "Retour à l'accueil",
//                     style: TextStyle(
//                       color: AppColors.blanc,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               TextButton(
//                 onPressed: () {
//                   // Action pour voir le récapitulatif
//                 },
//                 child: const Text(
//                   "Voir le récapitulatif de ma demande",
//                   style: TextStyle(
//                     color: Colors.blue,
//                     decoration: TextDecoration.underline,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//       // bottomNavigationBar: CustomBottomMenu(
//       //   currentIndex: _selectedIndex,
//       //   onTap: _onItemTapped,
//       // ),
//       bottomNavigationBar: CustomBottomMenu(
//         currentIndex: 1, // ✅ Prendre un crédit
//         onTap: (_) {},
//       ),
//     );
//   }
// }

import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:faarf/mon_app/constantes/icones_user.dart';
import 'package:faarf/mon_app/constantes/menu.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:flutter/material.dart';

class FinaliserDemande extends StatefulWidget {
  final int demandeId; // ✅ Reçoit l'id de la demande
  const FinaliserDemande({super.key, required this.demandeId});

  @override
  State<FinaliserDemande> createState() => _FinaliserDemandeState();
}

class _FinaliserDemandeState extends State<FinaliserDemande> {
  // ── Données utilisateur ──
  String _prenom = '';
  String _nom = '';
  String _initiales = '--';
  bool _isLoading = true;

  // ── Données récapitulatif ──
  Map<String, dynamic>? _demande;
  List<dynamic> _documents = [];

  @override
  void initState() {
    super.initState();
    _chargerDonnees();
  }

  Future<void> _chargerDonnees() async {
    try {
      // Charger en parallèle : profil + récapitulatif
      final results = await Future.wait([
        ApiService.getProfil(),
        ApiService.getRecapitulatif(widget.demandeId),
      ]);

      final profilResult = results[0];
      final recapResult = results[1];

      if (mounted) {
        setState(() {
          // ── Profil ──
          if (profilResult['success'] == true) {
            final user = profilResult['user'];
            _prenom = user['prenom'] ?? '';
            _nom = user['nom'] ?? '';
            _initiales =
                user['initiales'] ??
                (_prenom.isNotEmpty && _nom.isNotEmpty
                    ? '${_prenom[0]}${_nom[0]}'.toUpperCase()
                    : '--');
          }

          // ── Récapitulatif ──
          if (recapResult['success'] == true) {
            _demande = recapResult['demande'];
            _documents = recapResult['demande']['documents'] ?? [];
          }

          _isLoading = false;
        });
      }
    } catch (e) {
      // Fallback depuis cache local
      final userCache = await ApiService.getUser();
      if (userCache != null && mounted) {
        setState(() {
          _prenom = userCache['prenom'] ?? '';
          _nom = userCache['nom'] ?? '';
          _initiales =
              userCache['initiales'] ??
              (_prenom.isNotEmpty && _nom.isNotEmpty
                  ? '${_prenom[0]}${_nom[0]}'.toUpperCase()
                  : '--');
          _isLoading = false;
        });
      }
    }
  }

  // ── Détermine la civilité selon le prénom (heuristique simple) ──
  String get _civilite {
    // Prénoms féminins courants au Burkina Faso
    const prenomsFeminins = [
      'marie',
      'fatima',
      'aïcha',
      'aminata',
      'mariam',
      'alice',
      'sarah',
      'sophie',
      'claire',
      'josephine',
      'grace',
      'bintou',
      'kadiatou',
      'fanta',
      'oumou',
      'awa',
      'rokhaya',
      'coumba',
    ];
    final prenomNormalise = _prenom.toLowerCase().trim();
    return prenomsFeminins.any((p) => prenomNormalise.startsWith(p))
        ? 'Mme'
        : 'M.';
  }

  String get _nomComplet => '$_prenom $_nom'.trim();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blanc,
      appBar: AppBar(
        backgroundColor: AppColors.bordeaux,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          "Demande envoyée",
          style: TextStyle(color: AppColors.blanc),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            // ✅ Initiales dynamiques
            child: UserIcons.userAvatar(size: 35, initials: _initiales),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // ── Icône succès ──
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_circle_rounded,
                        color: Colors.green,
                        size: 80,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // ✅ Nom dynamique avec civilité
                    Text(
                      "Merci $_civilite $_nomComplet !",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.noir,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 15),

                    const Text(
                      "Votre demande de crédit a bien été réceptionnée.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: AppColors.noir),
                    ),
                    const SizedBox(height: 10),

                    const Text(
                      "Nos conseillers analysent actuellement vos justificatifs. "
                      "Nous vous reviendrons après étude de votre dossier "
                      "sous 24h à 48h par appel et/ou message.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 50),

                    // ── Bouton accueil ──
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(
                          context,
                        ).popUntil((route) => route.isFirst),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.bordeaux,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text(
                          "Retour à l'accueil",
                          style: TextStyle(
                            color: AppColors.blanc,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // ✅ Lien récapitulatif
                    TextButton(
                      onPressed: _demande == null
                          ? null
                          : () => _ouvrirRecapitulatif(),
                      child: Text(
                        _demande == null
                            ? "Chargement du récapitulatif..."
                            : "Voir le récapitulatif de ma demande",
                        style: const TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      bottomNavigationBar: CustomBottomMenu(currentIndex: 1, onTap: (_) {}),
    );
  }

  // ── Récapitulatif complet ──
  void _ouvrirRecapitulatif() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (_, scrollController) => Column(
          children: [
            // ── Handle ──
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // ── Titre ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Récapitulatif complet",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(),
            // ── Contenu scrollable ──
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
                children: [
                  // ── SECTION 1 : Infos demande ──
                  _buildSectionTitre("📋 Demande de prêt", Colors.blue),
                  _buildRecapRow(
                    "N° Contrat",
                    _demande!['numero_contrat'] ?? 'En cours',
                  ),
                  _buildRecapRow(
                    "Montant",
                    "${_formatMontant(_demande!['montant'])} FCFA",
                  ),
                  _buildRecapRow("Durée", "${_demande!['duree']} mois"),
                  _buildRecapRow(
                    "Mensualité",
                    "${_formatMontant(_demande!['mensualite'])} FCFA/mois",
                  ),
                  _buildRecapRow(
                    "Frais de service",
                    "${_formatMontant(_demande!['frais_service'])} FCFA",
                  ),
                  _buildRecapRow(
                    "Statut",
                    _demande!['statut_label'] ?? _demande!['statut'],
                  ),
                  _buildRecapRow("Date", _formatDate(_demande!['created_at'])),

                  const SizedBox(height: 20),

                  // ── SECTION 2 : Documents ──
                  _buildSectionTitre(
                    "📁 Documents envoyés (${_documents.length})",
                    Colors.green,
                  ),
                  if (_documents.isEmpty)
                    const Text(
                      "Aucun document trouvé.",
                      style: TextStyle(color: Colors.grey),
                    )
                  else
                    ..._documents.map(
                      (doc) => Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.green.shade200),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Colors.green.shade600,
                              size: 18,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    doc['label'] ?? doc['type'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                  Text(
                                    doc['nom_fichier'] ?? '',
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.insert_drive_file_outlined,
                              color: Colors.grey,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 20),

                  // ── SECTION 3 : KYC ──
                  _buildSectionTitre("🪪 Vérification KYC", Colors.orange),
                  _buildRecapRow(
                    "Statut KYC",
                    _demande!['kyc'] != null ? "Validé ✓" : "Non effectué",
                  ),

                  const SizedBox(height: 20),

                  // ── SECTION 4 : Signature ──
                  _buildSectionTitre(
                    "✍️ Signature électronique",
                    AppColors.bordeaux,
                  ),
                  _buildRecapRow(
                    "Contrat signé",
                    _demande!['signature'] != null ? "Oui ✓" : "Non",
                  ),
                  if (_demande!['signature'] != null)
                    _buildRecapRow(
                      "Signé le",
                      _formatDate(_demande!['signature']['signe_le']),
                    ),
                  if (_demande!['numero_contrat'] != null)
                    _buildRecapRow("N° Contrat", _demande!['numero_contrat']),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitre(String titre, Color couleur) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: couleur.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: couleur.withOpacity(0.3)),
      ),
      child: Text(
        titre,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
          color: couleur,
        ),
      ),
    );
  }

  Widget _buildRecapRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  String _formatMontant(dynamic val) {
    if (val == null) return '0';
    final n = double.tryParse(val.toString()) ?? 0;
    return n
        .toStringAsFixed(0)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]} ',
        );
  }

  String _formatDate(dynamic dateStr) {
    if (dateStr == null) return 'N/A';
    final date = DateTime.tryParse(dateStr.toString());
    if (date == null) return 'N/A';
    return "${date.day}/${date.month}/${date.year}";
  }
}
