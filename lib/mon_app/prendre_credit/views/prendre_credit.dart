import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:faarf/mon_app/constantes/icones_user.dart';
import 'package:faarf/mon_app/constantes/menu.dart';
import 'package:faarf/mon_app/constantes/types.dart';
import 'package:faarf/mon_app/continuer_demande/views/continuer_demande.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:flutter/material.dart';

// --- ÉNUMÉRATION DES TYPES D'ACTEURS ---
// enum TypeActeur { individuel, groupement, association }

class PrendreCredit extends StatefulWidget {
  const PrendreCredit({super.key});

  @override
  State<PrendreCredit> createState() => _PrendreCreditState();
}

class _PrendreCreditState extends State<PrendreCredit> {
  // --- SÉLECTION DU TYPE D'ACTEUR ---
  TypeActeur _typeActeur = TypeActeur.individuel;

  // --- MONTANTS ET DURÉE ---
  double _montant = 50000.0;
  int _duree = 6; // en mois (6, 8, 10, 12)
  int _selectedIndex = 1;
  int? _demandeId;
  bool _isLoading = false;
  String _initiales = '--';

  // --- GETTERS POUR LES LIMITES DE MONTANT ---
  double get _montantMin {
    switch (_typeActeur) {
      case TypeActeur.individuel:
        return 50000.0;
      case TypeActeur.groupement:
      case TypeActeur.association:
        return 2000000.0;
    }
  }

  double get _montantMax {
    switch (_typeActeur) {
      case TypeActeur.individuel:
        return 3000000.0;
      case TypeActeur.groupement:
      case TypeActeur.association:
        return 10000000.0;
    }
  }

  // --- CALCULS DES FRAIS ---
  double get _fraisDossier => _montant * 0.01; // 1% du montant
  double get _assurance => _montant * 0.0055; // 0.55% du montant
  double get _interet => _montant * 0.10; // 10% du montant

  // --- CALCUL DE LA MENSUALITÉ ---
  double get _mensualite {
    // Montant total = Montant + Frais de dossier + Assurance + Intérêt
    double montantTotal = _montant + _fraisDossier + _assurance + _interet;
    // Mensualité = Montant total / Durée en mois
    return montantTotal / _duree;
  }

