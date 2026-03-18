// import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
// import 'package:faarf/mon_app/constantes/icones_user.dart';
// import 'package:faarf/mon_app/constantes/menu.dart';
// import 'package:faarf/mon_app/services/api_service.dart';
// import 'package:faarf/mon_app/verification_identite/views/verification_identite.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/material.dart';

// class ContinuerDemande extends StatefulWidget {
//   final int demandeId;
//   const ContinuerDemande({super.key, required this.demandeId});

//   @override
//   State<ContinuerDemande> createState() => _ContinuerDemandeState();
// }

// class _ContinuerDemandeState extends State<ContinuerDemande> {
//   // ✅ Stocke les PlatformFile (compatible Web)
//   final Map<String, PlatformFile?> _fichiers = {
//     "Pièce d'identité (Recto/Verso)": null,
//     "Justificatif de domicile (-3 mois)": null,
//     "Relevé d'Identité Bancaire (RIB)": null,
//     "Dernier bulletin de salaire": null,
//   };

//   bool _isUploading = false;

//   bool get _allUploaded => _fichiers.values.every((f) => f != null);

//   Future<void> _pickDocument(String docName) async {
//     try {
//       final result = await FilePicker.platform.pickFiles(
//         type: FileType.custom,
//         allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
//         withData: true, // ✅ IMPORTANT : charge les bytes sur Web
//       );

//       if (result != null && result.files.isNotEmpty) {
//         setState(() {
//           _fichiers[docName] = result.files.first;
//         });
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             backgroundColor: Colors.green.shade700,
//             content: Text('✅ ${result.files.first.name} ajouté'),
//             duration: const Duration(seconds: 2),
//           ),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           backgroundColor: Colors.red.shade700,
//           content: Text('Erreur lors de la sélection : $e'),
//         ),
//       );
//     }
//   }

//   Future<void> _soumettreTousLesDocuments() async {
//     setState(() => _isUploading = true);

//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (_) => const Center(child: CircularProgressIndicator()),
//     );

//     try {
//       final result = await ApiService.uploadDocumentsWeb(
//         demandeId: widget.demandeId,
//         pieceIdentite: _fichiers["Pièce d'identité (Recto/Verso)"]!,
//         justificatifDomicile: _fichiers["Justificatif de domicile (-3 mois)"]!,
//         rib: _fichiers["Relevé d'Identité Bancaire (RIB)"]!,
//         bulletinSalaire: _fichiers["Dernier bulletin de salaire"]!,
//       );

//       if (!mounted) return;
//       Navigator.of(context).pop(); // Ferme le loader

//       if (result['success'] == true) {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => VerificationIdentite(demandeId: widget.demandeId),
//           ),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             backgroundColor: Colors.red.shade700,
//             content: Text(result['message'] ?? 'Erreur serveur'),
//           ),
//         );
//       }
//     } catch (e) {
//       if (!mounted) return;
//       Navigator.of(context).pop();
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           backgroundColor: Colors.red.shade700,
//           content: Text('Erreur : $e'),
//         ),
//       );
//     } finally {
//       if (mounted) setState(() => _isUploading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F7FA),
//       appBar: AppBar(
//         backgroundColor: AppColors.bordeaux,
//         elevation: 0,
//         title: const Text(
//           "Justificatifs",
//           style: TextStyle(color: AppColors.blanc),
//         ),
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 15),
//             child: UserIcons.userAvatar(size: 35),
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // ── HEADER PROGRESSION ──
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(20),
//               color: Colors.blue,
//               child: Column(
//                 children: [
//                   const Text(
//                     "Étape 2 sur 4 : Envoi des documents",
//                     style: TextStyle(
//                       color: AppColors.blanc,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   LinearProgressIndicator(
//                     value: 0.50,
//                     backgroundColor: AppColors.blanc.withOpacity(0.3),
//                     valueColor: const AlwaysStoppedAnimation<Color>(
//                       AppColors.jaune,
//                     ),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 25),

//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20),
//               child: Text(
//                 "Veuillez transmettre vos documents",
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.noir,
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),

