// import 'dart:io';

// import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
// import 'package:faarf/mon_app/services/api_service.dart';
// import 'package:faarf/mon_app/signature_electronique/views/signature_electronique.dart';
// import 'package:flutter/material.dart';
// import 'dart:async';

// class VerificationIdentite extends StatefulWidget {
//   final int demandeId;
//   const VerificationIdentite({super.key, required this.demandeId});

//   @override
//   State<VerificationIdentite> createState() => _VerificationIdentiteState();
// }

// class _VerificationIdentiteState extends State<VerificationIdentite> {
//   int _currentStep = 0; // 0: Intro, 1: Scan ID, 2: Selfie, 3: Analyse
//   // ignore: unused_field
//   bool _isAnalyzing = false;

//   void _nextStep() {
//     setState(() {
//       _currentStep++;
//     });
//     if (_currentStep == 3) {
//       _startAnalysis();
//     }
//   }

//   void _startAnalysis() async {
//     setState(() => _isAnalyzing = true);

//     try {
//       // Simulation photos (remplace par vrais fichiers capturés)
//       final tempDir = await Directory.systemTemp.createTemp();
//       final photoId = File('${tempDir.path}/id.jpg');
//       final photoSelfie = File('${tempDir.path}/selfie.jpg');
//       await photoId.writeAsBytes([0]);
//       await photoSelfie.writeAsBytes([0]);

//       final result = await ApiService.soumettreKyc(
//         demandeId: widget.demandeId,
//         photoIdentite: photoId,
//         photoSelfie: photoSelfie,
//       );

//       if (mounted && result['success'] == true) {
//         // CORRECTION: Utiliser SignatureElectronique au lieu de SignatureContrat
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => SignatureContrat(demandeId: widget.demandeId),
//           ),
//         );
//       }
//     } catch (e) {
//       if (mounted) {
//         setState(() => _isAnalyzing = false);
//         // Afficher l'erreur à l'utilisateur
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text("Erreur lors de la vérification: $e"),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor:
//           AppColors.noir, // Fond noir pour l'aspect caméra/sécurité
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.close, color: AppColors.blanc),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           "Vérification KYC",
//           style: TextStyle(color: AppColors.blanc),
//         ),
//       ),
//       body: _buildCurrentStep(),
//     );
//   }

//   Widget _buildCurrentStep() {
//     switch (_currentStep) {
//       case 0:
//         return _buildIntro();
//       case 1:
//         return _buildScanID();
//       case 2:
//         return _buildSelfie();
//       case 3:
//         return _buildAnalysis();
//       default:
//         return _buildIntro();
//     }
//   }

//   // --- ÉTAPE 0 : INTRODUCTION ---
//   Widget _buildIntro() {
//     return Padding(
//       padding: const EdgeInsets.all(30),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Icon(
//             Icons.verified_user_outlined,
//             size: 80,
//             color: Colors.blue,
//           ),
//           const SizedBox(height: 30),
//           const Text(
//             "Vérifions votre identité",
//             style: TextStyle(
//               color: AppColors.blanc,
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 15),
//           const Text(
//             "Pour sécuriser votre demande de crédit, nous devons valider votre pièce d'identité et effectuer une reconnaissance faciale rapide.",
//             textAlign: TextAlign.center,
//             style: TextStyle(color: Colors.grey, fontSize: 14),
//           ),
//           const SizedBox(height: 50),
//           _buildActionButton("Commencer la vérification", _nextStep),
//         ],
//       ),
//     );
//   }

//   // --- ÉTAPE 1 : SCAN ID ---
//   Widget _buildScanID() {
//     return Column(
//       children: [
//         const Padding(
//           padding: EdgeInsets.all(20),
//           child: Text(
//             "Placez le recto de votre carte d'identité dans le cadre",
//             textAlign: TextAlign.center,
//             style: TextStyle(color: AppColors.blanc, fontSize: 16),
//           ),
//         ),
//         const Spacer(),
//         // Cadre de guidage pour la carte
//         Container(
//           width: 300,
//           height: 190,
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.blue, width: 2),
//             borderRadius: BorderRadius.circular(15),
//           ),
//           child: Center(
//             child: Icon(
//               Icons.credit_card,
//               size: 50,
//               color: Colors.blue.withOpacity(0.5),
//             ),
//           ),
//         ),
//         const Spacer(),
//         _buildActionButton("Capturer la pièce d'identité", _nextStep),
//         const SizedBox(height: 30),
//       ],
//     );
//   }

