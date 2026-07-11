// import 'dart:async';
// import 'package:faarf/mon_app/constantes/icones_user.dart';
// import 'package:faarf/mon_app/services/api_service.dart';
// import 'package:flutter/material.dart';
// import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';

// class ChatMsg {
//   final int id;
//   final String contenu;
//   final bool isMe;
//   final DateTime createdAt;

//   ChatMsg({
//     required this.id,
//     required this.contenu,
//     required this.isMe,
//     required this.createdAt,
//   });

//   factory ChatMsg.fromJson(Map<String, dynamic> j) => ChatMsg(
//     id: j['id'] ?? 0,
//     contenu: j['contenu'] ?? '',
//     isMe: j['expediteur_type'] == 'user',
//     createdAt: DateTime.tryParse(j['created_at'] ?? '') ?? DateTime.now(),
//   );
// }

// class Chat extends StatefulWidget {
//   const Chat({super.key});
//   @override
//   State<Chat> createState() => _ChatState();
// }

// class _ChatState extends State<Chat> {
//   bool _isBotTyping = false;
//   final List<Map<String, String>> _botHistory = [];
//   final _controller = TextEditingController();
//   final _scrollCtrl = ScrollController();

//   List<ChatMsg> _messages = [];
//   int? _conversationId;
//   bool _isLoading = true;
//   bool _isSending = false;
//   bool _apiDisponible = true; // ✅ flag mode hors-ligne
//   String? _erreurMsg;
//   Timer? _pollTimer;

//   final List<Map<String, String>> _suggestions = [
//     {'emoji': '📋', 'texte': 'Quel est le statut de ma demande ?'},
//     {'emoji': '💰', 'texte': 'Quels sont les taux d\'intérêt ?'},
//     {'emoji': '📄', 'texte': 'Quels documents fournir ?'},
//     {'emoji': '📅', 'texte': 'Prendre rendez-vous'},
//     {'emoji': '❓', 'texte': 'Autres questions'},
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _initialiser();
//   }

//   @override
//   void dispose() {
//     _pollTimer?.cancel();
//     _controller.dispose();
//     _scrollCtrl.dispose();
//     super.dispose();
//   }

//   //methode du bot
//   Future<void> _appellerBot(String texte) async {
//     setState(() => _isBotTyping = true);
//     _scrollToBottom();

//     final result = await ApiService.chatAvecBot(
//       message: texte,
//       history: _botHistory.length > 20
//           ? _botHistory.sublist(_botHistory.length - 20)
//           : List.from(_botHistory),
//     );

//     if (!mounted) return;
//     setState(() => _isBotTyping = false);

//     if (result['success'] == true) {
//       _botHistory.add({'role': 'user', 'content': texte});
//       _botHistory.add({'role': 'assistant', 'content': result['response']});
//       _ajouterMessageLocal(result['response'], isMe: false);
//     } else {
//       // Fallback si bot inaccessible
//       _ajouterMessageLocal(_reponseChatbot(texte), isMe: false);
//     }
//   }

//   // ════════════════════════════════════════
//   //  INITIALISATION — avec timeout + fallback
//   // ════════════════════════════════════════
//   Future<void> _initialiser() async {
//     setState(() {
//       _isLoading = true;
//       _erreurMsg = null;
//     });

//     try {
//       final result = await ApiService.ouvrirConversation().timeout(
//         const Duration(seconds: 8),
//       ); // ✅ timeout

//       if (!mounted) return;
//       debugPrint('[Chat] ouvrirConversation: $result');

//       if (result['success'] == true) {
//         setState(() {
//           _conversationId = result['conversation']['id'];
//           _apiDisponible = true;
//         });
//         await _chargerMessages();
//         // ✅ Polling toutes les 8s
//         _pollTimer = Timer.periodic(
//           const Duration(seconds: 8),
//           (_) => _chargerMessages(),
//         );
//       } else {
//         // ✅ API répond mais erreur → mode hors-ligne
//         _activerModeHorsLigne(result['message']);
//       }
//     } catch (e) {
//       // ✅ CORS / timeout / connexion refusée → mode hors-ligne
//       debugPrint('[Chat] ERREUR init: $e');
//       if (!mounted) return;
//       _activerModeHorsLigne(null);
//     }
//   }

