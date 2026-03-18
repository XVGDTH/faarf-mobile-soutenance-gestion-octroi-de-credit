import 'dart:math' as math;
import 'package:faarf/mon_app/login/views/login.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ════════════════════════════════════════════
//  PALETTE GLOBALE
// ════════════════════════════════════════════
class AppColors {
  AppColors._();
  static const Color bordeaux = Color(0xFF7A0000);
  static const Color bordeauxDark = Color(0xFF4A0000);
  static const Color jaune = Color(0xFFFFD700);
  static const Color jauneVif = Color(0xFFFFCC00);
  static const Color orange = Color(0xFFE55A00);
  static const Color noir = Color(0xFF0D0D0D);
  static const Color noirChaud = Color(0xFF1C0A00);
  static const Color blanc = Color(0xFFFFFFFF);
}

// ════════════════════════════════════════════
//  INSCRIPTION — STATEFUL WIDGET
// ════════════════════════════════════════════
class Inscription extends StatefulWidget {
  const Inscription({super.key});

  @override
  State<Inscription> createState() => _InscriptionState();
}

class _InscriptionState extends State<Inscription>
    with TickerProviderStateMixin {
  // ── Contrôleurs ──
  // ⚠️ _nomCtrl.text sera transmis comme "username" à Login
  final _nomCtrl = TextEditingController();
  final _prenomCtrl = TextEditingController();
  final _telephoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  // ── Focus ──
  final _nomFocus = FocusNode();
  final _prenomFocus = FocusNode();
  final _telephoneFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmFocus = FocusNode();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  final _formKey = GlobalKey<FormState>();

  // ── Animations ──
  late final AnimationController _arcCtrl;
  late final AnimationController _btnCtrl;
  late final Animation<double> _btnScale;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    _arcCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _btnCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _btnScale = Tween<double>(
      begin: 1.0,
      end: 0.96,
    ).animate(CurvedAnimation(parent: _btnCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _nomCtrl.dispose();
    _prenomCtrl.dispose();
    _telephoneCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    _nomFocus.dispose();
    _prenomFocus.dispose();
    _telephoneFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    _arcCtrl.dispose();
    _btnCtrl.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────
  //  LOGIQUE D'INSCRIPTION
  //  1. Valide le formulaire
  //  2. Affiche SnackBar de succès
  //  3. Redirige vers Login en pré-remplissant
  //     username (= nom) et password
  //
  // ─────────────────────────────────────────

  // void _handleInscription() async {
  //   FocusScope.of(context).unfocus();
  //   if (!_formKey.currentState!.validate()) return;

  //   final String username = _nomCtrl.text.trim();
  //   final String password = _passwordCtrl.text;

  //   // ✅ Sauvegarde persistante
  //   await AuthService.saveUser(username: username, password: password);

  //   // ── SnackBar de succès (ton code existant) ──
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       backgroundColor: Colors.transparent,
  //       elevation: 0,
  //       duration: const Duration(milliseconds: 1600),
  //       content: Container(
  //         padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
  //         decoration: BoxDecoration(
  //           gradient: const LinearGradient(
  //             colors: [Color(0xFF3A0000), AppColors.noirChaud],
  //             begin: Alignment.topLeft,
  //             end: Alignment.bottomRight,
  //           ),
  //           borderRadius: BorderRadius.circular(12),
  //           border: Border.all(
  //             color: AppColors.jaune.withOpacity(0.45),
  //             width: 1.2,
  //           ),
  //           boxShadow: [
  //             BoxShadow(
  //               color: AppColors.jaune.withOpacity(0.18),
  //               blurRadius: 14,
  //             ),
  //           ],
  //         ),
  //         child: Row(
  //           children: [
  //             Container(
  //               padding: const EdgeInsets.all(6),
  //               decoration: BoxDecoration(
  //                 color: AppColors.jaune.withOpacity(0.15),
  //                 shape: BoxShape.circle,
  //               ),
  //               child: const Icon(
  //                 Icons.check_circle_rounded,
  //                 color: AppColors.jaune,
  //                 size: 20,
  //               ),
  //             ),
  //             const SizedBox(width: 12),
  //             Expanded(
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 mainAxisSize: MainAxisSize.min,
  //                 children: [
  //                   const Text(
  //                     'Compte créé avec succès !',
  //                     style: TextStyle(
  //                       color: AppColors.jaune,
  //                       fontWeight: FontWeight.w800,
  //                       fontSize: 13.5,
  //                     ),
  //                   ),
  //                   Text(
  //                     'Redirection vers la connexion...',
  //                     style: TextStyle(
  //                       color: AppColors.blanc.withOpacity(0.60),
  //                       fontSize: 11.5,
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );

  //   Future.delayed(const Duration(milliseconds: 1800), () {
  //     if (!mounted) return;
  //     Navigator.of(context).pushReplacement(
  //       PageRouteBuilder(
  //         pageBuilder: (_, animation, __) =>
  //             Login(prefillUsername: username, prefillPassword: password),
  //         transitionsBuilder: (_, animation, __, child) => FadeTransition(
  //           opacity: CurvedAnimation(parent: animation, curve: Curves.easeIn),
  //           child: child,
  //         ),
  //         transitionDuration: const Duration(milliseconds: 500),
  //       ),
  //     );
  //   });
  // }

  void _handleInscription() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    // Afficher un loader
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final result = await ApiService.register(
        nom: _nomCtrl.text.trim(),
        prenom: _prenomCtrl.text.trim(),
        telephone: _telephoneCtrl.text.trim(),
        password: _passwordCtrl.text,
        passwordConfirmation: _confirmCtrl.text,
      );

      if (!mounted) return;
      Navigator.of(context).pop(); // Ferme le loader

      if (result['success'] == true) {
        // ✅ Succès
        _showSuccessSnackBar();
        Future.delayed(const Duration(milliseconds: 1800), () {
          if (!mounted) return;
          Navigator.of(context).pushReplacement(
            PageRouteBuilder(
              pageBuilder: (_, animation, __) => Login(
                prefillUsername: _nomCtrl.text.trim(),
                prefillPassword: _passwordCtrl.text,
              ),
              transitionsBuilder: (_, animation, __, child) => FadeTransition(
                opacity: CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeIn,
                ),
                child: child,
              ),
              transitionDuration: const Duration(milliseconds: 500),
            ),
          );
        });
      } else {
        // ❌ Erreur (ex: nom déjà pris)
        final errors = result['errors'];
        String message = result['message'] ?? 'Une erreur est survenue.';
        if (errors != null && errors['nom'] != null) {
          message = 'Ce nom est déjà utilisé. Choisissez-en un autre.';
        }
        _showErrorSnackBar(message);
      }
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context).pop();
      _showErrorSnackBar('Impossible de contacter le serveur.');
    }
  }

  void _showSuccessSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        duration: const Duration(milliseconds: 1600),
        content: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF3A0000), AppColors.noirChaud],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.jaune.withOpacity(0.45)),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.jaune,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Compte créé avec succès !',
                      style: TextStyle(
                        color: AppColors.jaune,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Redirection vers la connexion...',
                      style: TextStyle(
                        color: AppColors.blanc.withOpacity(0.60),
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        content: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF3A0000), AppColors.noirChaud],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.orange.withOpacity(0.55)),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.error_outline_rounded,
                color: AppColors.orange,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(color: AppColors.blanc.withOpacity(0.80)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Redirection vers Login après 1.8 s ──
  // pushReplacement : l'user ne peut pas revenir en arrière
  // On passe username + password pour pré-remplir Login
  //   Future.delayed(const Duration(milliseconds: 1800), () {
  //     if (!mounted) return;
  //     Navigator.of(context).pushReplacement(
  //       PageRouteBuilder(
  //         pageBuilder: (_, animation, __) =>
  //             Login(prefillUsername: username, prefillPassword: password),
  //         transitionsBuilder: (_, animation, __, child) {
  //           return FadeTransition(
  //             opacity: CurvedAnimation(parent: animation, curve: Curves.easeIn),
  //             child: child,
  //           );
  //         },
  //         transitionDuration: const Duration(milliseconds: 500),
  //       ),
  //     );
  //   });
  // }

  // ─────────────────────────────────────────
  //  BUILD
  // ─────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    final sh = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF1A1A1A),
                  Color(0xFF0F0800),
                  Color(0xFF141414),
                ],
                stops: [0.0, 0.50, 1.0],
              ),
            ),
          ),
          Positioned(
            top: -sw * 0.18,
            right: -sw * 0.18,
            child: AnimatedBuilder(
              animation: _arcCtrl,
              builder: (_, __) => CustomPaint(
                size: Size(sw * 0.72, sw * 0.72),
                painter: _CornerArcPainter(progress: _arcCtrl.value),
              ),
            ),
          ),
          Positioned(
            bottom: -sw * 0.18,
            left: -sw * 0.18,
            child: AnimatedBuilder(
              animation: _arcCtrl,
              builder: (_, __) => CustomPaint(
                size: Size(sw * 0.60, sw * 0.60),
                painter: _CornerArcPainter(
                  progress: (_arcCtrl.value + 0.5) % 1.0,
                ),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: sw * 0.07,
                vertical: sh * 0.025,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBackButton(sw),
                    SizedBox(height: sh * 0.025),
                    _buildTitle(sw),
                    SizedBox(height: sh * 0.032),
                    _buildFormBox(sw, sh),
                    SizedBox(height: sh * 0.030),
                    _buildLoginLink(sw),
                    SizedBox(height: sh * 0.020),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackButton(double sw) {
    return GestureDetector(
      onTap: () => Navigator.of(context).maybePop(),
      child: Container(
        width: sw * 0.10,
        height: sw * 0.10,
        decoration: BoxDecoration(
          color: AppColors.noirChaud.withOpacity(0.60),
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.jaune.withOpacity(0.35),
            width: 1.2,
          ),
        ),
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: AppColors.jaune,
          size: sw * 0.042,
        ),
      ),
    );
  }

  Widget _buildTitle(double sw) {
    return Center(
      child: Column(
        children: [
          Text(
            'INSCRIPTION',
            style: TextStyle(
              color: AppColors.jaune,
              fontSize: sw * 0.072,
              fontWeight: FontWeight.w900,
              letterSpacing: 4.0,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: sw * 0.08,
                height: 1.5,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.transparent, AppColors.bordeaux],
                  ),
                ),
              ),
              Container(
                width: sw * 0.18,
                height: 2.5,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.bordeaux,
                      AppColors.jaune,
                      AppColors.orange,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(2),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.jaune.withOpacity(0.50),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
              Container(
                width: sw * 0.08,
                height: 1.5,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.bordeaux, Colors.transparent],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // ── Badge info : nom = identifiant ──
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.bordeaux.withOpacity(0.20),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppColors.jaune.withOpacity(0.25),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  color: AppColors.jaune.withOpacity(0.70),
                  size: sw * 0.036,
                ),
                const SizedBox(width: 6),
                Text(
                  'Votre nom sera votre identifiant de connexion',
                  style: TextStyle(
                    color: AppColors.blanc.withOpacity(0.60),
                    fontSize: sw * 0.028,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormBox(double sw, double sh) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: sw * 0.068,
        vertical: sh * 0.032,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E).withOpacity(0.92),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: AppColors.jaune.withOpacity(0.18),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.bordeaux.withOpacity(0.25),
            blurRadius: 28,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.55),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Nom = identifiant ──
          _buildLabel('Nom :', sw),
          _buildTextField(
            controller: _nomCtrl,
            focusNode: _nomFocus,
            nextFocus: _prenomFocus,
            hintText: 'Votre nom (identifiant de connexion)',
            prefixIcon: Icons.person_outline_rounded,
            sw: sw,
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Champ requis' : null,
          ),
          SizedBox(height: sh * 0.022),

          // ── Prénom ──
          _buildLabel('Prénom :', sw),
          _buildTextField(
            controller: _prenomCtrl,
            focusNode: _prenomFocus,
            nextFocus: _telephoneFocus,
            hintText: 'Votre prénom',
            prefixIcon: Icons.person_2_outlined,
            sw: sw,
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Champ requis' : null,
          ),
          SizedBox(height: sh * 0.022),

          // ── Téléphone ──
          _buildLabel('Téléphone :', sw),
          _buildTextField(
            controller: _telephoneCtrl,
            focusNode: _telephoneFocus,
            nextFocus: _passwordFocus,
            hintText: '+226 XX XX XX XX',
            prefixIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            sw: sw,
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Champ requis' : null,
          ),
          SizedBox(height: sh * 0.022),

          // ── Mot de passe ──
          _buildLabel('Mot de passe :', sw),
          _buildTextField(
            controller: _passwordCtrl,
            focusNode: _passwordFocus,
            nextFocus: _confirmFocus,
            hintText: '••••••••',
            prefixIcon: Icons.lock_outline_rounded,
            obscure: _obscurePassword,
            toggleObscure: () =>
                setState(() => _obscurePassword = !_obscurePassword),
            sw: sw,
            validator: (v) =>
                (v == null || v.length < 6) ? 'Minimum 6 caractères' : null,
          ),
          SizedBox(height: sh * 0.022),

          // ── Confirmer mot de passe ──
          _buildLabel('Confirmer le mot de passe :', sw),
          _buildTextField(
            controller: _confirmCtrl,
            focusNode: _confirmFocus,
            hintText: '••••••••',
            prefixIcon: Icons.lock_person_outlined,
            obscure: _obscureConfirm,
            toggleObscure: () =>
                setState(() => _obscureConfirm = !_obscureConfirm),
            textInputAction: TextInputAction.done,
            sw: sw,
            validator: (v) => (v != _passwordCtrl.text)
                ? 'Les mots de passe ne correspondent pas'
                : null,
          ),
          SizedBox(height: sh * 0.035),

          _buildSubmitButton(sw, sh),
        ],
      ),
    );
  }

  Widget _buildLabel(String text, double sw) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.blanc.withOpacity(0.80),
          fontSize: sw * 0.038,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    required String hintText,
    required IconData prefixIcon,
    required double sw,
    bool obscure = false,
    VoidCallback? toggleObscure,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction textInputAction = TextInputAction.next,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      obscureText: obscure,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      style: TextStyle(color: AppColors.blanc, fontSize: sw * 0.040),
      validator: validator,
      onFieldSubmitted: (_) {
        if (nextFocus != null) {
          FocusScope.of(context).requestFocus(nextFocus);
        } else {
          FocusScope.of(context).unfocus();
        }
      },
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color: AppColors.blanc.withOpacity(0.28),
          fontSize: sw * 0.036,
        ),
        filled: true,
        fillColor: const Color(0xFF0D0D0D),
        contentPadding: EdgeInsets.symmetric(
          vertical: sw * 0.038,
          horizontal: sw * 0.04,
        ),
        prefixIcon: Icon(
          prefixIcon,
          color: AppColors.jaune.withOpacity(0.70),
          size: sw * 0.050,
        ),
        suffixIcon: toggleObscure != null
            ? GestureDetector(
                onTap: toggleObscure,
                child: Icon(
                  obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: AppColors.jaune.withOpacity(0.55),
                  size: sw * 0.048,
                ),
              )
            : null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: AppColors.jaune.withOpacity(0.55),
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.jaune, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: AppColors.orange.withOpacity(0.80),
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.orange, width: 2.0),
        ),
        errorStyle: TextStyle(color: AppColors.orange, fontSize: sw * 0.030),
      ),
    );
  }

  Widget _buildSubmitButton(double sw, double sh) {
    return GestureDetector(
      onTapDown: (_) => _btnCtrl.forward(),
      onTapUp: (_) {
        _btnCtrl.reverse();
        _handleInscription();
      },
      onTapCancel: () => _btnCtrl.reverse(),
      child: ScaleTransition(
        scale: _btnScale,
        child: Container(
          width: double.infinity,
          height: sh * 0.065,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.jauneVif, AppColors.jaune, AppColors.orange],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: AppColors.jaune.withOpacity(0.45),
                blurRadius: 20,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: AppColors.orange.withOpacity(0.25),
                blurRadius: 30,
                spreadRadius: -2,
              ),
            ],
          ),
          child: Center(
            child: Text(
              "S'inscrire",
              style: TextStyle(
                color: AppColors.noir,
                fontSize: sw * 0.048,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.8,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginLink(double sw) {
    return Center(
      child: GestureDetector(
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const Login())),
        child: RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: sw * 0.038,
              color: AppColors.blanc.withOpacity(0.55),
            ),
            children: [
              const TextSpan(text: 'Déjà un compte ? '),
              TextSpan(
                text: 'Se connecter',
                style: TextStyle(
                  color: AppColors.jaune,
                  fontWeight: FontWeight.w700,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.jaune.withOpacity(0.60),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════
//  CUSTOM PAINTER
// ════════════════════════════════════════════
class _CornerArcPainter extends CustomPainter {
  final double progress;
  const _CornerArcPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    for (int i = 0; i < 3; i++) {
      final r = size.width * (0.30 + i * 0.12);
      final startAngle = progress * math.pi * 2 + i * 0.6;
      const sweep = math.pi * 0.65;
      final rect = Rect.fromCircle(center: Offset(cx, cy), radius: r);
      final opacity = [0.55, 0.35, 0.18][i];
      final width = [3.5, 2.0, 1.2][i];

      canvas.drawArc(
        rect,
        startAngle,
        sweep,
        false,
        Paint()
          ..color = AppColors.jaune.withOpacity(opacity * 0.45)
          ..style = PaintingStyle.stroke
          ..strokeWidth = width + 10
          ..strokeCap = StrokeCap.round
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
      );
      canvas.drawArc(
        rect,
        startAngle,
        sweep,
        false,
        Paint()
          ..shader = SweepGradient(
            startAngle: startAngle,
            endAngle: startAngle + sweep,
            colors: [
              Colors.transparent,
              AppColors.jaune.withOpacity(opacity),
              AppColors.orange.withOpacity(opacity * 0.70),
              Colors.transparent,
            ],
            stops: const [0.0, 0.3, 0.7, 1.0],
          ).createShader(rect)
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_CornerArcPainter old) => old.progress != progress;
}
