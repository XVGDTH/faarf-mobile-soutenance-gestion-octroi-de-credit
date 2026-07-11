import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:flutter/material.dart';

// ════════════════════════════════════════════
//  COULEURS FAARF (Bordeaux, Jaune, Noir)
// ════════════════════════════════════════════

// ════════════════════════════════════════════
//  PAGE 1 : APPEL TÉLÉPHONIQUE
// ════════════════════════════════════════════
class AppelPage extends StatelessWidget {
  const AppelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grisClair,
      appBar: AppBar(
        backgroundColor: AppColors.bordeaux,
        title: const Text(
          'Nous Appeler',
          style: TextStyle(color: AppColors.blanc, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.blanc),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Besoin d\'une assistance immédiate ?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.noir,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Nos conseillères sont à votre écoute du Lundi au Vendredi de 08h à 16h.',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 30),
            _buildPhoneCard(
              'Siège Social (Ouagadougou)',
              '+226 25 30 00 00',
              Icons.business_rounded,
            ),
            _buildPhoneCard(
              'Agence Bobo-Dioulasso',
              '+226 20 97 00 00',
              Icons.location_city_rounded,
            ),
            _buildPhoneCard(
              'Agence Koudougou',
              '+226 25 44 00 00',
              Icons.location_on_rounded,
            ),
            _buildPhoneCard(
              'Agence Kaya',
              '+226 25 54 00 00',
              Icons.location_on_rounded,
            ),
            _buildPhoneCard(
              'Agence Tenkodogo',
              '+226 20 95 63 45',
              Icons.location_on_rounded,
            ),
            _buildPhoneCard(
              'Service Client (Numéro Vert)',
              '80 00 11 00',
              Icons.headset_mic_rounded,
              isFree: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhoneCard(
    String title,
    String phone,
    IconData icon, {
    bool isFree = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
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
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isFree
                  ? Colors.green.shade50
                  : AppColors.bordeaux.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isFree ? Colors.green : AppColors.bordeaux,
              size: 24,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  phone,
                  style: TextStyle(
                    color: isFree ? Colors.green.shade700 : AppColors.bordeaux,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              /* Logique d'appel */
            },
            icon: const Icon(
              Icons.phone_forwarded_rounded,
              color: AppColors.jaune,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════
//  PAGE 2 : ENVOI D'EMAIL
// ════════════════════════════════════════════
class EmailPage extends StatefulWidget {
  const EmailPage({super.key});

  @override
  State<EmailPage> createState() => _EmailPageState();
}

class _EmailPageState extends State<EmailPage> {
  final _formKey = GlobalKey<FormState>();
  String _selectedSubject = 'Question sur un crédit';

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
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Envoyez-nous un message',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Nous vous répondrons sous 24h à 48h ouvrées.',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 30),

              // --- SUJET ---
              const Text(
                'Objet de votre demande',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: AppColors.blanc,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedSubject,
                    isExpanded: true,
                    items:
                        [
                              'Question sur un crédit',
                              'Problème technique',
                              'Prendre un rendez-vous',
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
              const SizedBox(height: 20),

              // --- MESSAGE ---
              const Text(
                'Votre message',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 10),
              TextFormField(
                maxLines: 6,
                decoration: InputDecoration(
                  hintText: 'Détaillez votre demande ici...',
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

              // --- BOUTON ENVOYER ---
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Message envoyé avec succès !'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bordeaux,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.send_rounded, color: AppColors.blanc),
                      SizedBox(width: 10),
                      Text(
                        'ENVOYER L\'EMAIL',
                        style: TextStyle(
                          color: AppColors.blanc,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
