import 'package:faarf/mon_app/inscription/views/inscription.dart';
import 'package:faarf/mon_app/login/views/login.dart';
import 'package:flutter/material.dart';

// ════════════════════════════════════════════
//  PALETTE GLOBALE — couleur.dart
//  Usage : import 'couleur.dart';
//  Puis   : color: AppColors.bordeaux
// ════════════════════════════════════════════
class AppColors {
  // Constructeur privé — classe utilitaire non instanciable
  AppColors._();

  // ── Famille bordeaux ──────────────────────
  static const Color bordeaux = Color(0xFF7A0000);
  static const Color bordeauxDark = Color(0xFF4A0000);

  // ── Famille jaune / or ────────────────────
  static const Color jaune = Color(0xFFFFD700);
  static const Color jauneVif = Color(0xFFFFCC00);

  // ── Famille orange ────────────────────────
  static const Color orange = Color(0xFFE55A00);

  // ── Famille noirs ─────────────────────────
  static const Color noir = Color(0xFF0D0D0D);
  static const Color noirChaud = Color(0xFF1C0A00);

  // ── Blanc ─────────────────────────────────
  static const Color blanc = Color(0xFFFFFFFF);
  // ── Famille gris ─────────────────────────
  static const Color grisClair = Color(0xFFF5F5F5);
  //
  static const Color border = Color(0xFFEEEEEE);
  static const Color grisFonce = Color(0xFF333333);
}

class Acceuil extends StatefulWidget {
  const Acceuil({super.key});

  @override
  State<Acceuil> createState() => _AcceuilState();
}

class _AcceuilState extends State<Acceuil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.noir,
      body: Column(
        children: [
          // Partie supérieure avec la vague et l'image
          ClipPath(
            clipper: WaveClipper(),
            child: Container(
              height: MediaQuery.of(context).size.height * 0.6,
              width: double.infinity,
              color:
                  AppColors.bordeaux, // Utilisation de votre couleur bordeaux
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(40.0),
                  child: Image.asset(
                    'assets/images/logo.jpg', // Remplacez par votre chemin d'asset
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      // Placeholder si l'image n'est pas trouvée
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.sports_basketball,
                            size: 100,
                            color: AppColors.blanc.withOpacity(0.5),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Image Asset Ici",
                            style: TextStyle(
                              color: AppColors.blanc.withOpacity(0.5),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),

          // Partie inférieure avec le texte et les boutons
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'FAARF',
                    style: TextStyle(
                      color: AppColors.blanc,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Favoriser l'autonomisation des femmes et leur insertion professionelle ",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.blanc,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Bouton Créer un compte
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.bordeaux,
                      foregroundColor: AppColors.blanc,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Inscription(),
                          ),
                        );
                      },
                      child: const Text(
                        'Creer un compte',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Bouton Login
                  TextButton(
                    onPressed: () {},
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Login()),
                        );
                      },
                      child: const Text(
                        'Se connecter',
                        style: TextStyle(
                          color: AppColors.jauneVif,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Clipper pour créer la forme de vague
class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 80);

    // Première courbe de la vague
    var firstControlPoint = Offset(size.width / 4, size.height);
    var firstEndPoint = Offset(size.width / 2.25, size.height - 30.0);
    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );

    // Deuxième courbe de la vague
    var secondControlPoint = Offset(
      size.width - (size.width / 3.25),
      size.height - 65,
    );
    var secondEndPoint = Offset(size.width, size.height - 40);
    path.quadraticBezierTo(
      secondControlPoint.dx,
      secondControlPoint.dy,
      secondEndPoint.dx,
      secondEndPoint.dy,
    );

    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
