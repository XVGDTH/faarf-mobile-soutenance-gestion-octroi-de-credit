// import 'package:faarf/mon_app/constantes/couleurs.dart';
// import 'package:faarf/mon_app/constantes/icones_user.dart';
// import 'package:faarf/mon_app/constantes/menu.dart';
// import 'package:faarf/mon_app/parainage/views/parainage.dart';
// import 'package:flutter/material.dart';

// class MonProfil extends StatefulWidget {
//   const MonProfil({super.key});

//   @override
//   State<MonProfil> createState() => _MonProfilState();
// }

// class _MonProfilState extends State<MonProfil> {
//   int _selectedIndex = 4; // Index pour "Profil" ou "Offres" selon votre menu
//   bool _isFaceIdEnabled = true;
//   bool _isNotificationEnabled = true;

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F7FA),
//       appBar: AppBar(
//         backgroundColor: Colors.blue,
//         elevation: 0,
//         title: const Text(
//           "Mon Profil",
//           style: TextStyle(color: AppColors.blanc),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // --- HEADER PROFIL ---
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(vertical: 30),
//               decoration: const BoxDecoration(
//                 color: AppColors.bordeaux,
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(30),
//                   bottomRight: Radius.circular(30),
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   UserIcons.userAvatar(size: 80, initials: "SB"),
//                   const SizedBox(height: 15),
//                   const Text(
//                     "Salomon B.",
//                     style: TextStyle(
//                       color: AppColors.blanc,
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(
//                     "Client depuis Février 2024",
//                     style: TextStyle(
//                       color: AppColors.blanc.withOpacity(0.8),
//                       fontSize: 14,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 20),

//             // --- SECTION SÉCURITÉ (Style Boursorama) ---
//             _buildSectionTitle("SÉCURITÉ & CONNEXION"),
//             _buildSettingsCard([
//               _buildSwitchTile(
//                 Icons.fingerprint,
//                 "Connexion Biométrique",
//                 "Utiliser FaceID ou Empreinte",
//                 _isFaceIdEnabled,
//                 (val) => setState(() => _isFaceIdEnabled = val),
//               ),
//               const Divider(height: 1),
//               _buildActionTile(
//                 Icons.lock_outline,
//                 "Changer mon code secret",
//                 null,
//               ),
//               const Divider(height: 1),
//               _buildActionTile(
//                 Icons.phonelink_lock,
//                 "Appareils de confiance",
//                 "2 appareils liés",
//               ),
//             ]),

//             // --- SECTION INFOS PERSONNELLES ---
//             _buildSectionTitle("MES INFORMATIONS"),
//             _buildSettingsCard([
//               _buildActionTile(
//                 Icons.email_outlined,
//                 "Email",
//                 "salomonbationo45@gmail.com",
//               ),
//               const Divider(height: 1),
//               _buildActionTile(
//                 Icons.phone_android,
//                 "Téléphone",
//                 "+226 64 47 99 72",
//               ),
//               const Divider(height: 1),
//               _buildActionTile(
//                 Icons.home_outlined,
//                 "Adresse ",
//                 "Bassinko/ Ouagadougou",
//               ),
//             ]),

//             // --- SECTION PRÉFÉRENCES ---
//             _buildSectionTitle("PRÉFÉRENCES"),
//             _buildSettingsCard([
//               _buildSwitchTile(
//                 Icons.notifications_none,
//                 "Notifications Push",
//                 "Alertes solde et sécurité",
//                 _isNotificationEnabled,
//                 (val) => setState(() => _isNotificationEnabled = val),
//               ),
//               const Divider(height: 1),
//               _buildActionTile(
//                 Icons.language,
//                 "Langue de l'application",
//                 "Français",
//               ),
//             ]),

//             //section de parainage
//             // _buildSectionTitle("PARRAINAGE"),
//             _buildActionTile(
//               Icons.people_alt_outlined,
//               "Parrainer un proche",
//               "Gagnez des avantages pour chaque filleul",
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => const ParrainagePage(),
//                   ),
//                 );
//               },
//             ),

//             const SizedBox(height: 30),

//             // --- BOUTON DÉCONNEXION ---
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 55,
//                 child: OutlinedButton(
//                   onPressed: () {},
//                   style: OutlinedButton.styleFrom(
//                     side: const BorderSide(color: AppColors.bordeaux),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                   ),
//                   child: const Text(
//                     "Déconnexion",
//                     style: TextStyle(
//                       color: AppColors.bordeaux,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 40),
//           ],
//         ),
//       ),
//       // bottomNavigationBar: CustomBottomMenu(
//       //   currentIndex: _selectedIndex,
//       //   onTap: _onItemTapped,
//       // ),
//       bottomNavigationBar: CustomBottomMenu(
//         currentIndex: 3, // ✅ index fixe
//         onTap: (_) {},
//       ),
//     );
//   }

//   Widget _buildSectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 25, top: 20, bottom: 10),
//       child: Align(
//         alignment: Alignment.centerLeft,
//         child: Text(
//           title,
//           style: TextStyle(
//             color: Colors.grey.shade600,
//             fontSize: 12,
//             fontWeight: FontWeight.bold,
//             letterSpacing: 1.1,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSettingsCard(List<Widget> children) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 20),
//       decoration: BoxDecoration(
//         color: AppColors.blanc,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(children: children),
//     );
//   }

//   // Widget _buildActionTile(IconData icon, String title, String? subtitle) {
//   Widget _buildActionTile(
//     IconData icon,
//     String title,
//     String? subtitle, {
//     VoidCallback? onTap,
//   }) {
//     return ListTile(
//       leading: Icon(icon, color: AppColors.noirChaud, size: 22),
//       title: Text(
//         title,
//         style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
//       ),
//       subtitle: subtitle != null
//           ? Text(
//               subtitle,
//               style: const TextStyle(fontSize: 12, color: Colors.grey),
//             )
//           : null,
//       trailing: const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
//       // onTap: () {},
//       onTap: onTap ?? () {},
//     );
//   }

//   Widget _buildSwitchTile(
//     IconData icon,
//     String title,
//     String subtitle,
//     bool value,
//     Function(bool) onChanged,
//   ) {
//     return ListTile(
//       leading: Icon(icon, color: AppColors.noirChaud, size: 22),
//       title: Text(
//         title,
//         style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
//       ),
//       subtitle: Text(
//         subtitle,
//         style: const TextStyle(fontSize: 12, color: Colors.grey),
//       ),
//       trailing: Switch(
//         value: value,
//         onChanged: onChanged,
//         activeThumbColor: Colors.green,
//       ),
//     );
//   }
// }

import 'package:faarf/mon_app/constantes/couleurs.dart';
import 'package:faarf/mon_app/constantes/icones_user.dart';
import 'package:faarf/mon_app/constantes/menu.dart';
import 'package:faarf/mon_app/login/views/login.dart' hide AppColors;
import 'package:faarf/mon_app/parainage/views/parainage.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:flutter/material.dart';

class MonProfil extends StatefulWidget {
  const MonProfil({super.key});

  @override
  State<MonProfil> createState() => _MonProfilState();
}

class _MonProfilState extends State<MonProfil> {
  bool _isFaceIdEnabled = true;
  bool _isNotificationEnabled = true;
  bool _isLoading = true;

  // Données utilisateur
  String _initiales = '--';
  String _nomComplet = '';
  String _telephone = '';
  String _dateInscription = '';

  @override
  void initState() {
    super.initState();
    _chargerProfil();
  }

  Future<void> _chargerProfil() async {
    try {
      // D'abord essayer depuis le cache local
      final userCache = await ApiService.getUser();
      if (userCache != null) {
        _mettreAJourUI(userCache);
      }

      // Puis rafraîchir depuis l'API
      final result = await ApiService.getProfil();
      if (result['success'] == true && mounted) {
        final user = result['user'];
        await ApiService.saveUser(user);
        _mettreAJourUI(user);
      }
    } catch (e) {
      // Utilise le cache si pas de réseau
      final userCache = await ApiService.getUser();
      if (userCache != null && mounted) _mettreAJourUI(userCache);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _mettreAJourUI(Map<String, dynamic> user) {
    final prenom = user['prenom'] ?? '';
    final nom = user['nom'] ?? '';
    final initiales =
        user['initiales'] ??
        (prenom.isNotEmpty && nom.isNotEmpty
            ? '${prenom[0]}${nom[0]}'.toUpperCase()
            : '--');

    // Formater la date de première connexion
    String dateStr = 'Client FAARF';
    final connexionRaw = user['premiere_connexion'];
    if (connexionRaw != null) {
      final date = DateTime.tryParse(connexionRaw.toString());
      if (date != null) {
        const mois = [
          '',
          'Janvier',
          'Février',
          'Mars',
          'Avril',
          'Mai',
          'Juin',
          'Juillet',
          'Août',
          'Septembre',
          'Octobre',
          'Novembre',
          'Décembre',
        ];
        dateStr = 'Client depuis ${mois[date.month]} ${date.year}';
      }
    }

    if (mounted) {
      setState(() {
        _initiales = initiales;
        _nomComplet = '$prenom $nom'.trim();
        _telephone = user['telephone'] ?? '';
        _dateInscription = dateStr;
      });
    }
  }

  // ── Dialog changement de mot de passe ──
  void _ouvrirDialogMotDePasse() {
    final ancienCtrl = TextEditingController();
    final nouveauCtrl = TextEditingController();
    final confirmCtrl = TextEditingController();
    bool obscureAncien = true;
    bool obscureNouveau = true;
    bool obscureConfirm = true;
    bool isLoading = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDlg) => AlertDialog(
          backgroundColor: const Color(0xFF1E1E1E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Changer le mot de passe',
            style: TextStyle(
              color: AppColors.jaune,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Ancien mot de passe
              TextField(
                controller: ancienCtrl,
                obscureText: obscureAncien,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Ancien mot de passe',
                  labelStyle: TextStyle(color: Colors.grey.shade400),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade700),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.jaune),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscureAncien ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey,
                    ),
                    onPressed: () =>
                        setStateDlg(() => obscureAncien = !obscureAncien),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // Nouveau mot de passe
              TextField(
                controller: nouveauCtrl,
                obscureText: obscureNouveau,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Nouveau mot de passe',
                  labelStyle: TextStyle(color: Colors.grey.shade400),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade700),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.jaune),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscureNouveau ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey,
                    ),
                    onPressed: () =>
                        setStateDlg(() => obscureNouveau = !obscureNouveau),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // Confirmation
              TextField(
                controller: confirmCtrl,
                obscureText: obscureConfirm,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Confirmer le nouveau mot de passe',
                  labelStyle: TextStyle(color: Colors.grey.shade400),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade700),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.jaune),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscureConfirm ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey,
                    ),
                    onPressed: () =>
                        setStateDlg(() => obscureConfirm = !obscureConfirm),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                'Annuler',
                style: TextStyle(color: Colors.grey.shade400),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.bordeaux,
              ),
              onPressed: isLoading
                  ? null
                  : () async {
                      if (ancienCtrl.text.isEmpty || nouveauCtrl.text.isEmpty) {
                        return;
                      }
                      if (nouveauCtrl.text != confirmCtrl.text) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Les mots de passe ne correspondent pas.',
                            ),
                          ),
                        );
                        return;
                      }

                      setStateDlg(() => isLoading = true);
                      final result = await ApiService.changerMotDePasse(
                        ancienPassword: ancienCtrl.text,
                        nouveauPassword: nouveauCtrl.text,
                        nouveauPasswordConfirmation: confirmCtrl.text,
                      );
                      setStateDlg(() => isLoading = false);

                      if (!mounted) return;
                      Navigator.pop(ctx);

                      if (result['success'] == true) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.green.shade700,
                            content: Text(result['message']),
                          ),
                        );
                        // Déconnexion forcée → retour au login
                        await ApiService.removeToken();
                        if (!mounted) return;
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (_) => const Login()),
                          (route) => false,
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.red.shade700,
                            content: Text(result['message'] ?? 'Erreur.'),
                          ),
                        );
                      }
                    },
              child: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text(
                      'Confirmer',
                      style: TextStyle(color: Colors.white),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Déconnexion ──
  Future<void> _deconnecter() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
    await ApiService.logout();
    if (!mounted) return;
    Navigator.of(context).pop();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const Login()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        title: const Text(
          'Mon Profil',
          style: TextStyle(color: AppColors.blanc),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  // ── HEADER PROFIL ──
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 30),
                    decoration: const BoxDecoration(
                      color: AppColors.bordeaux,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Avatar avec initiales dynamiques
                        UserIcons.userAvatar(size: 80, initials: _initiales),
                        const SizedBox(height: 15),
                        Text(
                          _nomComplet.isNotEmpty ? _nomComplet : 'Utilisateur',
                          style: const TextStyle(
                            color: AppColors.blanc,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          _dateInscription,
                          style: TextStyle(
                            color: AppColors.blanc.withOpacity(0.8),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── SÉCURITÉ ──
                  _buildSectionTitle("SÉCURITÉ & CONNEXION"),
                  _buildSettingsCard([
                    _buildSwitchTile(
                      Icons.fingerprint,
                      "Connexion Biométrique",
                      "Utiliser FaceID ou Empreinte",
                      _isFaceIdEnabled,
                      (val) => setState(() => _isFaceIdEnabled = val),
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      Icons.lock_outline,
                      "Changer mon code secret",
                      null,
                      onTap: _ouvrirDialogMotDePasse, // ← connecté
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      Icons.phonelink_lock,
                      "Appareils de confiance",
                      "2 appareils liés",
                    ),
                  ]),

                  // ── INFOS PERSONNELLES ──
                  _buildSectionTitle("MES INFORMATIONS"),
                  _buildSettingsCard([
                    _buildActionTile(
                      Icons.person_outline,
                      "Nom complet",
                      _nomComplet.isNotEmpty ? _nomComplet : '...',
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      Icons.phone_android,
                      "Téléphone",
                      _telephone.isNotEmpty ? _telephone : '...',
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      Icons.home_outlined,
                      "Adresse",
                      "Ouagadougou, Burkina Faso",
                    ),
                  ]),

                  // ── PRÉFÉRENCES ──
                  _buildSectionTitle("PRÉFÉRENCES"),
                  _buildSettingsCard([
                    _buildSwitchTile(
                      Icons.notifications_none,
                      "Notifications Push",
                      "Alertes solde et sécurité",
                      _isNotificationEnabled,
                      (val) => setState(() => _isNotificationEnabled = val),
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      Icons.language,
                      "Langue de l'application",
                      "Français",
                    ),
                  ]),

                  // ── PARRAINAGE ──
                  _buildActionTile(
                    Icons.people_alt_outlined,
                    "Parrainer un proche",
                    "Gagnez des avantages pour chaque filleul",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ParrainagePage()),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ── DÉCONNEXION ──
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: OutlinedButton(
                        onPressed: _deconnecter,
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.bordeaux),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text(
                          "Déconnexion",
                          style: TextStyle(
                            color: AppColors.bordeaux,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
      bottomNavigationBar: CustomBottomMenu(currentIndex: 3, onTap: (_) {}),
    );
  }

  // ── Widgets helpers (inchangés) ──
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 25, top: 20, bottom: 10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.blanc,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildActionTile(
    IconData icon,
    String title,
    String? subtitle, {
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.noirChaud, size: 22),
      title: Text(
        title,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            )
          : null,
      trailing: const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
      onTap: onTap ?? () {},
    );
  }

  Widget _buildSwitchTile(
    IconData icon,
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return ListTile(
      leading: Icon(icon, color: AppColors.noirChaud, size: 22),
      title: Text(
        title,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: Colors.green,
      ),
    );
  }
}
