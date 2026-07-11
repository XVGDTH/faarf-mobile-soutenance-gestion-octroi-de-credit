import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:flutter/material.dart';

// ════════════════════════════════════════════
//  COULEURS FAARF (Basé sur vos préférences)
// ════════════════════════════════════════════

class NotationAgent extends StatefulWidget {
  const NotationAgent({super.key});

  @override
  State<NotationAgent> createState() => _NotationAgentState();
}

class _NotationAgentState extends State<NotationAgent> {
  // Scores de notation (1 à 5)
  double _qualiteTravail = 0;
  double _rapiditeTraitement = 0;
  double _amabiliteServiabilite = 0;
  double _clarteExplications = 0;

  final TextEditingController _commentaireController = TextEditingController();

  @override
  void dispose() {
    _commentaireController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grisClair,
      appBar: AppBar(
        backgroundColor: AppColors.bordeaux,
        title: const Text(
          'Notez votre Agent FAARF',
          style: TextStyle(color: AppColors.blanc, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.blanc),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- EN-TÊTE AGENT ---
            _buildAgentHeader(),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Votre avis compte énormément !',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.noir,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Aidez-nous à améliorer la qualité de nos services en notant votre expérience avec notre agent.',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 25),

                  // --- CRITÈRES DE NOTATION ---
                  _buildRatingItem(
                    'Qualité du travail',
                    'Précision et pertinence des informations',
                    _qualiteTravail,
                    (rating) => setState(() => _qualiteTravail = rating),
                  ),
                  _buildRatingItem(
                    'Rapidité du traitement',
                    'Délai de réponse à votre demande',
                    _rapiditeTraitement,
                    (rating) => setState(() => _rapiditeTraitement = rating),
                  ),
                  _buildRatingItem(
                    'Amabilité et Serviabilité',
                    'Accueil et courtoisie lors du RDV',
                    _amabiliteServiabilite,
                    (rating) => setState(() => _amabiliteServiabilite = rating),
                  ),
                  _buildRatingItem(
                    'Clarté des explications',
                    'Compréhension des étapes du crédit',
                    _clarteExplications,
                    (rating) => setState(() => _clarteExplications = rating),
                  ),

                  const SizedBox(height: 20),

                  // --- CHAMP COMMENTAIRE ---
                  const Text(
                    'Un mot à ajouter ? (Optionnel)',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _commentaireController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText:
                          'Dites-nous ce que vous avez particulièrement apprécié ou ce que nous pouvons améliorer...',
                      hintStyle: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                      filled: true,
                      fillColor: AppColors.blanc,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: AppColors.bordeaux,
                          width: 2,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // --- BOUTON DE SOUMISSION ---
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _submitNotation,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.bordeaux,
                        foregroundColor: AppColors.blanc,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                      ),
                      child: const Text(
                        'ENVOYER MA NOTATION',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET : EN-TÊTE AGENT ---
  // Widget _buildAgentHeader() {
  //   return Container(
  //     width: double.infinity,
  //     padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
  //     decoration: const BoxDecoration(
  //       color: AppColors.bordeaux,
  //       borderRadius: BorderRadius.only(
  //         bottomLeft: Radius.circular(30),
  //         bottomRight: Radius.circular(30),
  //       ),
  //     ),
  //     child: Row(
  //       children: [
  //         Container(
  //           padding: const EdgeInsets.all(3),
  //           decoration: const BoxDecoration(
  //             color: AppColors.jaune,
  //             shape: BoxShape.circle,
  //           ),
  //           child: const CircleAvatar(
  //             radius: 40,
  //             backgroundColor: AppColors.grisClair,
  //             child: Icon(Icons.person, size: 50, color: AppColors.bordeaux),
  //           ),
  //         ),
  //         const SizedBox(width: 20),
  //         const Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(
  //               'Mme. KABORE Aminata',
  //               style: TextStyle(
  //                 color: AppColors.blanc,
  //                 fontSize: 20,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             Text(
  //               'Conseillère Clientèle FAARF',
  //               style: TextStyle(
  //                 color: AppColors.jaune,
  //                 fontSize: 14,
  //                 fontWeight: FontWeight.w500,
  //               ),
  //             ),
  //             SizedBox(height: 5),
  //             Row(
  //               children: [
  //                 Icon(Icons.verified, color: AppColors.jaune, size: 16),
  //                 SizedBox(width: 5),
  //                 Text(
  //                   'Agent Certifié',
  //                   style: TextStyle(color: Colors.white70, fontSize: 12),
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }
  // --- WIDGET : EN-TÊTE AGENT (version sans icône utilisateur) ---
  Widget _buildAgentHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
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
            'Notez votre Agent FAARF',
            style: TextStyle(
              color: AppColors.blanc,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Mme. KABORE Aminata',
            style: TextStyle(
              color: AppColors.blanc,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            'Conseillère Clientèle FAARF',
            style: TextStyle(
              color: AppColors.jaune,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.verified, color: AppColors.jaune, size: 18),
              const SizedBox(width: 6),
              const Text(
                'Agent Certifié',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- WIDGET : ÉLÉMENT DE NOTATION (ÉTOILES) ---
  Widget _buildRatingItem(
    String title,
    String subtitle,
    double currentRating,
    Function(double) onRatingChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.blanc,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(5, (index) {
              return IconButton(
                onPressed: () => onRatingChanged(index + 1.0),
                icon: Icon(
                  index < currentRating
                      ? Icons.star_rounded
                      : Icons.star_outline_rounded,
                  color: index < currentRating
                      ? AppColors.jaune
                      : Colors.grey.shade300,
                  size: 40,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              );
            }),
          ),
        ],
      ),
    );
  }

  // --- LOGIQUE DE SOUMISSION ---
  void _submitNotation() {
    if (_qualiteTravail == 0 ||
        _rapiditeTraitement == 0 ||
        _amabiliteServiabilite == 0 ||
        _clarteExplications == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez attribuer une note à chaque critère.'),
          backgroundColor: AppColors.bordeaux,
        ),
      );
      return;
    }

    // Simulation d'envoi API
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: AppColors.jaune),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context); // Fermer le loader

      // Affichage du succès
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (context) => Container(
          padding: const EdgeInsets.all(30),
          decoration: const BoxDecoration(
            color: AppColors.blanc,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: Colors.green,
                size: 80,
              ),
              const SizedBox(height: 20),
              const Text(
                'Merci pour votre retour !',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Votre avis a bien été enregistré et nous aide à améliorer nos services pour toutes les clientes du FAARF.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // Fermer le BottomSheet
                    Navigator.pop(context); // Retourner à la page précédente
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bordeaux,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'RETOUR À L\'ACCUEIL',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