//   void _activerModeHorsLigne(String? raison) {
//     setState(() {
//       _isLoading = false;
//       _apiDisponible = false;
//       _erreurMsg = raison;
//     });
//   }

//   // ════════════════════════════════════════
//   //  CHARGEMENT MESSAGES
//   // ════════════════════════════════════════
//   Future<void> _chargerMessages() async {
//     if (_conversationId == null) return;
//     try {
//       final result = await ApiService.getMessages(
//         _conversationId!,
//       ).timeout(const Duration(seconds: 8));
//       if (!mounted) return;
//       if (result['success'] == true) {
//         final msgs = (result['messages'] as List)
//             .map((j) => ChatMsg.fromJson(j))
//             .toList();
//         setState(() {
//           _messages = msgs;
//           _isLoading = false;
//         });
//         _scrollToBottom();
//       } else {
//         setState(() => _isLoading = false);
//       }
//     } catch (e) {
//       debugPrint('[Chat] _chargerMessages erreur: $e');
//       if (!mounted) return;
//       setState(() => _isLoading = false);
//     }
//   }

//   // ════════════════════════════════════════
//   //  ENVOYER MESSAGE
//   // ════════════════════════════════════════

//   Future<void> _envoyerMessage(String texte) async {
//     texte = texte.trim();
//     if (texte.isEmpty) return;
//     _controller.clear();

//     // ✅ "Autres questions" → ne pas répondre en chatbot,
//     //    juste afficher le message et attendre la gestionnaire
//     final bool estAutresQuestions = texte.toLowerCase().contains(
//       'autres questions',
//     );

//     // if (!_apiDisponible || _conversationId == null) {
//     //   _ajouterMessageLocal(texte, isMe: true);
//     //   await Future.delayed(const Duration(milliseconds: 600));
//     //   if (!mounted) return;

//     //   if (estAutresQuestions) {
//     //     // ✅ Inviter à taper librement
//     //     _ajouterMessageLocal(
//     //       '✍️ Décrivez votre question, je la transmets à votre conseiller.',
//     //       isMe: false,
//     //     );
//     //   } else {
//     //     _ajouterMessageLocal(_reponseChatbot(texte), isMe: false);
//     //   }
//     //   return;
//     // }

//     if (!_apiDisponible || _conversationId == null) {
//       _ajouterMessageLocal(texte, isMe: true);

//       if (estAutresQuestions) {
//         await Future.delayed(const Duration(milliseconds: 400));
//         if (!mounted) return;
//         _ajouterMessageLocal(
//           '✍️ Décrivez votre question, je la transmets à votre conseiller.',
//           isMe: false,
//         );
//       } else {
//         // ✅ Appel au bot même en mode hors-ligne Laravel
//         await _appellerBot(texte);
//       }
//       return;
//     }
//     // ajout du bloc
//     // ✅ Questions FAARF → toujours répondre via le bot
//     final motsClesFaarf = [
//       'taux',
//       'intérêt',
//       'crédit',
//       'prêt',
//       'montant',
//       'fcfa',
//       'faarf',
//       'document',
//       'condition',
//       'groupement',
//       'rembours',
//       'dossier',
//       'bénéficier',
//       'obtenir',
//       'éligib',
//     ];
//     final estQuestionFaarf = motsClesFaarf.any(
//       (m) => texte.toLowerCase().contains(m),
//     );
//     if (estQuestionFaarf) {
//       await _appellerBot(texte);
//       return;
//     }

//     setState(() => _isSending = true);
//     _ajouterMessageLocal(texte, isMe: true);

//     try {
//       await ApiService.envoyerMessage(
//         conversationId: _conversationId!,
//         contenu: texte,
//       ).timeout(const Duration(seconds: 10));
//       if (!mounted) return;
//       setState(() => _isSending = false);
//     } catch (e) {
//       if (!mounted) return;
//       setState(() => _isSending = false);
//     }
//   }