//   // --- ÉTAPE 2 : SELFIE ---
//   Widget _buildSelfie() {
//     return Column(
//       children: [
//         const Padding(
//           padding: EdgeInsets.all(20),
//           child: Text(
//             "Placez votre visage dans le cercle",
//             textAlign: TextAlign.center,
//             style: TextStyle(color: AppColors.blanc, fontSize: 16),
//           ),
//         ),
//         const Spacer(),
//         // Cadre de guidage pour le visage
//         Container(
//           width: 250,
//           height: 250,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             border: Border.all(color: Colors.blue, width: 2),
//           ),
//           child: Center(
//             child: Icon(
//               Icons.face,
//               size: 80,
//               color: Colors.blue.withOpacity(0.5),
//             ),
//           ),
//         ),
//         const Spacer(),
//         _buildActionButton("Prendre le selfie", _nextStep),
//         const SizedBox(height: 30),
//       ],
//     );
//   }

//   // --- ÉTAPE 3 : ANALYSE ---
//   Widget _buildAnalysis() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const SizedBox(
//             width: 100,
//             height: 100,
//             child: CircularProgressIndicator(
//               color: Colors.blue,
//               strokeWidth: 6,
//             ),
//           ),
//           const SizedBox(height: 40),
//           const Text(
//             "Analyse biométrique en cours...",
//             style: TextStyle(
//               color: AppColors.blanc,
//               fontSize: 18,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             "Vérification de la concordance des données",
//             style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildActionButton(String label, VoidCallback onPressed) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 40),
//       child: SizedBox(
//         width: double.infinity,
//         height: 55,
//         child: ElevatedButton(
//           onPressed: onPressed,
//           style: ElevatedButton.styleFrom(
//             backgroundColor: AppColors.bordeaux,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(30),
//             ),
//           ),
//           child: Text(
//             label,
//             style: const TextStyle(
//               color: AppColors.blanc,
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:typed_data';
import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:faarf/mon_app/signature_electronique/views/signature_electronique.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class VerificationIdentite extends StatefulWidget {
  final int demandeId;
  const VerificationIdentite({super.key, required this.demandeId});

  @override
  State<VerificationIdentite> createState() => _VerificationIdentiteState();
}

class _VerificationIdentiteState extends State<VerificationIdentite> {
  int _currentStep = 0;
  bool _isAnalyzing = false;

  // ✅ Stocke les fichiers sélectionnés (compatible Web)
  PlatformFile? _photoIdentite;
  PlatformFile? _photoSelfie;

