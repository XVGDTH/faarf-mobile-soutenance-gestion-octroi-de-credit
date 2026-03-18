import 'dart:convert';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // ══════════════════════════════════════════
  //  CONFIG — Change l'IP si besoin
  //  • Émulateur Android : 10.0.2.2
  //  • Appareil physique  : IP de ton PC (ex: 192.168.1.X)
  //  • iOS Simulator      : 127.0.0.1
  // ══════════════════════════════════════════

  // static const String baseUrl = 'http://10.0.2.2:8000/api';
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // ── Sauvegarde du token ──
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  static Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('user_data');
  }

  // ══════════════════════════════════════════
  //  Helper : ajouter un fichier selon la plateforme
  //  ✅ Web  → bytes    ✅ Mobile → path
  // ══════════════════════════════════════════
  static Future<void> _ajouterFichier(
    http.MultipartRequest request,
    String champ,
    PlatformFile fichier,
  ) async {
    if (fichier.bytes != null) {
      // ✅ Web : utilise les bytes
      request.files.add(
        http.MultipartFile.fromBytes(
          champ,
          fichier.bytes!,
          filename: fichier.name,
        ),
      );
    } else if (fichier.path != null) {
      // ✅ Mobile : utilise le path
      request.files.add(
        await http.MultipartFile.fromPath(
          champ,
          fichier.path!,
          filename: fichier.name,
        ),
      );
    }
  }

  /// Récapitulatif complet : demande + documents + KYC + signature
  static Future<Map<String, dynamic>> getRecapitulatif(int demandeId) async {
    final headers = await _authHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/prets/$demandeId'),
      headers: headers,
    );
    return jsonDecode(response.body);
  }

  // ── Sauvegarde des infos utilisateur ──
  static Future<void> saveUser(Map<String, dynamic> user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_data', jsonEncode(user));
  }

  static Future<Map<String, dynamic>?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('user_data');
    if (data == null) return null;
    return jsonDecode(data);
  }

  // ════════════════════════════════════════
  //  CHAT — App Mobile
  // ════════════════════════════════════════

  /// GET /api/conversations
  static Future<Map<String, dynamic>> getMesConversations() async {
    final response = await http.get(
      Uri.parse('$baseUrl/conversations'),
      headers: await _authHeaders(),
    );
    return jsonDecode(response.body);
  }

  /// POST /api/conversations
  static Future<Map<String, dynamic>> ouvrirConversation({
    String? sujet,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/conversations'),
      headers: await _authHeaders(),
      body: jsonEncode({'sujet': sujet ?? 'Conversation avec conseiller'}),
    );
    return jsonDecode(response.body);
  }

  /// GET /api/conversations/{id}/messages
  static Future<Map<String, dynamic>> getMessages(int conversationId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/conversations/$conversationId/messages'),
      headers: await _authHeaders(),
    );
    return jsonDecode(response.body);
  }
  // Ajouter dans la section CRÉDIT de api_service.dart
  // ══════════════════════════════════════════
  //  CRÉDIT CLIENT
  // ══════════════════════════════════════════

  /// GET /api/mon-credit
  static Future<Map<String, dynamic>> getMonCredit() async {
    try {
      final headers = await _authHeaders();
      final response = await http.get(
        Uri.parse('$baseUrl/mon-credit'),
        headers: headers,
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': e.toString(), 'credit': null};
    }
  }

  /// POST /api/conversations/{id}/messages
  static Future<Map<String, dynamic>> envoyerMessage({
    required int conversationId,
    required String contenu,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/conversations/$conversationId/messages'),
      headers: await _authHeaders(),
      body: jsonEncode({'contenu': contenu}),
    );
    return jsonDecode(response.body);
  }

  /// GET /api/conversations/non-lus
  static Future<int> getNombreMessagesNonLus() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/conversations/non-lus'),
        headers: await _authHeaders(),
      );
      final data = jsonDecode(response.body);
      return data['non_lus'] ?? 0;
    } catch (_) {
      return 0;
    }
  }

  // ── Headers avec token ──
  static Future<Map<String, String>> _authHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  static const Map<String, String> _publicHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // ══════════════════════════════════════════
  //  AUTH
  // ══════════════════════════════════════════

  /// INSCRIPTION
  static Future<Map<String, dynamic>> register({
    required String nom,
    required String prenom,
    required String telephone,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: _publicHeaders,
      body: jsonEncode({
        'nom': nom,
        'prenom': prenom,
        'telephone': telephone,
        'password': password,
        'password_confirmation': passwordConfirmation,
      }),
    );
    return jsonDecode(response.body);
  }

  /// CONNEXION
  static Future<Map<String, dynamic>> login({
    required String nom,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: _publicHeaders,
      body: jsonEncode({'nom': nom, 'password': password}),
    );
    final data = jsonDecode(response.body);

    // Sauvegarde automatique du token et user
    if (data['success'] == true) {
      await saveToken(data['token']);
      await saveUser(data['user']);
    }
    return data;
  }

  /// DÉCONNEXION
  static Future<Map<String, dynamic>> logout() async {
    final headers = await _authHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/logout'),
      headers: headers,
    );
    await removeToken();
    return jsonDecode(response.body);
  }

  // ══════════════════════════════════════════
  //  DEMANDE DE PRÊT
  // ══════════════════════════════════════════

  /// ÉTAPE 1 — Initier la demande
  // static Future<Map<String, dynamic>> initierDemande({
  //   required double montant,
  //   required int duree,
  //   required String typeActeur,
  //   required double fraisDossier,
  //   required double assurance,
  //   required double interet,
  //   required double montantTotal,
  //   required double mensualite,
  // }) async {
  //   final headers = await _authHeaders();
  //   final response = await http.post(
  //     Uri.parse('$baseUrl/prets/initier'),
  //     headers: headers,
  //     body: jsonEncode({'montant': montant, 'duree': duree}),
  //   );
  //   return jsonDecode(response.body);
  // }

  static Future<Map<String, dynamic>> initierDemande({
    required double montant,
    required int duree,
    required String typeActeur,
    required double fraisDossier,
    required double assurance,
    required double interet,
    required double montantTotal,
    required double mensualite,
  }) async {
    final headers = await _authHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/prets/initier'),
      headers: headers,
      body: jsonEncode({
        'montant': montant,
        'duree': duree,
        'type_acteur': typeActeur,
        'frais_dossier': fraisDossier,
        'assurance': assurance,
        'interet': interet,
        'montant_total': montantTotal,
        'mensualite': mensualite,
      }),
    );
    return jsonDecode(response.body);
  }

  /// ÉTAPE 2 — Upload documents (compatible Web + Mobile)
  // static Future<Map<String, dynamic>> uploadDocumentsWeb({
  //   required int demandeId,
  //   required PlatformFile pieceIdentite,
  //   required PlatformFile justificatifDomicile,
  //   required PlatformFile rib,
  //   required PlatformFile bulletinSalaire,
  // }) async {
  //   final token = await getToken();
  //   final request = http.MultipartRequest(
  //     'POST',
  //     Uri.parse('$baseUrl/prets/$demandeId/documents'),
  //   );

  //   request.headers['Authorization'] = 'Bearer $token';
  //   request.headers['Accept'] = 'application/json';

  //   // ✅ Sur Web : utiliser bytes au lieu de path
  //   request.files.add(
  //     http.MultipartFile.fromBytes(
  //       'piece_identite',
  //       pieceIdentite.bytes!,
  //       filename: pieceIdentite.name,
  //     ),
  //   );
  //   request.files.add(
  //     http.MultipartFile.fromBytes(
  //       'justificatif_domicile',
  //       justificatifDomicile.bytes!,
  //       filename: justificatifDomicile.name,
  //     ),
  //   );
  //   request.files.add(
  //     http.MultipartFile.fromBytes('rib', rib.bytes!, filename: rib.name),
  //   );
  //   request.files.add(
  //     http.MultipartFile.fromBytes(
  //       'bulletin_salaire',
  //       bulletinSalaire.bytes!,
  //       filename: bulletinSalaire.name,
  //     ),
  //   );

  //   final streamedResponse = await request.send();
  //   final response = await http.Response.fromStream(streamedResponse);
  //   return jsonDecode(response.body);
  // }

  // ══════════════════════════════════════════
  //  ÉTAPE 2A — Upload Individuel
  // ══════════════════════════════════════════
  /// The above code snippet appears to be a Dart function signature for uploading individual documents.
  /// The function is named `uploadDocumentsIndividuel` and it is expected to return a `Future` that
  /// resolves to a `Map` with keys of type `String` and values of type `dynamic`. The function likely
  /// takes some parameters (which are currently represented by the placeholder `r`), but the actual
  /// implementation details are missing.
  ///
  // ══════════════════════════════════════════
  //  UPLOAD INDIVIDUEL
  //  POST /api/prets/{id}/documents/individuel
  // ══════════════════════════════════════════
  static Future<Map<String, dynamic>> uploadDocumentsIndividuel({
    required int demandeId,
    required PlatformFile pieceIdentiteRecto,
    required PlatformFile pieceIdentiteVerso,
    required PlatformFile photo1,
    required PlatformFile photo2,
    required PlatformFile photo3,
    required PlatformFile photo4,
  }) async {
    final token = await getToken();
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/prets/$demandeId/documents/individuel'),
    );

    request.headers['Authorization'] = 'Bearer $token';
    request.headers['Accept'] = 'application/json';

    // ✅ Utilise le helper — fonctionne sur Web ET Mobile
    await _ajouterFichier(request, 'piece_identite_recto', pieceIdentiteRecto);
    await _ajouterFichier(request, 'piece_identite_verso', pieceIdentiteVerso);
    await _ajouterFichier(request, 'photo1', photo1);
    await _ajouterFichier(request, 'photo2', photo2);
    await _ajouterFichier(request, 'photo3', photo3);
    await _ajouterFichier(request, 'photo4', photo4);

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    return jsonDecode(response.body);
  }

  // ══════════════════════════════════════════
  //  ÉTAPE 2B — Upload Groupement/Association
  // ══════════════════════════════════════════
  // ══════════════════════════════════════════
  //  UPLOAD GROUPEMENT / ASSOCIATION
  //  POST /api/prets/{id}/documents/groupement
  // ══════════════════════════════════════════
  static Future<Map<String, dynamic>> uploadDocumentsGroupement({
    required int demandeId,
    required PlatformFile cautionMutuelle,
    required PlatformFile rib,
    required PlatformFile recepisse,
    required Map<String, PlatformFile?> docsOptionnels,
    required String typeActeur,
  }) async {
    final token = await getToken();
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/prets/$demandeId/documents/groupement'),
    );

    request.headers['Authorization'] = 'Bearer $token';
    request.headers['Accept'] = 'application/json';
    request.fields['type_acteur'] = typeActeur;

    // Documents obligatoires
    await _ajouterFichier(request, 'caution_mutuelle', cautionMutuelle);
    await _ajouterFichier(request, 'rib', rib);
    await _ajouterFichier(request, 'recepisse', recepisse);

    // Documents optionnels — mapping des clés Flutter → clés PHP
    final mappingCles = {
      'engagement': 'engagement',
      'cnibAval': 'cnib_aval', // ✅ camelCase Flutter → snake_case PHP
      'statuts': 'statuts',
      'procesVerbal': 'proces_verbal', // ✅ camelCase Flutter → snake_case PHP
      'justificatif': 'justificatif',
    };

    for (final entry in mappingCles.entries) {
      final fichier = docsOptionnels[entry.key];
      if (fichier != null) {
        await _ajouterFichier(request, entry.value, fichier);
      }
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    return jsonDecode(response.body);
  }

  /// ÉTAPE 3 — KYC compatible Web + Mobile
  static Future<Map<String, dynamic>> soumettreKycWeb({
    required int demandeId,
    required PlatformFile photoIdentite,
    required PlatformFile photoSelfie,
  }) async {
    final token = await getToken();
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/prets/$demandeId/kyc'),
    );

    request.headers['Authorization'] = 'Bearer $token';
    request.headers['Accept'] = 'application/json';

    request.files.add(
      http.MultipartFile.fromBytes(
        'photo_identite',
        photoIdentite.bytes!,
        filename: photoIdentite.name,
      ),
    );
    request.files.add(
      http.MultipartFile.fromBytes(
        'photo_selfie',
        photoSelfie.bytes!,
        filename: photoSelfie.name,
      ),
    );

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    return jsonDecode(response.body);
  }

  /// ÉTAPE 4 — Signer le contrat
  static Future<Map<String, dynamic>> signerContrat({
    required int demandeId,
    required String signatureBase64,
  }) async {
    final headers = await _authHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/prets/$demandeId/signer'),
      headers: headers,
      body: jsonEncode({
        'signature_base64': signatureBase64,
        'conditions_acceptees': true,
      }),
    );
    return jsonDecode(response.body);
  }

  /// Historique des demandes
  static Future<Map<String, dynamic>> getMesDemandes() async {
    final headers = await _authHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/prets'),
      headers: headers,
    );
    return jsonDecode(response.body);
  }

  // ══════════════════════════════════════════
  //  NOTIFICATIONS
  // ══════════════════════════════════════════

  static Future<Map<String, dynamic>> getNotifications() async {
    final headers = await _authHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/notifications'),
      headers: headers,
    );
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> marquerNotificationLue(int id) async {
    final headers = await _authHeaders();
    final response = await http.put(
      Uri.parse('$baseUrl/notifications/$id/lire'),
      headers: headers,
    );
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> toutLire() async {
    final headers = await _authHeaders();
    final response = await http.put(
      Uri.parse('$baseUrl/notifications/tout-lire'),
      headers: headers,
    );
    return jsonDecode(response.body);
  }

  // ══════════════════════════════════════════
  //  PROFIL
  // ══════════════════════════════════════════

  static Future<Map<String, dynamic>> getProfil() async {
    final headers = await _authHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/profil'),
      headers: headers,
    );
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> changerMotDePasse({
    required String ancienPassword,
    required String nouveauPassword,
    required String nouveauPasswordConfirmation,
  }) async {
    final headers = await _authHeaders();
    final response = await http.put(
      Uri.parse('$baseUrl/profil/mot-de-passe'),
      headers: headers,
      body: jsonEncode({
        'ancien_password': ancienPassword,
        'nouveau_password': nouveauPassword,
        'nouveau_password_confirmation': nouveauPasswordConfirmation,
      }),
    );
    return jsonDecode(response.body);
  }

  // ══════════════════════════════════════════
  //  SUIVI DOSSIER
  // ══════════════════════════════════════════

  static Future<Map<String, dynamic>> getSuiviDossier() async {
    final headers = await _authHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/prets/suivi'),
      headers: headers,
    );
    return jsonDecode(response.body);
  }
}