  // --- MONTANT TOTAL À REMBOURSER ---
  double get _montantTotalARembourser {
    return _montant + _fraisDossier + _assurance + _interet;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      _chargerInitiales();
    });
  }

  Future<void> _chargerInitiales() async {
    try {
      // ✅ D'abord essayer le cache local (rapide)
      final userCache = await ApiService.getUser();
      if (userCache != null && mounted) {
        final nom = userCache['nom'] ?? '';
        final prenom = userCache['prenom'] ?? '';
        setState(() {
          _initiales = (prenom.isNotEmpty && nom.isNotEmpty)
              ? '${prenom[0]}${nom[0]}'.toUpperCase()
              : prenom.isNotEmpty
              ? prenom[0].toUpperCase()
              : '--';
        });
      }

      // ✅ Ensuite appel API pour données fraîches
      final response = await ApiService.getProfil();
      if (mounted && response['success'] == true) {
        final user = response['user'];
        final nom = user['nom'] ?? '';
        final prenom = user['prenom'] ?? '';
        setState(() {
          _initiales =
              user['initiales'] ??
              ((prenom.isNotEmpty && nom.isNotEmpty)
                  ? '${prenom[0]}${nom[0]}'.toUpperCase()
                  : '--');
        });
      }
    } catch (e) {
      debugPrint('Erreur initiales: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blanc,
      appBar: AppBar(
        backgroundColor: AppColors.bordeaux,
        elevation: 0,
        title: const Text(
          "Demander un rende-vous",
          style: TextStyle(color: AppColors.blanc),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: UserIcons.userAvatarAuto(size: 35),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- SECTION SÉLECTION DU TYPE D'ACTEUR ---
            _buildActeurSelectionSection(),

            const SizedBox(height: 30),

            // --- SECTION MONTANT ---
            _buildMontantSection(),

            const SizedBox(height: 30),

            // --- SECTION DURÉE ---
            _buildDureeSection(),

            const SizedBox(height: 40),

            // --- RÉCAPITULATIF DÉTAILLÉ ---
            _buildRecapitulatifSection(),

            const SizedBox(height: 40),

            // --- BOUTON VALIDER ---
            _buildBoutonValider(),

            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomMenu(currentIndex: 1, onTap: (_) {}),
    );
  }

  // --- SECTION SÉLECTION DU TYPE D'ACTEUR ---
  Widget _buildActeurSelectionSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: const BoxDecoration(
        color: AppColors.bordeaux,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Quel type de demandeur êtes-vous ?",
            style: TextStyle(
              color: AppColors.blanc,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildActeurOption(
                TypeActeur.individuel,
                "Individuel",
                Icons.person_rounded,
              ),
              _buildActeurOption(
                TypeActeur.groupement,
                "Groupement",
                Icons.people_rounded,
              ),
              _buildActeurOption(
                TypeActeur.association,
                "Association",
                Icons.groups_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActeurOption(TypeActeur type, String label, IconData icon) {
    bool isSelected = _typeActeur == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          _typeActeur = type;
          // Réinitialiser le montant aux limites du nouveau type
          _montant = _montantMin;
          _duree = 6; // Réinitialiser la durée à 6 mois
        });
      },
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.jaune
              : AppColors.blanc.withOpacity(0.2),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected
                ? AppColors.jaune
                : AppColors.blanc.withOpacity(0.5),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? AppColors.bordeaux : AppColors.blanc,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppColors.bordeaux : AppColors.blanc,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // --- SECTION MONTANT ---
  Widget _buildMontantSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: const BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          const Text(
            "Combien souhaitez-vous emprunter ?",
            style: TextStyle(color: AppColors.blanc, fontSize: 16),
          ),
          const SizedBox(height: 10),
          Text(
            "${_montant.toInt()} FCFA",
            style: const TextStyle(
              color: AppColors.blanc,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          Slider(
            value: _montant,
            min: _montantMin,
            max: _montantMax,
            activeColor: AppColors.jaune,
            inactiveColor: AppColors.blanc.withOpacity(0.3),
            onChanged: (value) {
              setState(() {
                _montant = value;
              });
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${_montantMin.toInt()} FCFA",
                style: const TextStyle(color: AppColors.blanc),
              ),
              Text(
                "${_montantMax.toInt()} FCFA",
                style: const TextStyle(color: AppColors.blanc),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.blanc.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              _getActeurLabel(),
              style: const TextStyle(
                color: AppColors.blanc,
                fontSize: 12,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getActeurLabel() {
    switch (_typeActeur) {
      case TypeActeur.individuel:
        return "Individuel : 50 000 - 3 000 000 FCFA";
      case TypeActeur.groupement:
        return "Groupement : 2 000 000 - 10 000 000 FCFA";
      case TypeActeur.association:
        return "Association : 2 000 000 - 10 000 000 FCFA";
    }
  }

  // --- SECTION DURÉE ---
  Widget _buildDureeSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Durée du remboursement",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildDurationOption(6),
              _buildDurationOption(8),
              _buildDurationOption(10),
              _buildDurationOption(12),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDurationOption(int months) {
    bool isSelected = _duree == months;
    return GestureDetector(
      onTap: () {
        setState(() {
          _duree = months;
        });
      },
      child: Container(
        width: 70,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.bordeaux : AppColors.blanc,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.bordeaux : Colors.grey.shade300,
          ),
        ),
        child: Column(
          children: [
            Text(
              "$months",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppColors.blanc : AppColors.noir,
              ),
            ),
            Text(
              "mois",
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? AppColors.blanc : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- SECTION RÉCAPITULATIF DÉTAILLÉ ---
  Widget _buildRecapitulatifSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- TITRE ---
            const Text(
              "Détail de votre demande",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.noir,
              ),
            ),
            const SizedBox(height: 20),

            // --- MONTANT DEMANDÉ ---
            _buildSummaryRow(
              "Montant demandé",
              "${_montant.toStringAsFixed(0)} FCFA",
            ),
            const SizedBox(height: 12),

            // --- FRAIS DE DOSSIER (1%) ---
            _buildSummaryRow(
              "Frais de dossier (1%)",
              "${_fraisDossier.toStringAsFixed(0)} FCFA",
              isSubtitle: true,
            ),
            const SizedBox(height: 12),

            // --- ASSURANCE (0.55%) ---
            _buildSummaryRow(
              "Assurance (0.55%)",
              "${_assurance.toStringAsFixed(0)} FCFA",
              isSubtitle: true,
            ),
            const SizedBox(height: 12),

            // --- INTÉRÊT (10%) ---
            _buildSummaryRow(
              "Intérêt (10%)",
              "${_interet.toStringAsFixed(0)} FCFA",
              isSubtitle: true,
            ),

            const Divider(height: 30),

            // --- MONTANT TOTAL À REMBOURSER ---
            _buildSummaryRow(
              "Montant total à rembourser",
              "${_montantTotalARembourser.toStringAsFixed(0)} FCFA",
              isBold: true,
              isHighlight: true,
            ),
            const SizedBox(height: 20),

            // --- DURÉE ---
            _buildSummaryRow("Durée", "$_duree mois", isSubtitle: true),
            const SizedBox(height: 12),

            // --- MENSUALITÉ ESTIMÉE ---
            _buildSummaryRow(
              "Mensualité estimée",
              "${_mensualite.toStringAsFixed(0)} FCFA / mois",
              isBold: true,
            ),

            const SizedBox(height: 20),

            // --- INFORMATIONS IMPORTANTES ---
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: const Text(
                "!!! ℹ️ Les frais de dossier et l'assurance sont à votre charge et seront déduits de votre premier versement.",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.blue,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    String value, {
    bool isBold = false,
    bool isSubtitle = false,
    bool isHighlight = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isSubtitle ? Colors.grey.shade600 : Colors.grey.shade700,
            fontSize: isSubtitle ? 12 : (isBold ? 16 : 14),
            fontWeight: isSubtitle ? FontWeight.w500 : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            fontSize: isBold ? 18 : (isSubtitle ? 12 : 14),
            color: isHighlight
                ? AppColors.bordeaux
                : (isBold ? AppColors.noir : AppColors.noir),
          ),
        ),
      ],
    );
  }

  // --- BOUTON VALIDER ---
  Widget _buildBoutonValider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: _isLoading ? null : _handleContinuerDemande,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.bordeaux,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            disabledBackgroundColor: Colors.grey.shade400,
          ),
          child: _isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.blanc),
                    strokeWidth: 2,
                  ),
                )
              : const Text(
                  "Continuer ma demande",
                  style: TextStyle(
                    color: AppColors.blanc,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }

  Future<void> _handleContinuerDemande() async {
    setState(() => _isLoading = true);

    // ✅ Ajouter le loader
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final result = await ApiService.initierDemande(
        montant: _montant,
        duree: _duree,

        typeActeur: _typeActeur.toString().split('.').last,
        fraisDossier: _fraisDossier,
        assurance: _assurance,
        interet: _interet,
        montantTotal: _montantTotalARembourser,
        mensualite: _mensualite,
      );
      if (!mounted) return;
      Navigator.of(context).pop();

      setState(() => _isLoading = false);

      if (result['success'] == true) {
        final int demandeId = result['demande']['id'];
        if (mounted) {
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(
          //     builder: (context) => ContinuerDemande(demandeId: demandeId),
          //   ),
          // );
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ContinuerDemande(
                demandeId: demandeId,
                typeActeur: _typeActeur, // ← type sélectionné par l'utilisateur
                montant: _montant, // ← pour docs conditionnels si > 1M FCFA
              ),
            ),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(result['message'] ?? 'Erreur serveur'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Impossible de contacter le serveur.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
