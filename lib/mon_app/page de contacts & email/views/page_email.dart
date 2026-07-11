import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:flutter/material.dart';

// ════════════════════════════════════════════

// ════════════════════════════════════════════
//  PAGE : ENVOI D'EMAIL (Nous Écrire)
// ════════════════════════════════════════════
class EmailPage extends StatefulWidget {
  const EmailPage({super.key});

  @override
  State<EmailPage> createState() => _EmailPageState();
}

class _EmailPageState extends State<EmailPage> {
  final _formKey = GlobalKey<FormState>();
  String _selectedSubject = 'Question sur un crédit';
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grisClair,
      appBar: AppBar(
        backgroundColor: AppColors.bordeaux,
        title: const Text(
          'Nous Écrire',
          style: TextStyle(color: AppColors.blanc, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.blanc),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- TITRE ET DESCRIPTION ---
              const Text(
                'Envoyez-nous un message',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.noir,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Une question ? Un problème ? Nos conseillères vous répondront sous 24h à 48h ouvrées.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 35),

              // --- CHAMP : OBJET DE LA DEMANDE ---
              const Text(
                'Objet de votre demande',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: AppColors.grisFonce,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.blanc,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedSubject,
                    isExpanded: true,
                    icon: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: AppColors.bordeaux,
                    ),
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.noir,
                      fontWeight: FontWeight.w500,
                    ),
                    items:
                        [
                              'Question sur un crédit',
                              'Problème technique',
                              'Prendre un rendez-vous',
                              'Suggestion ou Réclamation',
                              'Autre',
                            ]
                            .map(
                              (s) => DropdownMenuItem(value: s, child: Text(s)),
                            )
                            .toList(),
                    onChanged: (v) => setState(() => _selectedSubject = v!),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // --- CHAMP : VOTRE MESSAGE ---
              const Text(
                'Votre message',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: AppColors.grisFonce,
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _messageController,
                maxLines: 8,
                style: const TextStyle(fontSize: 14),
                decoration: InputDecoration(
                  hintText:
                      'Détaillez votre demande ici pour une réponse plus précise...',
                  hintStyle: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade400,
                  ),
                  filled: true,
                  fillColor: AppColors.blanc,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: AppColors.bordeaux,
                      width: 2,
                    ),
                  ),
                  contentPadding: const EdgeInsets.all(20),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez saisir votre message';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 40),

              // --- BOUTON ENVOYER ---
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: _envoyerEmail,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bordeaux,
                    foregroundColor: AppColors.blanc,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    elevation: 4,
                    shadowColor: AppColors.bordeaux.withOpacity(0.4),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.send_rounded, size: 22),
                      SizedBox(width: 12),
                      Text(
                        'ENVOYER L\'EMAIL',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // --- NOTE DE CONFIDENTIALITÉ ---
              Center(
                child: Text(
                  'Vos données sont protégées et traitées en toute confidentialité.',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade500,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- LOGIQUE D'ENVOI ---
  void _envoyerEmail() {
    if (_formKey.currentState!.validate()) {
      // Simulation d'envoi
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(color: AppColors.jaune),
        ),
      );

      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pop(context); // Fermer le loader

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.check_circle_rounded, color: Colors.white),
                SizedBox(width: 10),
                Text('Votre message a été envoyé avec succès !'),
              ],
            ),
            backgroundColor: Colors.green.shade700,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            margin: const EdgeInsets.all(20),
          ),
        );

        Navigator.pop(context); // Retourner à la page précédente
      });
    }
  }
}
