import 'package:faarf/mon_app/constantes/couleurs.dart';
import 'package:faarf/mon_app/constantes/icones_user.dart';
import 'package:faarf/mon_app/constantes/menu.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Map<String, dynamic>? _creditData;
  bool _loadingCredit = false;
  int _selectedIndex = 0;
  int _selectedTab = 0; // 0 = Gold Card, 1 = Mini Prêt
  String _initiales = '--';
  String _prenom = 'Utilisateur';
  List<Map<String, dynamic>> _mesDemandes = [];
  bool _loadingDemandes = false;

  @override
  void initState() {
    super.initState();
    _chargerCredit();

    _chargerProfil();
    _chargerDemandes();
  }

  Future<void> _chargerProfil() async {
    try {
      final response = await ApiService.getProfil();
      if (mounted && response['success'] == true) {
        final user = response['user'];
        setState(() {
          _prenom = user['prenom'] ?? 'Utilisateur';
          final nom = user['nom'] ?? '';
          final prenom = user['prenom'] ?? '';
          _initiales =
              user['initiales'] ??
              (prenom.isNotEmpty && nom.isNotEmpty
                  ? '${prenom[0]}${nom[0]}'.toUpperCase()
                  : prenom.isNotEmpty
                  ? prenom[0].toUpperCase()
                  : '--');
        });
      }
    } catch (e) {
      // Fallback cache local
      final userCache = await ApiService.getUser();
      if (userCache != null && mounted) {
        final nom = userCache['nom'] ?? '';
        final prenom = userCache['prenom'] ?? '';
        setState(() {
          _prenom = prenom.isNotEmpty ? prenom : 'Utilisateur';
          _initiales =
              userCache['initiales'] ??
              (prenom.isNotEmpty && nom.isNotEmpty
                  ? '${prenom[0]}${nom[0]}'.toUpperCase()
                  : '--');
        });
      }
    }
  }

  Future<void> _chargerDemandes() async {
    setState(() => _loadingDemandes = true);
    try {
      final response = await ApiService.getMesDemandes();
      if (mounted && response['success'] == true) {
        setState(() {
          _mesDemandes = List<Map<String, dynamic>>.from(
            response['prets'] ?? response['demandes'] ?? [],
          );
          _loadingDemandes = false;
        });
      } else {
        setState(() => _loadingDemandes = false);
      }
    } catch (e) {
      setState(() => _loadingDemandes = false);
    }
  }

  Future<void> _chargerCredit() async {
    setState(() => _loadingCredit = true);
    try {
      // ✅ Appel correct via ton ApiService
      final response = await ApiService.getMonCredit();
      if (mounted && response['success'] == true) {
        setState(() {
          _creditData = response['credit'];
          _loadingCredit = false;
        });
      } else {
        setState(() => _loadingCredit = false);
      }
    } catch (e) {
      debugPrint('Erreur crédit: $e');
      setState(() => _loadingCredit = false);
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onTabTapped(int index) {
    setState(() {
      _selectedTab = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER (inchangé)
            // Container(
            //   padding: const EdgeInsets.only(
            //     top: 60,
            //     left: 20,
            //     right: 20,
            //     bottom: 30,
            //   ),
            //   decoration: const BoxDecoration(
            //     color: AppColors.bordeaux,
            //     borderRadius: BorderRadius.only(
            //       bottomLeft: Radius.circular(20),
            //       bottomRight: Radius.circular(20),
            //     ),
            //   ),
            //   child: Row(
            //     children: [
            //       UserIcons.userAvatar(initials: "SB"),
            //       const SizedBox(width: 15),
            //       const Column(
            //         crossAxisAlignment: CrossAxisAlignment.start,
            //         children: [
            //           Text(
            //             "Bonjour,",
            //             style: TextStyle(color: AppColors.blanc, fontSize: 14),
            //           ),
            //           Text(
            //             "Salomon",
            //             style: TextStyle(
            //               color: AppColors.blanc,
            //               fontSize: 18,
            //               fontWeight: FontWeight.bold,
            //             ),
            //           ),
            //         ],
            //       ),
            //     ],
            //   ),
            // ),
            // ── REMPLACE tout le Container du header par ceci ──
            Container(
              padding: const EdgeInsets.only(
                top: 60,
                left: 20,
                right: 20,
                bottom: 30,
              ),
              decoration: const BoxDecoration(
                color: AppColors.bordeaux,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  // ✅ Initiales dynamiques
                  UserIcons.userAvatar(initials: _initiales),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Bonjour,",
                        style: TextStyle(color: AppColors.blanc, fontSize: 14),
                      ),
                      // ✅ Prénom dynamique
                      Text(
                        _prenom,
                        style: const TextStyle(
                          color: AppColors.blanc,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --- ONGLETS MODIFIÉS ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _buildTab(
                    "Mon credit",
                    isActive: _selectedTab == 0,
                    onTap: () => _onTabTapped(0),
                  ),
                  const SizedBox(width: 20),
                  _buildTab(
                    "Acquittements",
                    isActive: _selectedTab == 1,
                    onTap: () => _onTabTapped(1),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --- CARTE PRINCIPALE DYNAMIQUE ---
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
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: _selectedTab == 0
                    ? _buildGoldCard()
                    : _buildMiniPretCard(),
              ),
            ),

            const SizedBox(height: 30),

            // SECTION OPÉRATIONS
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Opérations récentes",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: AppColors.noir,
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Opérations factices réalistes
            ..._buildCreditOperations(),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomMenu(
        currentIndex: 0, // ✅ Mettre 0 en dur (pas _selectedIndex)
        onTap: _onItemTapped,
      ),
      // bottomNavigationBar: CustomBottomMenu(
      //   currentIndex: _selectedIndex,
      //   onTap: _onItemTapped,
      // ),
    );
  }

  // 🆕 ONGLETS avec BORDEAUX et LOGIQUE CONDITIONNELLE
  Widget _buildTab(
    String label, {
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? AppColors.bordeaux : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: isActive ? null : Border.all(color: Colors.grey.shade300),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? AppColors.blanc : Colors.grey[600],
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildGoldCard() {
    if (_loadingCredit) {
      return const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_creditData == null) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Text(
            'Aucun crédit actif',
            style: TextStyle(color: Colors.grey),
          ),
        ),
      );
    }

    final montantAccorde =
        double.tryParse('${_creditData!['montant_accorde']}') ?? 0;
    final soldeRestant =
        double.tryParse('${_creditData!['solde_restant']}') ?? 0;
    final pct = montantAccorde > 0
        ? ((_creditData!['pourcentage_paye'] ?? 0) / 100).toDouble()
        : 0.0;

    return Column(
      children: [
        Row(
          children: [
            UserIcons.sectionIcon(
              Icons.track_changes,
              color: AppColors.bordeaux,
            ),
            const SizedBox(width: 10),
            const Text(
              'Solde',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Spacer(),
            GestureDetector(
              onTap: _chargerCredit,
              child: const Icon(Icons.refresh, size: 18, color: Colors.grey),
            ),
          ],
        ),
        const SizedBox(height: 30),
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 180,
              height: 180,
              child: CircularProgressIndicator(
                value: pct.clamp(0.0, 1.0),
                strokeWidth: 12,
                backgroundColor: AppColors.bordeaux.withOpacity(0.1),
                valueColor: const AlwaysStoppedAnimation(Colors.yellowAccent),
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Solde disponible',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                Text(
                  _formatCFA(soldeRestant),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: AppColors.noir,
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bordeaux,
                    foregroundColor: AppColors.blanc,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text('Crédit reçu'),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('0 fcfa', style: TextStyle(color: Colors.grey)),
            Text(
              _formatCFA(montantAccorde),
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMiniPretCard() {
    if (_loadingCredit) {
      return const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_creditData == null) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Text(
            'Aucun crédit actif',
            style: TextStyle(color: Colors.grey),
          ),
        ),
      );
    }

    final dettePay = double.tryParse('${_creditData!['dette_payee']}') ?? 0;
    final totalDu = double.tryParse('${_creditData!['montant_total_du']}') ?? 0;
    final mensualite = double.tryParse('${_creditData!['mensualite']}') ?? 0;
    final nbPay = _creditData!['nb_mensualites_payees'] ?? 0;
    final duree = _creditData!['duree_mois'] ?? 0;
    final pct = totalDu > 0 ? dettePay / totalDu : 0.0;
    final paiements = List<Map<String, dynamic>>.from(
      _creditData!['paiements'] ?? [],
    );

    return Column(
      children: [
        Row(
          children: [
            UserIcons.sectionIcon(
              Icons.account_balance_wallet,
              color: AppColors.bordeaux,
            ),
            const SizedBox(width: 10),
            const Text(
              'Acquittements de ma dette',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 180,
              height: 180,
              child: CircularProgressIndicator(
                value: pct.clamp(0.0, 1.0),
                strokeWidth: 12,
                backgroundColor: AppColors.bordeaux.withOpacity(0.1),
                valueColor: const AlwaysStoppedAnimation(Colors.greenAccent),
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Déjà remboursé',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                Text(
                  _formatCFA(dettePay),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: AppColors.noir,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${(pct * 100).toStringAsFixed(0)}%',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Infos mensualité
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.06),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.green.withOpacity(0.2)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _miniInfo('Mensualité', _formatCFA(mensualite), Colors.green),
              _dividerV(),
              _miniInfo('Payées', '$nbPay / $duree', Colors.teal),
              _dividerV(),
              _miniInfo('Total dû', _formatCFA(totalDu), Colors.orange),
            ],
          ),
        ),
        // Derniers paiements
        if (paiements.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Derniers paiements',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: AppColors.noir,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ...paiements.take(3).map((p) {
            final mont = double.tryParse('${p['montant_paye']}') ?? 0;
            final date = p['date_paiement'] ?? '';
            final solde = double.tryParse('${p['solde_apres']}') ?? 0;
            return Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green.withOpacity(0.15)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        date,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        'Reste: ${_formatCFA(solde)}',
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '+${_formatCFA(mont)}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ],
    );
  }

  Widget _miniInfo(String label, String val, Color c) {
    return Column(
      children: [
        Text(
          val,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: c),
        ),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }

  Widget _dividerV() =>
      Container(width: 1, height: 36, color: Colors.grey.withOpacity(0.2));

  String _formatCFA(double v) =>
      '${v.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]} ')} fcfa';

  // 🆕 OPÉRATIONS FACTICES RÉALISTES
  // List<Widget> _buildCreditOperations() {
  //   final List<Map<String, String>> operations = [
  //     // ← Typé explicitement
  //     {
  //       "icon": "Icons.add",
  //       "title": "Prise de crédit ",
  //       "date": "Aujourd'hui 14:30",
  //       "montant": "+100 000,00 fcfa",
  //       "gestionnaire": "Mme Fatimata",
  //     },
  //     {
  //       "icon": "Icons.payment",
  //       "title": "Remboursement partiel",
  //       "date": "20/12/2025 09:15",
  //       "montant": "-59 450,00 fcfa",
  //       "gestionnaire": "Mme. Kaboré",
  //     },
  //     {
  //       "icon": "Icons.trending_up",
  //       "title": "Remboursement partiel",
  //       "date": "31/01/2026 11:20",
  //       "montant": "-25 000,00 fcfa",
  //       "gestionnaire": "Mlle Aïcha",
  //     },
  //     {
  //       "icon": "Icons.account_balance",
  //       "title": "Remboursement partiel",
  //       "date": "15/02 16:45",
  //       "montant": "-10 000,00 fcfa",
  //       "gestionnaire": "M. Traoré",
  //     },
  //   ];

  //   return operations
  //       .map(
  //         (op) => Padding(
  //           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
  //           child: Container(
  //             padding: const EdgeInsets.all(15),
  //             decoration: BoxDecoration(
  //               color: AppColors.blanc,
  //               borderRadius: BorderRadius.circular(15),
  //               boxShadow: [
  //                 BoxShadow(
  //                   color: Colors.black.withOpacity(0.05),
  //                   blurRadius: 5,
  //                 ),
  //               ],
  //             ),
  //             child: Row(
  //               children: [
  //                 Container(
  //                   padding: const EdgeInsets.all(10),
  //                   decoration: BoxDecoration(
  //                     color: AppColors.bordeaux.withOpacity(0.1),
  //                     borderRadius: BorderRadius.circular(10),
  //                   ),
  //                   child: Icon(
  //                     _getIconFromString(op["icon"]!), // ← Conversion icon
  //                     color: AppColors.bordeaux,
  //                     size: 24,
  //                   ),
  //                 ),
  //                 const SizedBox(width: 15),
  //                 Expanded(
  //                   child: Column(
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       Text(
  //                         op["title"]!, // ← Maintenant typé String
  //                         style: const TextStyle(
  //                           fontWeight: FontWeight.w600,
  //                           fontSize: 15,
  //                         ),
  //                       ),
  //                       Text(
  //                         op["date"]!, // ← Maintenant typé String
  //                         style: TextStyle(
  //                           color: Colors.grey[600],
  //                           fontSize: 13,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //                 Column(
  //                   crossAxisAlignment: CrossAxisAlignment.end,
  //                   children: [
  //                     Text(
  //                       op["montant"]!, // ← Maintenant typé String
  //                       style: TextStyle(
  //                         fontSize: 16,
  //                         fontWeight: FontWeight.bold,
  //                         color: op["montant"]!.startsWith("+")
  //                             ? Colors.green[700]
  //                             : Colors.red[700],
  //                       ),
  //                     ),
  //                     Text(
  //                       op["gestionnaire"]!, // ← Maintenant typé String
  //                       style: TextStyle(color: Colors.grey[600], fontSize: 12),
  //                     ),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       )
  //       .toList();
  // }
  // /
  List<Widget> _buildCreditOperations() {
    // ── Loading ──
    if (_loadingDemandes) {
      return [
        const Padding(
          padding: EdgeInsets.all(20),
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }

    // ── Vide ──
    if (_mesDemandes.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Center(
            child: Column(
              children: [
                Icon(
                  Icons.inbox_rounded,
                  size: 48,
                  color: Colors.grey.withOpacity(0.4),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Aucune opération trouvée',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ];
    }

    // ── Liste depuis API ──
    return _mesDemandes.map((demande) {
      final montant = double.tryParse('${demande['montant']}') ?? 0;
      final statut = demande['statut'] ?? 'en_attente';
      final date = _formatDate(demande['created_at'] ?? '');
      final contrat = demande['numero_contrat'];
      final duree = demande['duree'] ?? 0;

      // Couleur selon statut
      Color couleurStatut;
      IconData iconeStatut;
      String labelStatut;
      switch (statut) {
        case 'approuve':
          couleurStatut = Colors.green;
          iconeStatut = Icons.check_circle_rounded;
          labelStatut = 'Approuvé ✓';
          break;
        case 'rejete':
          couleurStatut = Colors.red;
          iconeStatut = Icons.cancel_rounded;
          labelStatut = 'Rejeté ✗';
          break;
        case 'en_attente':
          couleurStatut = Colors.orange;
          iconeStatut = Icons.hourglass_empty_rounded;
          labelStatut = 'En attente';
          break;
        case 'documents_soumis':
          couleurStatut = Colors.blue;
          iconeStatut = Icons.folder_rounded;
          labelStatut = 'Docs soumis';
          break;
        case 'signe':
          couleurStatut = Colors.teal;
          iconeStatut = Icons.draw_rounded;
          labelStatut = 'Signé';
          break;
        default:
          couleurStatut = Colors.grey;
          iconeStatut = Icons.credit_card_rounded;
          labelStatut = statut;
      }

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: AppColors.blanc,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
            ],
          ),
          child: Row(
            children: [
              // Icône statut
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: couleurStatut.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(iconeStatut, color: couleurStatut, size: 22),
              ),
              const SizedBox(width: 14),

              // Infos
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Demande de prêt',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      date,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                    if (contrat != null)
                      Text(
                        'N° $contrat',
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                  ],
                ),
              ),

              // Montant + statut
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _formatCFA(montant),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.bordeaux,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: couleurStatut.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      labelStatut,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: couleurStatut,
                      ),
                    ),
                  ),
                  Text(
                    '$duree mois',
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }).toList();
  }

  // 🆕 Méthode helper pour les icônes
  IconData _getIconFromString(String iconName) {
    switch (iconName) {
      case 'Icons.add':
        return Icons.add;
      case 'Icons.payment':
        return Icons.payment;
      case 'Icons.trending_up':
        return Icons.trending_up;
      case 'Icons.account_balance':
        return Icons.account_balance;
      default:
        return Icons.credit_card;
    }
  }

  String _formatDate(String dateStr) {
    if (dateStr.isEmpty) return '';
    try {
      final date = DateTime.parse(dateStr);
      return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    } catch (_) {
      return dateStr;
    }
  }
}
