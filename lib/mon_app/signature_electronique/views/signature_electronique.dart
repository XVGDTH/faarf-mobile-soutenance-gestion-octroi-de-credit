import 'dart:convert';
import 'dart:ui' as ui;

import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:faarf/mon_app/finaliser_demande/views/finaliser_demande.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:flutter/material.dart';

class SignatureContrat extends StatefulWidget {
  final int demandeId; // ← AJOUTE
  const SignatureContrat({super.key, required this.demandeId});

  @override
  State<SignatureContrat> createState() => _SignatureContratState();
}

class _SignatureContratState extends State<SignatureContrat> {
  final List<Offset?> _points = [];
  bool _hasSigned = false;
  bool _isAgreed = false;

  Future<String> _convertSignatureToBase64() async {
    // Capture la signature en image
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final painter = SignaturePainter(points: _points);
    painter.paint(canvas, const Size(300, 250));
    final picture = recorder.endRecording();
    final img = await picture.toImage(300, 250);
    final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
    final base64Str = base64Encode(bytes!.buffer.asUint8List());
    return 'data:image/png;base64,$base64Str';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        title: const Text(
          "Signature du contrat",
          style: TextStyle(color: AppColors.blanc),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER INFO ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.blue,
              child: const Column(
                children: [
                  Text(
                    "Étape finale : Signature électronique",
                    style: TextStyle(
                      color: AppColors.blanc,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Veuillez signer dans le cadre ci-dessous pour valider votre demande de prêt.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.blanc, fontSize: 13),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // --- ZONE DE RÉCAPITULATIF LÉGAL ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppColors.blanc,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.description_outlined, color: Colors.blue),
                        SizedBox(width: 10),
                        Text(
                          "Contrat de Prêt n°88291",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const Divider(height: 25),
                    _buildLegalText(
                      "En signant ce document, je reconnais avoir pris connaissance des conditions générales de vente et m'engage à rembourser les sommes dues selon l'échéancier établi.",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // --- ZONE DE SIGNATURE (Style DocuSign) ---
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                "SIGNER ICI",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.blanc,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: _hasSigned ? Colors.blue : Colors.grey.shade300,
                    width: 2,
                  ),
                ),
                child: GestureDetector(
                  onPanUpdate: (details) {
                    setState(() {
                      RenderBox renderBox =
                          context.findRenderObject() as RenderBox;
                      _points.add(
                        renderBox.globalToLocal(details.globalPosition),
                      );
                      _hasSigned = true;
                    });
                  },
                  onPanEnd: (details) => _points.add(null),
                  child: CustomPaint(
                    painter: SignaturePainter(points: _points),
                    size: Size.infinite,
                  ),
                ),
              ),
            ),

            // Bouton pour effacer
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 25, top: 10),
                child: TextButton.icon(
                  onPressed: () => setState(() {
                    _points.clear();
                    _hasSigned = false;
                  }),
                  icon: const Icon(
                    Icons.refresh,
                    size: 18,
                    color: AppColors.bordeaux,
                  ),
                  label: const Text(
                    "Effacer la signature",
                    style: TextStyle(color: AppColors.bordeaux),
                  ),
                ),
              ),
            ),

            // --- CASE À COCHER ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: CheckboxListTile(
                value: _isAgreed,
                onChanged: (val) => setState(() => _isAgreed = val!),
                title: const Text(
                  "Je certifie l'exactitude des informations fournies et j'accepte la signature électronique du contrat.",
                  style: TextStyle(fontSize: 12),
                ),
                activeColor: AppColors.bordeaux,
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),

            const SizedBox(height: 30),

            // --- BOUTON DE VALIDATION ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  // onPressed: (_hasSigned && _isAgreed)
                  //     ? () {
                  //         Navigator.push(
                  //           context,
                  //           MaterialPageRoute(
                  //             builder: (context) => const FinaliserDemande(),
                  //           ),
                  //         );
                  //       }
                  //     : null,
                  onPressed: (_hasSigned && _isAgreed)
                      ? () async {
                          // Convertir les points en base64
                          final signatureBase64 =
                              await _convertSignatureToBase64();

                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (_) => const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );

                          try {
                            final result = await ApiService.signerContrat(
                              demandeId: widget.demandeId,
                              signatureBase64: signatureBase64,
                            );

                            if (!mounted) return;
                            Navigator.of(context).pop();

                            if (result['success'] == true) {
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //     builder: (context) =>
                              //         const FinaliserDemande(),
                              //   ),
                              // );

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => FinaliserDemande(
                                    demandeId: widget.demandeId,
                                  ),
                                ),
                              );
                            }
                          } catch (e) {
                            if (!mounted) return;
                            Navigator.of(context).pop();
                          }
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bordeaux,
                    disabledBackgroundColor: Colors.grey.shade300,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    "Signer et Envoyer",
                    style: TextStyle(
                      color: AppColors.blanc,
                      fontSize: 16,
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
    );
  }

  Widget _buildLegalText(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 12, color: Colors.grey, height: 1.5),
      textAlign: TextAlign.justify,
    );
  }
}

// Peintre personnalisé pour dessiner la signature
class SignaturePainter extends CustomPainter {
  final List<Offset?> points;
  SignaturePainter({required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.black
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3.0;

    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != null && points[i + 1] != null) {
        canvas.drawLine(points[i]!, points[i + 1]!, paint);
      }
    }
  }

  @override
  bool shouldRepaint(SignaturePainter oldDelegate) =>
      oldDelegate.points != points;
}