//   // ── Ajouter message localement sans attendre l'API ──
//   void _ajouterMessageLocal(String texte, {required bool isMe}) {
//     setState(() {
//       _messages.add(
//         ChatMsg(
//           id: DateTime.now().millisecondsSinceEpoch,
//           contenu: texte,
//           isMe: isMe,
//           createdAt: DateTime.now(),
//         ),
//       );
//     });
//     _scrollToBottom();
//   }

//   // ── Chatbot local quand API indisponible ──
//   String _reponseChatbot(String msg) {
//     final m = msg.toLowerCase();
//     if (m.contains('statut') || m.contains('demande')) {
//       return '📂 Vous pouvez consulter le statut de votre demande dans la section "Mes prêts". '
//           'Un conseiller vous contactera sous 24h ouvrables.';
//     } else if (m.contains('taux') || m.contains('intérêt')) {
//       return '💰 Nos taux démarrent à 2% mensuel selon le montant et la durée. '
//           'Contactez-nous pour un devis personnalisé.';
//     } else if (m.contains('document')) {
//       return '📄 Documents requis :\n• CNI recto/verso\n• Justificatif de revenus\n'
//           '• Justificatif de domicile\nPour montant > 1M FCFA : garanties supplémentaires.';
//     } else if (m.contains('rdv') || m.contains('rendez')) {
//       return '📅 Pour prendre RDV :\n• Appelez le +226 XX XX XX XX\n'
//           '• Ou venez à nos locaux Lun-Ven, 8h-17h.';
//     }
//     return '✅ Merci pour votre message ! Un conseiller FAARF vous répondra '
//         'dans les plus brefs délais. Bonne journée 🙏';
//   }

//   void _scrollToBottom() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (_scrollCtrl.hasClients) {
//         _scrollCtrl.animateTo(
//           _scrollCtrl.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }

//   // ════════════════════════════════════════
//   //  BUILD
//   // ════════════════════════════════════════
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F7FA),
//       appBar: _buildAppBar(),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 // ✅ Bannière mode hors-ligne
//                 if (!_apiDisponible) _buildBanniereHorsLigne(),

//                 // Zone messages
//                 Expanded(
//                   child: _messages.isEmpty
//                       ? _buildEcranVide()
//                       : _buildListeMessages(),
//                 ),

//                 // Suggestions rapides (quand il y a déjà des messages)
//                 if (_messages.isNotEmpty) _buildSuggestionsRapides(),

//                 // Zone saisie
//                 _buildZoneSaisie(),
//               ],
//             ),
//     );
//   }

//   // ════════════════════════════════════════
//   //  WIDGETS
//   // ════════════════════════════════════════

//   AppBar _buildAppBar() {
//     return AppBar(
//       backgroundColor: AppColors.bordeaux,
//       title: Row(
//         children: [
//           Stack(
//             children: [
//               UserIcons.userAvatar(initials: "CS", size: 35),
//               Positioned(
//                 right: 0,
//                 bottom: 0,
//                 child: Container(
//                   width: 10,
//                   height: 10,
//                   decoration: BoxDecoration(
//                     // ✅ Couleur selon disponibilité API
//                     color: _apiDisponible ? Colors.green : Colors.orange,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: AppColors.blanc, width: 1.5),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(width: 12),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 "Conseiller FAARF",
//                 style: TextStyle(
//                   color: AppColors.blanc,
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 _apiDisponible ? "En ligne" : "Hors ligne",
//                 style: const TextStyle(color: AppColors.blanc, fontSize: 11),
//               ),
//             ],
//           ),
//         ],
//       ),
//       actions: [
//         // ✅ Bouton reconnecter si hors-ligne
//         if (!_apiDisponible)
//           IconButton(
//             icon: const Icon(Icons.refresh, color: AppColors.blanc),
//             tooltip: 'Reconnecter',
//             onPressed: _initialiser,
//           ),
//       ],
//     );
//   }