  // ── Sélectionner une photo ──
  Future<void> _pickPhoto(bool isIdentite) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        withData: true, // ✅ IMPORTANT pour le Web
      );

      if (result != null && result.files.isNotEmpty) {
        setState(() {
          if (isIdentite) {
            _photoIdentite = result.files.first;
          } else {
            _photoSelfie = result.files.first;
          }
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green.shade700,
            content: Text('✅ ${result.files.first.name} sélectionné'),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.shade700,
          content: Text('Erreur sélection : $e'),
        ),
      );
    }
  }

  void _nextStep() {
    // Vérifications avant de passer à l'étape suivante
    if (_currentStep == 1 && _photoIdentite == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.orange,
          content: Text(
            'Veuillez d\'abord sélectionner votre pièce d\'identité',
          ),
        ),
      );
      return;
    }
    if (_currentStep == 2 && _photoSelfie == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.orange,
          content: Text('Veuillez d\'abord prendre un selfie'),
        ),
      );
      return;
    }

    setState(() => _currentStep++);

    if (_currentStep == 3) {
      _startAnalysis();
    }
  }

  // ✅ Méthode corrigée — utilise soumettreKycWeb
  void _startAnalysis() async {
    setState(() => _isAnalyzing = true);

    try {
      // Si pas de vraies photos, créer des fichiers simulés
      PlatformFile photoId = _photoIdentite ?? _createFakeFile('id_photo.jpg');
      PlatformFile photoSelfie = _photoSelfie ?? _createFakeFile('selfie.jpg');

      final result = await ApiService.soumettreKycWeb(
        // ✅ nom correct
        demandeId: widget.demandeId,
        photoIdentite: photoId,
        photoSelfie: photoSelfie,
      );

      if (!mounted) return;

      if (result['success'] == true) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SignatureContrat(demandeId: widget.demandeId),
          ),
        );
      } else {
        setState(() => _isAnalyzing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red.shade700,
            content: Text(result['message'] ?? 'Erreur KYC'),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isAnalyzing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red.shade700,
            content: Text('Erreur : $e'),
          ),
        );
      }
    }
  }

  // ✅ Créer un PlatformFile simulé si pas de vraie photo (pour les tests)
  PlatformFile _createFakeFile(String name) {
    return PlatformFile(
      name: name,
      size: 1,
      bytes: Uint8List.fromList([0, 1, 2, 3]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.noir,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.blanc),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Vérification KYC",
          style: TextStyle(color: AppColors.blanc),
        ),
      ),
      body: _buildCurrentStep(),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildIntro();
      case 1:
        return _buildScanID();
      case 2:
        return _buildSelfie();
      case 3:
        return _buildAnalysis();
      default:
        return _buildIntro();
    }
  }

  // ── ÉTAPE 0 : INTRODUCTION ──
  Widget _buildIntro() {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.verified_user_outlined,
            size: 80,
            color: Colors.blue,
          ),
          const SizedBox(height: 30),
          const Text(
            "Vérifions votre identité",
            style: TextStyle(
              color: AppColors.blanc,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            "Pour sécuriser votre demande de crédit, nous devons valider "
            "votre pièce d'identité et effectuer une reconnaissance faciale rapide.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 50),
          _buildActionButton("Commencer la vérification", _nextStep),
        ],
      ),
    );
  }

  // ── ÉTAPE 1 : SCAN ID ──
  Widget _buildScanID() {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            "Sélectionnez votre pièce d'identité",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.blanc, fontSize: 16),
          ),
        ),
        const Spacer(),

        // ✅ Zone de sélection fichier
        GestureDetector(
          onTap: () => _pickPhoto(true),
          child: Container(
            width: 300,
            height: 190,
            decoration: BoxDecoration(
              border: Border.all(
                color: _photoIdentite != null ? Colors.green : Colors.blue,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(15),
              color: _photoIdentite != null
                  ? Colors.green.withOpacity(0.1)
                  : Colors.blue.withOpacity(0.05),
            ),
            child: _photoIdentite != null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 50,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _photoIdentite!.name,
                        style: const TextStyle(
                          color: Colors.green,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.credit_card,
                        size: 50,
                        color: Colors.blue.withOpacity(0.5),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Cliquez pour sélectionner",
                        style: TextStyle(color: Colors.blue, fontSize: 12),
                      ),
                    ],
                  ),
          ),
        ),

        const Spacer(),
        _buildActionButton(
          _photoIdentite != null
              ? "Continuer ✓"
              : "Sélectionner la pièce d'identité",
          _photoIdentite != null ? _nextStep : () => _pickPhoto(true),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  // ── ÉTAPE 2 : SELFIE ──
  Widget _buildSelfie() {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            "Sélectionnez une photo de votre visage",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.blanc, fontSize: 16),
          ),
        ),
        const Spacer(),

        // ✅ Zone de sélection selfie
        GestureDetector(
          onTap: () => _pickPhoto(false),
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: _photoSelfie != null ? Colors.green : Colors.blue,
                width: 2,
              ),
              color: _photoSelfie != null
                  ? Colors.green.withOpacity(0.1)
                  : Colors.blue.withOpacity(0.05),
            ),
            child: _photoSelfie != null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 60,
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          _photoSelfie!.name,
                          style: const TextStyle(
                            color: Colors.green,
                            fontSize: 11,
                          ),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.face,
                        size: 80,
                        color: Colors.blue.withOpacity(0.5),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Cliquez pour sélectionner",
                        style: TextStyle(color: Colors.blue, fontSize: 12),
                      ),
                    ],
                  ),
          ),
        ),

        const Spacer(),
        _buildActionButton(
          _photoSelfie != null
              ? "Lancer l'analyse ✓"
              : "Sélectionner un selfie",
          _photoSelfie != null ? _nextStep : () => _pickPhoto(false),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  // ── ÉTAPE 3 : ANALYSE ──
  Widget _buildAnalysis() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 100,
            height: 100,
            child: CircularProgressIndicator(
              color: Colors.blue,
              strokeWidth: 6,
            ),
          ),
          const SizedBox(height: 40),
          const Text(
            "Analyse biométrique en cours...",
            style: TextStyle(
              color: AppColors.blanc,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Envoi des données au serveur...",
            style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.bordeaux,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.blanc,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