//             // ── LISTE DOCUMENTS ──
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: Column(
//                 children: _fichiers.keys.map((docName) {
//                   return _buildUploadCard(docName);
//                 }).toList(),
//               ),
//             ),

//             const SizedBox(height: 40),

//             // ── BOUTON SOUMETTRE ──
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 55,
//                 child: ElevatedButton(
//                   onPressed: (_allUploaded && !_isUploading)
//                       ? _soumettreTousLesDocuments
//                       : null,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.bordeaux,
//                     disabledBackgroundColor: Colors.grey.shade300,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                   ),
//                   child: _isUploading
//                       ? const CircularProgressIndicator(color: Colors.white)
//                       : const Text(
//                           "Passer à la vérification",
//                           style: TextStyle(
//                             color: AppColors.blanc,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 30),
//           ],
//         ),
//       ),
//       bottomNavigationBar: CustomBottomMenu(currentIndex: 1, onTap: (_) {}),
//     );
//   }

//   Widget _buildUploadCard(String title) {
//     final PlatformFile? fichier = _fichiers[title];
//     final bool isUploaded = fichier != null;

//     return Container(
//       margin: const EdgeInsets.only(bottom: 15),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppColors.blanc,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: isUploaded ? Colors.green.shade200 : Colors.grey.shade200,
//         ),
//       ),
//       child: Row(
//         children: [
//           Icon(
//             isUploaded ? Icons.check_circle : Icons.cloud_upload_outlined,
//             color: isUploaded ? Colors.green : Colors.blue,
//           ),
//           const SizedBox(width: 15),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 14,
//                   ),
//                 ),
//                 Text(
//                   isUploaded ? fichier.name : "Aucun fichier sélectionné",
//                   style: TextStyle(
//                     color: isUploaded ? Colors.green : Colors.grey,
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           TextButton(
//             onPressed: () => _pickDocument(title),
//             child: Text(
//               isUploaded ? "Modifier" : "Ajouter",
//               style: const TextStyle(color: AppColors.bordeaux),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:faarf/mon_app/constantes/icones_user.dart';
import 'package:faarf/mon_app/constantes/menu.dart';
import 'package:faarf/mon_app/constantes/types.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:faarf/mon_app/verification_identite/views/verification_identite.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

// --- ÉNUMÉRATION DES TYPES D'ACTEURS ---
// enum TypeActeur { individuel, groupement, association }

class ContinuerDemande extends StatefulWidget {
  final int demandeId;
  final TypeActeur typeActeur;
  final double montant;

  const ContinuerDemande({
    super.key,
    required this.demandeId,
    this.typeActeur = TypeActeur.individuel,
    this.montant = 0,
  });

  @override
  State<ContinuerDemande> createState() => _ContinuerDemandeState();
}

class _ContinuerDemandeState extends State<ContinuerDemande> {
  // ✅ Stocke les PlatformFile (compatible Web)
  final Map<String, PlatformFile?> _fichiers = {};

  // ✅ Compteur pour les 4 photos des individuels
  final Map<String, List<PlatformFile?>> _photosIndividuels = {
    'Photo 1': [null],
    'Photo 2': [null],
    'Photo 3': [null],
    'Photo 4': [null],
  };

  final bool _isUploading = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _initializeDocuments();
  }

  void _initializeDocuments() {
    _fichiers.clear();

    if (widget.typeActeur == TypeActeur.individuel) {
      // Documents pour les individuels
      _fichiers['Pièce d\'identité (Recto)'] = null;
      _fichiers['Pièce d\'identité (Verso)'] = null;
    } else if (widget.typeActeur == TypeActeur.groupement ||
        widget.typeActeur == TypeActeur.association) {
      // Documents pour groupements et associations
      _fichiers['Caution Mutuelle Légalisée'] = null;
      _fichiers['Relevé d\'Identité Bancaire (RIB)'] = null;
      _fichiers['Récépissé de l\'organisation'] = null;

      // Engagement conditionnel (si montant > 1M FCFA)
      if (widget.montant > 1000000) {
        _fichiers['Engagement et Acte d\'Aval'] = null;
        _fichiers['CNIB de la Personne Aval'] = null;
      }

      // Documents supplémentaires
      _fichiers['Statuts de l\'organisation'] = null;
      _fichiers['Procès-verbal d\'assemblée'] = null;
      _fichiers['Justificatif de domicile'] = null;
    }
  }

  bool get _allUploaded {
    // Pour individuels : vérifier pièce d'identité + 4 photos
    if (widget.typeActeur == TypeActeur.individuel) {
      bool pieceComplete =
          _fichiers['Pièce d\'identité (Recto)'] != null &&
          _fichiers['Pièce d\'identité (Verso)'] != null;
      bool photosComplete = _photosIndividuels.values.every(
        (photos) => photos.isNotEmpty && photos.first != null,
      );
      return pieceComplete && photosComplete;
    }

    // Pour groupements/associations : tous les fichiers obligatoires
    return _fichiers.values.every((f) => f != null);
  }

  Future<void> _pickDocument(String docName) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
        withData: true,
      );

      if (result != null && result.files.isNotEmpty) {
        setState(() {
          _fichiers[docName] = result.files.first;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green.shade700,
            content: Text('✅ ${result.files.first.name} ajouté'),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.shade700,
          content: Text('Erreur lors de la sélection : $e'),
        ),
      );
    }
  }

  // Future<void> _pickPhoto(String photoName) async {
  //   try {
  //     final result = await FilePicker.platform.pickFiles(
  //       type: FileType.image,
  //       allowedExtensions: ['jpg', 'jpeg', 'png'],
  //       withData: true,
  //     );

  //     if (result != null && result.files.isNotEmpty) {
  //       setState(() {
  //         _photosIndividuels[photoName] = [result.files.first];
  //       });
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           backgroundColor: Colors.green.shade700,
  //           content: Text('✅ Photo ajoutée'),
  //           duration: const Duration(seconds: 2),
  //         ),
  //       );
  //     }
  //   } catch (e) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         backgroundColor: Colors.red.shade700,
  //         content: Text('Erreur lors de la sélection : $e'),
  //       ),
  //     );
  //   }
  // }

  Future<void> _pickPhoto(String photoName) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        // ✅ FileType.image n'accepte PAS allowedExtensions
        // Deux options possibles :

        // OPTION A — FileType.image (sans allowedExtensions)
        type: FileType.image,

        // allowedExtensions: ['jpg', 'jpeg', 'png'], ← SUPPRIMER cette ligne
        withData: true,
      );

      if (result != null && result.files.isNotEmpty) {
        setState(() {
          _photosIndividuels[photoName] = [result.files.first];
        });
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green.shade700,
            content: Text('✅ ${result.files.first.name} ajoutée'),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.shade700,
          content: Text('Erreur lors de la sélection : $e'),
        ),
      );
    }
  }

  Future<void> _soumettreTousLesDocuments() async {
    setState(() => _isLoading = true);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      late final Map<String, dynamic> result;

      if (widget.typeActeur == TypeActeur.individuel) {
        // Upload pour individuels
        result = await ApiService.uploadDocumentsIndividuel(
          demandeId: widget.demandeId,
          pieceIdentiteRecto: _fichiers['Pièce d\'identité (Recto)']!,
          pieceIdentiteVerso: _fichiers['Pièce d\'identité (Verso)']!,
          photo1: _photosIndividuels['Photo 1']![0]!,
          photo2: _photosIndividuels['Photo 2']![0]!,
          photo3: _photosIndividuels['Photo 3']![0]!,
          photo4: _photosIndividuels['Photo 4']![0]!,
        );
      } else {
        // Upload pour groupements/associations
        final Map<String, PlatformFile?> docsOptionnels = {};

        // Ajouter les documents optionnels s'ils existent
        if (widget.montant > 1000000) {
          docsOptionnels['engagement'] =
              _fichiers['Engagement et Acte d\'Aval'];
          docsOptionnels['cnibAval'] = _fichiers['CNIB de la Personne Aval'];
        }

        docsOptionnels['statuts'] = _fichiers['Statuts de l\'organisation'];
        docsOptionnels['procesVerbal'] =
            _fichiers['Procès-verbal d\'assemblée'];
        docsOptionnels['justificatif'] = _fichiers['Justificatif de domicile'];

        result = await ApiService.uploadDocumentsGroupement(
          demandeId: widget.demandeId,
          cautionMutuelle: _fichiers['Caution Mutuelle Légalisée']!,
          rib: _fichiers['Relevé d\'Identité Bancaire (RIB)']!,
          recepisse: _fichiers['Récépissé de l\'organisation']!,
          docsOptionnels: docsOptionnels,
          typeActeur: widget.typeActeur == TypeActeur.groupement
              ? 'groupement'
              : 'association',
        );
      }

      if (!mounted) return;
      Navigator.of(context).pop();

      if (result['success'] == true) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => VerificationIdentite(demandeId: widget.demandeId),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red.shade700,
            content: Text(result['message'] ?? 'Erreur serveur'),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.shade700,
          content: Text('Erreur : $e'),
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: AppColors.bordeaux,
        elevation: 0,
        title: const Text(
          "Justificatifs",
          style: TextStyle(color: AppColors.blanc),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: UserIcons.userAvatar(size: 35),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── HEADER PROGRESSION ──
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.blue,
              child: Column(
                children: [
                  Text(
                    "Étape 2 sur 4 : Envoi des documents (${_getActeurLabel()})",
                    style: const TextStyle(
                      color: AppColors.blanc,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 15),
                  LinearProgressIndicator(
                    value: 0.50,
                    backgroundColor: AppColors.blanc.withOpacity(0.3),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.jaune,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Veuillez transmettre vos documents",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.noir,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _getDocumentsDescription(),
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ── CONTENU SELON LE TYPE D'ACTEUR ──
            if (widget.typeActeur == TypeActeur.individuel)
              _buildIndividuelDocuments()
            else
              _buildGroupementAssociationDocuments(),

            const SizedBox(height: 40),

            // ── BOUTON SOUMETTRE ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: (_allUploaded && !_isUploading)
                      ? _soumettreTousLesDocuments
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bordeaux,
                    disabledBackgroundColor: Colors.grey.shade300,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: _isUploading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          "Passer à la vérification",
                          style: TextStyle(
                            color: AppColors.blanc,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomMenu(currentIndex: 1, onTap: (_) {}),
    );
  }

  // ── DOCUMENTS POUR INDIVIDUELS ──
  Widget _buildIndividuelDocuments() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Pièce d'identité
          _buildSectionTitle("Pièce d'Identité"),
          _buildUploadCard('Pièce d\'identité (Recto)'),
          _buildUploadCard('Pièce d\'identité (Verso)'),
          const SizedBox(height: 30),

          // Section Photos
          _buildSectionTitle("Photos (4 photos requises)"),
          const Text(
            "Téléchargez 4 photos de vous-même (portrait, de face)",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 15),
          _buildPhotoGrid(),
        ],
      ),
    );
  }

  Widget _buildPhotoGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      children: _photosIndividuels.keys.map((photoName) {
        final photo = _photosIndividuels[photoName]?[0];
        final bool isUploaded = photo != null;

        return GestureDetector(
          onTap: () => _pickPhoto(photoName),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.blanc,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isUploaded
                    ? Colors.green.shade200
                    : Colors.grey.shade200,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isUploaded ? Icons.check_circle : Icons.add_a_photo_outlined,
                  color: isUploaded ? Colors.green : Colors.blue,
                  size: 32,
                ),
                const SizedBox(height: 8),
                Text(
                  photoName,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  isUploaded ? '✓ Ajoutée' : 'Cliquez pour ajouter',
                  style: TextStyle(
                    fontSize: 10,
                    color: isUploaded ? Colors.green : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── DOCUMENTS POUR GROUPEMENTS/ASSOCIATIONS ──
  Widget _buildGroupementAssociationDocuments() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // Documents obligatoires
          _buildSectionTitle("Documents Obligatoires"),
          _buildUploadCard('Caution Mutuelle Légalisée'),
          _buildUploadCard('Relevé d\'Identité Bancaire (RIB)'),
          _buildUploadCard('Récépissé de l\'organisation'),

          const SizedBox(height: 25),

          // Documents conditionnels (si montant > 1M FCFA)
          if (widget.montant > 1000000) ...[
            _buildSectionTitle("Documents Supplémentaires (Montant > 1M FCFA)"),
            _buildUploadCard('Engagement et Acte d\'Aval'),
            _buildUploadCard('CNIB de la Personne Aval'),
            const SizedBox(height: 25),
          ],

          // Documents additionnels
          _buildSectionTitle("Documents Additionnels"),
          _buildUploadCard('Statuts de l\'organisation'),
          _buildUploadCard('Procès-verbal d\'assemblée'),
          _buildUploadCard('Justificatif de domicile'),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.noir,
        ),
      ),
    );
  }

  Widget _buildUploadCard(String title) {
    final PlatformFile? fichier = _fichiers[title];
    final bool isUploaded = fichier != null;

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blanc,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUploaded ? Colors.green.shade200 : Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isUploaded ? Icons.check_circle : Icons.cloud_upload_outlined,
            color: isUploaded ? Colors.green : Colors.blue,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Text(
                  isUploaded ? fichier.name : "Aucun fichier sélectionné",
                  style: TextStyle(
                    color: isUploaded ? Colors.green : Colors.grey,
                    fontSize: 12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => _pickDocument(title),
            child: Text(
              isUploaded ? "Modifier" : "Ajouter",
              style: const TextStyle(color: AppColors.bordeaux),
            ),
          ),
        ],
      ),
    );
  }

  String _getActeurLabel() {
    switch (widget.typeActeur) {
      case TypeActeur.individuel:
        return "Individuel";
      case TypeActeur.groupement:
        return "Groupement";
      case TypeActeur.association:
        return "Association";
    }
  }

  String _getDocumentsDescription() {
    switch (widget.typeActeur) {
      case TypeActeur.individuel:
        return "Pièce d'identité recto/verso + 4 photos";
      case TypeActeur.groupement:
      case TypeActeur.association:
        return "Documents légaux et bancaires requis";
    }
  }
}