//   Widget _buildBanniereHorsLigne() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       color: Colors.orange.shade50,
//       child: Row(
//         children: [
//           const Icon(Icons.wifi_off, color: Colors.orange, size: 16),
//           const SizedBox(width: 8),
//           const Expanded(
//             child: Text(
//               'Mode hors-ligne — Réponses automatiques actives',
//               style: TextStyle(fontSize: 11, color: Colors.orange),
//             ),
//           ),
//           GestureDetector(
//             onTap: _initialiser,
//             child: const Text(
//               'Reconnecter',
//               style: TextStyle(
//                 fontSize: 11,
//                 color: Colors.orange,
//                 fontWeight: FontWeight.bold,
//                 decoration: TextDecoration.underline,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildEcranVide() {
//     return SingleChildScrollView(
//       controller: _scrollCtrl,
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           const SizedBox(height: 20),
//           Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: AppColors.bordeaux.withOpacity(0.06),
//               borderRadius: BorderRadius.circular(16),
//             ),
//             child: Column(
//               children: [
//                 const Text(
//                   '👋 Bonjour ! Comment puis-je vous aider ?',
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 20),
//                 // ✅ Cards suggestion cliquables
//                 ..._suggestions.map(
//                   (s) => Padding(
//                     padding: const EdgeInsets.only(bottom: 10),
//                     child: Material(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                       child: InkWell(
//                         // ✅ InkWell au lieu de GestureDetector — meilleur sur Web
//                         onTap: () => _envoyerMessage(s['texte']!),
//                         borderRadius: BorderRadius.circular(12),
//                         child: Container(
//                           width: double.infinity,
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 14,
//                           ),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(
//                               color: AppColors.bordeaux.withOpacity(0.25),
//                             ),
//                           ),
//                           child: Row(
//                             children: [
//                               Text(
//                                 s['emoji']!,
//                                 style: const TextStyle(fontSize: 18),
//                               ),
//                               const SizedBox(width: 12),
//                               Expanded(
//                                 child: Text(
//                                   s['texte']!,
//                                   style: const TextStyle(
//                                     fontSize: 13,
//                                     color: AppColors.bordeaux,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ),
//                               Icon(
//                                 Icons.arrow_forward_ios,
//                                 size: 12,
//                                 color: AppColors.bordeaux.withOpacity(0.4),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildListeMessages() {
//     return ListView.builder(
//       controller: _scrollCtrl,
//       padding: const EdgeInsets.all(16),
//       itemCount: _messages.length,
//       itemBuilder: (_, i) => _buildBulle(_messages[i]),
//     );
//   }

//   Widget _buildSuggestionsRapides() {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       child: Row(
//         children: _suggestions
//             .map(
//               (s) => Padding(
//                 padding: const EdgeInsets.only(right: 8),
//                 child: Material(
//                   color: AppColors.bordeaux.withOpacity(0.06),
//                   borderRadius: BorderRadius.circular(20),
//                   child: InkWell(
//                     // ✅ InkWell
//                     onTap: () => _envoyerMessage(s['texte']!),
//                     borderRadius: BorderRadius.circular(20),
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 14,
//                         vertical: 8,
//                       ),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(
//                           color: AppColors.bordeaux.withOpacity(0.3),
//                         ),
//                       ),
//                       child: Text(
//                         '${s['emoji']} ${s['texte']}',
//                         style: const TextStyle(
//                           fontSize: 12,
//                           color: AppColors.bordeaux,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             )
//             .toList(),
//       ),
//     );
//   }

