import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:flutter/material.dart';

class ParrainagePage extends StatelessWidget {
  const ParrainagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blanc,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: AppColors.noir),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              // --- ILLUSTRATION ---
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.jaune.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.card_giftcard,
                  size: 100,
                  color: AppColors.jauneVif,
                ),
              ),
              const SizedBox(height: 30),

              // --- TEXTE D'APPEL ---
              const Text(
                "Gagnez 5000 fcfa par ami parrainé",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.noir,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                "Partagez votre code avec vos proches. Lorsqu'ils ouvrent un compte ou souscrivent à un prêt, vous recevez tous les deux 5000 fcfa directement sur votre compte.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey, height: 1.5),
              ),

              const SizedBox(height: 40),

              // --- CODE DE PARRAINAGE ---
              const Text(
                "VOTRE CODE DE PARRAINAGE",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "WYLL-2026-FLOA",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.copy, color: AppColors.bordeaux),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Code copié dans le presse-papier !"),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              // --- BOUTON DE PARTAGE ---
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share, color: AppColors.blanc),
                  label: const Text(
                    "Partager mon lien",
                    style: TextStyle(
                      color: AppColors.blanc,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bordeaux,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              TextButton(
                onPressed: () {},
                child: const Text(
                  "Voir les conditions de l'offre",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