//   Widget _buildBulle(ChatMsg msg) {
//     return Align(
//       alignment: msg.isMe ? Alignment.centerRight : Alignment.centerLeft,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         constraints: BoxConstraints(
//           maxWidth: MediaQuery.of(context).size.width * 0.75,
//         ),
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: msg.isMe ? AppColors.bordeaux : Colors.white,
//           borderRadius: BorderRadius.only(
//             topLeft: const Radius.circular(18),
//             topRight: const Radius.circular(18),
//             bottomLeft: Radius.circular(msg.isMe ? 18 : 4),
//             bottomRight: Radius.circular(msg.isMe ? 4 : 18),
//           ),
//           boxShadow: [
//             BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 4),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               msg.contenu,
//               style: TextStyle(
//                 color: msg.isMe ? AppColors.blanc : AppColors.noir,
//                 fontSize: 14,
//                 height: 1.4,
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               '${msg.createdAt.hour}:${msg.createdAt.minute.toString().padLeft(2, '0')}',
//               style: TextStyle(
//                 fontSize: 10,
//                 color: msg.isMe
//                     ? AppColors.blanc.withOpacity(0.6)
//                     : Colors.grey,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildZoneSaisie() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(
//         color: AppColors.blanc,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, -2),
//           ),
//         ],
//       ),
//       child: SafeArea(
//         child: Row(
//           children: [
//             Expanded(
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 15),
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade100,
//                   borderRadius: BorderRadius.circular(24),
//                 ),
//                 child: TextField(
//                   controller: _controller,
//                   decoration: const InputDecoration(
//                     hintText: "Écrivez votre message...",
//                     border: InputBorder.none,
//                     hintStyle: TextStyle(fontSize: 14),
//                   ),
//                   // ✅ onSubmitted fonctionne bien sur Web
//                   onSubmitted: (v) => _envoyerMessage(v),
//                 ),
//               ),
//             ),
//             const SizedBox(width: 8),
//             // ✅ Material + InkWell pour meilleur comportement Web
//             Material(
//               color: _isSending ? Colors.grey : AppColors.bordeaux,
//               shape: const CircleBorder(),
//               child: InkWell(
//                 onTap: _isSending
//                     ? null
//                     : () => _envoyerMessage(_controller.text),
//                 customBorder: const CircleBorder(),
//                 child: Padding(
//                   padding: const EdgeInsets.all(11),
//                   child: _isSending
//                       ? const SizedBox(
//                           width: 18,
//                           height: 18,
//                           child: CircularProgressIndicator(
//                             color: Colors.white,
//                             strokeWidth: 2,
//                           ),
//                         )
//                       : const Icon(
//                           Icons.send,
//                           color: AppColors.blanc,
//                           size: 18,
//                         ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:faarf/mon_app/constantes/icones_user.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:flutter/material.dart';

class ChatMsg {
  final int id;
  final String contenu;
  final bool isMe;
  final DateTime createdAt;
  final bool isBot;

  ChatMsg({
    required this.id,
    required this.contenu,
    required this.isMe,
    required this.createdAt,
    this.isBot = false,
  });

  factory ChatMsg.fromJson(Map<String, dynamic> j) => ChatMsg(
    id: j['id'] ?? 0,
    contenu: j['contenu'] ?? '',
    isMe: j['expediteur_type'] == 'user',
    createdAt: DateTime.tryParse(j['created_at'] ?? '') ?? DateTime.now(),
  );
}

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  bool _isBotTyping = false;
  final List<Map<String, String>> _botHistory = [];
  final _controller = TextEditingController();
  final _scrollCtrl = ScrollController();

  List<ChatMsg> _messages = [];
  int? _conversationId;
  bool _isLoading = true;
  final bool _isSending = false;
  bool _apiDisponible = true;
  String? _erreurMsg;
  Timer? _pollTimer;

  final List<Map<String, String>> _suggestions = [
    {'emoji': '📋', 'texte': 'Quel est le statut de ma demande ?'},
    {'emoji': '💰', 'texte': 'Quels sont les taux d\'intérêt ?'},
    {'emoji': '📄', 'texte': 'Quels documents fournir ?'},
    {'emoji': '📅', 'texte': 'Prendre rendez-vous'},
    {'emoji': '❓', 'texte': 'Autres questions'},
  ];

  @override
  void initState() {
    super.initState();
    _initialiser();
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _controller.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  // ====================== MÉTHODE BOT (Améliorée) ======================
  Future<void> _appellerBot(String texte) async {
    texte = texte.trim();
    if (texte.isEmpty) return;

    setState(() => _isBotTyping = true);
    _scrollToBottom();

    try {
      final result = await ApiService.chatAvecBot(
        message: texte,
        history: _botHistory.length > 20
            ? _botHistory.sublist(_botHistory.length - 20)
            : List.from(_botHistory),
      );

      if (!mounted) return;

      if (result['success'] == true && result['response'] != null) {
        final botResponse = result['response'].toString();

        // Mise à jour historique comme dans ton index.html
        _botHistory.add({'role': 'user', 'content': texte});
        _botHistory.add({'role': 'assistant', 'content': botResponse});

        _ajouterMessageLocal(botResponse, isMe: false, isBot: true);
      } else {
        _ajouterMessageLocal(
          "⚠️ Je n'ai pas pu obtenir de réponse pour le moment.\n\n"
          "Veuillez réessayer ou contacter le FAARF au 25 31 15 93.",
          isMe: false,
        );
      }
    } catch (e) {
      debugPrint('[ChatBot] Erreur: $e');
      if (!mounted) return;

      _ajouterMessageLocal(
        "⚠️ Une erreur est survenue lors de la connexion au bot.\n\n"
        "Veuillez vérifier votre connexion et réessayer.",
        isMe: false,
      );
    } finally {
      if (mounted) {
        setState(() => _isBotTyping = false);
      }
      _scrollToBottom();
    }
  }

  // ====================== INITIALISATION ======================
  Future<void> _initialiser() async {
    setState(() {
      _isLoading = true;
      _erreurMsg = null;
    });

    try {
      final result = await ApiService.ouvrirConversation().timeout(
        const Duration(seconds: 8),
      );

      if (!mounted) return;

      if (result['success'] == true) {
        setState(() {
          _conversationId = result['conversation']['id'];
          _apiDisponible = true;
        });
        await _chargerMessages();

        _pollTimer = Timer.periodic(
          const Duration(seconds: 8),
          (_) => _chargerMessages(),
        );
      } else {
        _activerModeHorsLigne(result['message']);
      }
    } catch (e) {
      debugPrint('[Chat] ERREUR init: $e');
      if (!mounted) return;
      _activerModeHorsLigne(null);
    }
  }

  void _activerModeHorsLigne(String? raison) {
    setState(() {
      _isLoading = false;
      _apiDisponible = false;
      _erreurMsg = raison;
    });
  }

  // ====================== CHARGEMENT MESSAGES ======================
  Future<void> _chargerMessages() async {
    if (_conversationId == null) return;
    try {
      final result = await ApiService.getMessages(
        _conversationId!,
      ).timeout(const Duration(seconds: 8));

      if (!mounted) return;

      // if (result['success'] == true) {
      //   final msgs = (result['messages'] as List)
      //       .map((j) => ChatMsg.fromJson(j))
      //       .toList();

      //   setState(() {
      //     _messages = msgs;
      //     _isLoading = false;
      //   });
      //   _scrollToBottom();
      // }
      if (result['success'] == true) {
        final msgsLaravel = (result['messages'] as List)
            .map((j) => ChatMsg.fromJson(j))
            .toList();

        setState(() {
          // ✅ Garde les messages bot locaux, fusionne avec Laravel
          final msgsBot = _messages.where((m) => m.isBot).toList();
          final tousLesIds = msgsLaravel.map((m) => m.id).toSet();

          // Messages bot qui ne sont pas déjà dans Laravel
          final botUniques = msgsBot
              .where((m) => !tousLesIds.contains(m.id))
              .toList();

          // Fusion : Laravel + bot, triés par date
          final fusion = [...msgsLaravel, ...botUniques];
          fusion.sort((a, b) => a.createdAt.compareTo(b.createdAt));

          _messages = fusion;
          _isLoading = false;
        });
        _scrollToBottom();
      } else {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      debugPrint('[Chat] _chargerMessages erreur: $e');
      if (!mounted) setState(() => _isLoading = false);
    }
  }

  // ====================== ENVOYER MESSAGE ======================
  Future<void> _envoyerMessage(String texte) async {
    texte = texte.trim();
    if (texte.isEmpty || _isSending) return;

    _controller.clear();

    // Ajouter immédiatement le message de l'utilisateur
    _ajouterMessageLocal(
      texte,
      isMe: true,
      isBot: true,
    ); // ✅ marque aussi le message user du bot

    final bool estAutresQuestions = texte.toLowerCase().contains(
      'autres questions',
    );

    // Mode hors-ligne ou questions FAARF → on passe par le bot
    if (!_apiDisponible || _conversationId == null || estAutresQuestions) {
      if (estAutresQuestions) {
        await Future.delayed(const Duration(milliseconds: 400));
        if (!mounted) return;
        _ajouterMessageLocal(
          '✍️ Décrivez votre question, je la transmets à votre conseiller.',
          isMe: false,
        );
      } else {
        await _appellerBot(texte);
      }
      return;
    }

    // Détection questions FAARF → toujours via le bot
    final motsClesFaarf = [
      'taux',
      'intérêt',
      'crédit',
      'prêt',
      'montant',
      'fcfa',
      'faarf',
      'document',
      'condition',
      'groupement',
      'rembours',
      'dossier',
      'bénéficier',
      'obtenir',
      'éligib',
      'comment obtenir',
    ];

    final estQuestionFaarf = motsClesFaarf.any(
      (m) => texte.toLowerCase().contains(m),
    );

    if (estQuestionFaarf) {
      await _appellerBot(texte);
      return;
    }

    // Envoi classique au conseiller (Laravel)
    // setState(() => _isSending = true);

    // try {
    //   await ApiService.envoyerMessage(
    //     conversationId: _conversationId!,
    //     contenu: texte,
    //   ).timeout(const Duration(seconds: 10));
    // } catch (e) {
    //   debugPrint('[Chat] Erreur envoi Laravel: $e');
    // } finally {
    //   if (mounted) setState(() => _isSending = false);
    // }
    // ✅ Tous les messages passent par le bot FAARF par défaut
    await _appellerBot(texte);

    // Envoi aussi au conseiller Laravel en arrière-plan (sans bloquer)
    if (_conversationId != null) {
      ApiService.envoyerMessage(
        conversationId: _conversationId!,
        contenu: texte,
      ).catchError((e) {
        debugPrint('[Chat] Erreur Laravel: $e');
        return <String, dynamic>{}; // ✅ retourne le bon type
      });
    }
  }

  // ====================== AJOUT MESSAGE LOCAL ======================
  // void _ajouterMessageLocal(String texte, {required bool isMe}) {
  //   setState(() {
  //     _messages.add(
  //       ChatMsg(
  //         id: DateTime.now().millisecondsSinceEpoch,
  //         contenu: texte,
  //         isMe: isMe,
  //         createdAt: DateTime.now(),
  //       ),
  //     );
  //   });
  //   _scrollToBottom();
  // }

  void _ajouterMessageLocal(
    String texte, {
    required bool isMe,
    bool isBot = false,
  }) {
    setState(() {
      _messages.add(
        ChatMsg(
          id: DateTime.now().millisecondsSinceEpoch,
          contenu: texte,
          isMe: isMe,
          createdAt: DateTime.now(),
          isBot: isBot, // ✅ marque si c'est un message bot
        ),
      );
    });
    _scrollToBottom();
  }

  // ====================== FALLBACK CHATBOT LOCAL ======================
  String _reponseChatbot(String msg) {
    final m = msg.toLowerCase();
    if (m.contains('statut') || m.contains('demande')) {
      return '📂 Vous pouvez consulter le statut de votre demande dans la section "Mes prêts". Un conseiller vous contactera sous 24h ouvrables.';
    } else if (m.contains('taux') || m.contains('intérêt')) {
      return '💰 Nos taux démarrent à 2% mensuel selon le montant et la durée. Contactez-nous pour un devis personnalisé.';
    } else if (m.contains('document')) {
      return '📄 Documents requis :\n• CNI recto/verso\n• Justificatif de revenus\n• Justificatif de domicile';
    } else if (m.contains('rdv') || m.contains('rendez')) {
      return '📅 Pour prendre RDV :\n• Appelez le +226 XX XX XX XX\n• Ou venez à nos locaux Lun-Ven, 8h-17h.';
    }
    return '✅ Merci pour votre message ! Un conseiller FAARF vous répondra dans les plus brefs délais.';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // ====================== BUILD ======================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: _buildAppBar(),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                if (!_apiDisponible) _buildBanniereHorsLigne(),
                Expanded(
                  child: _messages.isEmpty
                      ? _buildEcranVide()
                      : _buildListeMessages(),
                ),
                if (_messages.isNotEmpty) _buildSuggestionsRapides(),
                _buildZoneSaisie(),
              ],
            ),
    );
  }

  // ====================== WIDGETS ======================
  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.bordeaux,
      title: Row(
        children: [
          Stack(
            children: [
              UserIcons.userAvatar(initials: "CS", size: 35),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: _apiDisponible ? Colors.green : Colors.orange,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.blanc, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Conseiller FAARF",
                style: TextStyle(
                  color: AppColors.blanc,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                _apiDisponible ? "En ligne" : "Hors ligne",
                style: const TextStyle(color: AppColors.blanc, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
      actions: [
        if (!_apiDisponible)
          IconButton(
            icon: const Icon(Icons.refresh, color: AppColors.blanc),
            onPressed: _initialiser,
          ),
      ],
    );
  }

  Widget _buildBanniereHorsLigne() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.orange.shade50,
      child: const Row(
        children: [
          Icon(Icons.wifi_off, color: Colors.orange, size: 16),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Mode hors-ligne — Réponses automatiques actives',
              style: TextStyle(fontSize: 11, color: Colors.orange),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEcranVide() {
    return SingleChildScrollView(
      controller: _scrollCtrl,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.bordeaux.withOpacity(0.06),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Text(
                  '👋 Bonjour ! Comment puis-je vous aider ?',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ..._suggestions.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: () => _envoyerMessage(s['texte']!),
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.bordeaux.withOpacity(0.25),
                            ),
                          ),
                          child: Row(
                            children: [
                              Text(
                                s['emoji']!,
                                style: const TextStyle(fontSize: 18),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  s['texte']!,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.bordeaux,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.arrow_forward_ios,
                                size: 12,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListeMessages() {
    return ListView.builder(
      controller: _scrollCtrl,
      padding: const EdgeInsets.all(16),
      itemCount: _messages.length + (_isBotTyping ? 1 : 0),
      itemBuilder: (context, index) {
        if (_isBotTyping && index == _messages.length) {
          return _buildTypingIndicator();
        }
        return _buildBulle(_messages[index]);
      },
    );
  }

  // Indicateur "Bot est en train d'écrire" (comme dans ton HTML)
  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12, left: 12),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFF1a6b3c),
              child: Text('🌿', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 6,
                    height: 6,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  SizedBox(width: 4),
                  SizedBox(
                    width: 6,
                    height: 6,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  SizedBox(width: 4),
                  SizedBox(
                    width: 6,
                    height: 6,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBulle(ChatMsg msg) {
    return Align(
      alignment: msg.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!msg.isMe) ...[
            const CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFF1a6b3c),
              child: Text('🌿', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: msg.isMe ? AppColors.bordeaux : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(msg.isMe ? 18 : 4),
                  bottomRight: Radius.circular(msg.isMe ? 4 : 18),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    msg.contenu,
                    style: TextStyle(
                      color: msg.isMe ? AppColors.blanc : AppColors.noir,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${msg.createdAt.hour}:${msg.createdAt.minute.toString().padLeft(2, '0')}',
                    style: TextStyle(
                      fontSize: 10,
                      color: msg.isMe
                          ? AppColors.blanc.withOpacity(0.7)
                          : Colors.grey,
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

  Widget _buildSuggestionsRapides() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: _suggestions
            .map(
              (s) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Material(
                  color: AppColors.bordeaux.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    onTap: () => _envoyerMessage(s['texte']!),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.bordeaux.withOpacity(0.3),
                        ),
                      ),
                      child: Text(
                        '${s['emoji']} ${s['texte']}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.bordeaux,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildZoneSaisie() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.blanc,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: "Posez votre question ici…",
                    border: InputBorder.none,
                    hintStyle: TextStyle(fontSize: 14),
                  ),
                  onSubmitted: (v) => _envoyerMessage(v),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Material(
              color: _isSending ? Colors.grey : AppColors.bordeaux,
              shape: const CircleBorder(),
              child: InkWell(
                onTap: _isSending
                    ? null
                    : () => _envoyerMessage(_controller.text),
                customBorder: const CircleBorder(),
                child: Padding(
                  padding: const EdgeInsets.all(11),
                  child: _isSending
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(
                          Icons.send,
                          color: AppColors.blanc,
                          size: 18,
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
