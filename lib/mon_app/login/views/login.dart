import 'dart:math' as math;
import 'package:faarf/mon_app/forgot%20password/views/forgot_password.dart';
import 'package:faarf/mon_app/home/view/home.dart';

import 'package:faarf/mon_app/inscription/views/inscription.dart';
import 'package:faarf/mon_app/services/api_service.dart';
import 'package:faarf/mon_app/services/auth_service.dart';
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
//  LOGIN — STATEFUL WIDGET
//
//  Paramètres optionnels [prefillUsername] et
//  [prefillPassword] : transmis depuis Inscription
//  pour pré-remplir les champs automatiquement.
// ════════════════════════════════════════════
class Login extends StatefulWidget {
  /// Nom d'utilisateur pré-rempli (= nom saisi à l'inscription)
  final String? prefillUsername;

  /// Mot de passe pré-rempli (= mot de passe saisi à l'inscription)
  final String? prefillPassword;

  const Login({super.key, this.prefillUsername, this.prefillPassword});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> with TickerProviderStateMixin {
  // ── Contrôleurs ──
  late final TextEditingController _usernameCtrl;
  late final TextEditingController _passwordCtrl;

  // ── Focus ──
  final _usernameFocus = FocusNode();
  final _passwordFocus = FocusNode();

  bool _obscurePassword = true;
  bool _usernameFocused = false;
  bool _passwordFocused = false;

  final _formKey = GlobalKey<FormState>();

  // ── Animations ──
  late final AnimationController _arcCtrl;
  late final AnimationController _glowCtrl;
  late final Animation<double> _glow;
  late final AnimationController _scanCtrl;
  late final Animation<double> _scan;
  late final AnimationController _btn1Ctrl;
  late final Animation<double> _btn1Scale;
  late final AnimationController _btn2Ctrl;
  late final Animation<double> _btn2Scale;
  late final AnimationController _bgCtrl;
  late final Animation<double> _bg;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    // ── Pré-remplissage depuis l'inscription ──
    _usernameCtrl = TextEditingController(text: widget.prefillUsername ?? '');
    _passwordCtrl = TextEditingController(text: widget.prefillPassword ?? '');

    if (widget.prefillUsername == null) {
      _loadSavedCredentials();
    }

    _arcCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _glowCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _glow = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _glowCtrl, curve: Curves.easeInOut));

    _scanCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat();
    _scan = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _scanCtrl, curve: Curves.linear));

    _btn1Ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _btn1Scale = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _btn1Ctrl, curve: Curves.easeInOut));
    _btn2Ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _btn2Scale = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _btn2Ctrl, curve: Curves.easeInOut));

    _bgCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
    _bg = Tween<double>(begin: 0.0, end: 1.0).animate(_bgCtrl);

    _usernameFocus.addListener(
      () => setState(() => _usernameFocused = _usernameFocus.hasFocus),
    );
    _passwordFocus.addListener(
      () => setState(() => _passwordFocused = _passwordFocus.hasFocus),
    );
  }

  Future<void> _loadSavedCredentials() async {
    final username = await AuthService.getUsername();
    if (username != null && mounted) {
      setState(() {
        _usernameCtrl.text = username;
      });
    }
  }

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    _usernameFocus.dispose();
    _passwordFocus.dispose();
    _arcCtrl.dispose();
    _glowCtrl.dispose();
    _scanCtrl.dispose();
    _btn1Ctrl.dispose();
    _btn2Ctrl.dispose();
    _bgCtrl.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────
  //  LOGIQUE DE CONNEXION
  //
  //  • Les données venant de prefill (inscription)
  //    sont la "source de vérité" temporaire.
  //  • Si username ET password correspondent
  //    → redirect Home
  //  • Sinon → SnackBar d'erreur
  //
  //  ⚠️ TODO: Remplacer la comparaison locale
  //     par votre appel API d'authentification.
  // ─────────────────────────────────────────

  // void _handleLogin() async {
  //   FocusScope.of(context).unfocus();
  //   if (!_formKey.currentState!.validate()) return;

  //   final String enteredUsername = _usernameCtrl.text.trim();
  //   final String enteredPassword = _passwordCtrl.text;

  //   // ✅ Vérification contre le stockage persistant
  //   final bool isValid = await AuthService.verifyCredentials(
  //     username: enteredUsername,
  //     password: enteredPassword,
  //   );

  //   if (isValid) {
  //     _showSuccessSnackBar();
  //     Future.delayed(const Duration(milliseconds: 1200), () {
  //       if (!mounted) return;
  //       Navigator.of(context).pushAndRemoveUntil(
  //         PageRouteBuilder(
  //           pageBuilder: (_, animation, __) => const Home(),
  //           transitionsBuilder: (_, animation, __, child) => FadeTransition(
  //             opacity: CurvedAnimation(parent: animation, curve: Curves.easeIn),
  //             child: child,
  //           ),
  //           transitionDuration: const Duration(milliseconds: 600),
  //         ),
  //         (route) => false,
  //       );
  //     });
  //   } else {
  //     // Détecter lequel est incorrect
  //     final storedUsername = await AuthService.getUsername();
  //     final bool usernameExists = enteredUsername == storedUsername;
  //     _showErrorSnackBar(
  //       enteredUsername,
  //       enteredPassword,
  //       usernameExists: usernameExists,
  //     );
  //   }
  // }

  void _handleLogin() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final result = await ApiService.login(
        nom: _usernameCtrl.text.trim(),
        password: _passwordCtrl.text,
      );

      if (!mounted) return;
      Navigator.of(context).pop(); // Ferme loader

      if (result['success'] == true) {
        _showSuccessSnackBar();
        Future.delayed(const Duration(milliseconds: 1200), () {
          if (!mounted) return;
          Navigator.of(context).pushAndRemoveUntil(
            PageRouteBuilder(
              pageBuilder: (_, animation, __) => const Home(),
              transitionsBuilder: (_, animation, __, child) => FadeTransition(
                opacity: CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeIn,
                ),
                child: child,
              ),
              transitionDuration: const Duration(milliseconds: 600),
            ),
            (route) => false,
          );
        });
      } else {
        final bool usernameExists = result['error'] == 'wrong_password';
        _showErrorSnackBar(
          _usernameCtrl.text.trim(),
          _passwordCtrl.text,
          usernameExists: usernameExists,
        );
      }
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context).pop();
      _showErrorSnackBar('', '', usernameExists: false);
    }
  }

  // ── SnackBar succès ──
  void _showSuccessSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        duration: const Duration(milliseconds: 1100),
        content: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1A3A00), Color(0xFF0F2200)],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.greenAccent.withOpacity(0.40),
              width: 1.2,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.greenAccent.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.verified_rounded,
                  color: Colors.greenAccent,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Connexion réussie !',
                      style: TextStyle(
                        color: Colors.greenAccent,
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                      ),
                    ),
                    Text(
                      'Bienvenue sur FAARF',
                      style: TextStyle(
                        color: AppColors.blanc.withOpacity(0.55),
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

  void _showErrorSnackBar(
    String username,
    String password, {
    bool usernameExists = false,
  }) {
    final String message = usernameExists
        ? 'Mot de passe incorrect. Veuillez réessayer.'
        : 'Identifiant introuvable. Vérifiez votre nom.';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        duration: const Duration(seconds: 3),
        content: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF3A0000), Color(0xFF1C0A00)],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.orange.withOpacity(0.55),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.orange.withOpacity(0.18),
                blurRadius: 14,
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.orange.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.error_outline_rounded,
                  color: AppColors.orange,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Identifiants incorrects',
                      style: TextStyle(
                        color: AppColors.orange,
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                      ),
                    ),
                    Text(
                      message,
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

  // ─────────────────────────────────────────
  //  BUILD PRINCIPAL
  // ─────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    final sh = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      resizeToAvoidBottomInset: true,
      body: AnimatedBuilder(
        animation: _bg,
        builder: (_, child) => Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.lerp(
                const Alignment(-0.5, -0.5),
                const Alignment(0.3, 0.3),
                _bg.value,
              )!,
              radius: 1.5,
              colors: const [
                Color(0xFF2A0800),
                Color(0xFF160500),
                Color(0xFF0F0F0F),
                Color(0xFF111111),
              ],
              stops: const [0.0, 0.30, 0.65, 1.0],
            ),
          ),
          child: child,
        ),
        child: Stack(
          children: [
            Positioned(
              top: -sw * 0.20,
              right: -sw * 0.20,
              child: AnimatedBuilder(
                animation: _arcCtrl,
                builder: (_, __) => CustomPaint(
                  size: Size(sw * 0.80, sw * 0.80),
                  painter: _CornerArcPainter(progress: _arcCtrl.value),
                ),
              ),
            ),
            Positioned(
              bottom: -sw * 0.20,
              left: -sw * 0.20,
              child: AnimatedBuilder(
                animation: _arcCtrl,
                builder: (_, __) => CustomPaint(
                  size: Size(sw * 0.65, sw * 0.65),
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
                  vertical: sh * 0.030,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: sh * 0.040),
                      _buildTitle(sw),
                      SizedBox(height: sh * 0.045),
                      _buildFormBox(sw, sh),
                      SizedBox(height: sh * 0.028),
                      _buildForgotPassword(sw),
                      SizedBox(height: sh * 0.018),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  TITRE
  // ─────────────────────────────────────────
  Widget _buildTitle(double sw) {
    return Column(
      children: [
        Container(
          width: sw * 0.16,
          height: sw * 0.16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const RadialGradient(
              colors: [Color(0xFF9B0000), AppColors.bordeauxDark],
            ),
            border: Border.all(
              color: AppColors.jaune.withOpacity(0.50),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.jaune.withOpacity(0.25),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Icon(
            Icons.lock_open_rounded,
            color: AppColors.jaune,
            size: sw * 0.072,
          ),
        ),
        SizedBox(height: sw * 0.042),
        Text(
          'CONNEXION',
          style: TextStyle(
            color: AppColors.jaune,
            fontSize: sw * 0.072,
            fontWeight: FontWeight.w900,
            letterSpacing: 4.5,
          ),
        ),
        const SizedBox(height: 8),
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
              width: sw * 0.20,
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
                    color: AppColors.jaune.withOpacity(0.55),
                    blurRadius: 10,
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
      ],
    );
  }

  // ─────────────────────────────────────────
  //  BOÎTE FORMULAIRE
  // ─────────────────────────────────────────
  Widget _buildFormBox(double sw, double sh) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: sw * 0.068,
        vertical: sh * 0.035,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A).withOpacity(0.94),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.jaune.withOpacity(0.15),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.bordeaux.withOpacity(0.22),
            blurRadius: 30,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.60),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabel("Nom d'utilisateur :", sw),
          _buildAnimatedField(
            controller: _usernameCtrl,
            focusNode: _usernameFocus,
            nextFocus: _passwordFocus,
            isFocused: _usernameFocused,
            hintText: "Votre nom (identifiant)",
            prefixIcon: Icons.person_outline_rounded,
            sw: sw,
            sh: sh,
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Champ requis' : null,
          ),
          SizedBox(height: sh * 0.030),

          _buildLabel("Mot de passe :", sw),
          _buildAnimatedField(
            controller: _passwordCtrl,
            focusNode: _passwordFocus,
            isFocused: _passwordFocused,
            hintText: "••••••••",
            prefixIcon: Icons.lock_outline_rounded,
            obscure: _obscurePassword,
            toggleObscure: () =>
                setState(() => _obscurePassword = !_obscurePassword),
            textInputAction: TextInputAction.done,
            sw: sw,
            sh: sh,
            validator: (v) => (v == null || v.isEmpty) ? 'Champ requis' : null,
          ),
          SizedBox(height: sh * 0.040),

          _buildPrimaryButton(sw, sh),
          SizedBox(height: sh * 0.018),
          _buildSecondaryButton(sw, sh),
        ],
      ),
    );
  }

  Widget _buildLabel(String text, double sw) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.blanc.withOpacity(0.82),
          fontSize: sw * 0.040,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  CHAMP ANIMÉ (halo + scan)
  // ─────────────────────────────────────────
  Widget _buildAnimatedField({
    required TextEditingController controller,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    required bool isFocused,
    required String hintText,
    required IconData prefixIcon,
    required double sw,
    required double sh,
    bool obscure = false,
    VoidCallback? toggleObscure,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction textInputAction = TextInputAction.next,
    String? Function(String?)? validator,
  }) {
    return AnimatedBuilder(
      animation: Listenable.merge([_glow, _scan]),
      builder: (_, __) {
        final glowVal = isFocused ? _glow.value : 0.0;
        final scanVal = isFocused ? _scan.value : -1.0;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            if (isFocused)
              Positioned(
                left: -4,
                right: -4,
                top: -4,
                bottom: -4,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.jaune.withOpacity(
                          0.18 + 0.18 * glowVal,
                        ),
                        blurRadius: 14 + 10 * glowVal,
                        spreadRadius: 2,
                      ),
                      BoxShadow(
                        color: AppColors.orange.withOpacity(
                          0.10 + 0.10 * glowVal,
                        ),
                        blurRadius: 28 + 12 * glowVal,
                        spreadRadius: -2,
                      ),
                    ],
                  ),
                ),
              ),
            TextFormField(
              controller: controller,
              focusNode: focusNode,
              obscureText: obscure,
              keyboardType: keyboardType,
              textInputAction: textInputAction,
              style: TextStyle(color: AppColors.blanc, fontSize: sw * 0.042),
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
                  fontSize: sw * 0.040,
                ),
                filled: true,
                fillColor: const Color(0xFF0A0A0A),
                contentPadding: EdgeInsets.symmetric(
                  vertical: sh * 0.020,
                  horizontal: sw * 0.04,
                ),
                prefixIcon: Icon(
                  prefixIcon,
                  color: isFocused
                      ? AppColors.jaune
                      : AppColors.jaune.withOpacity(0.50),
                  size: sw * 0.052,
                ),
                suffixIcon: toggleObscure != null
                    ? GestureDetector(
                        onTap: toggleObscure,
                        child: Icon(
                          obscure
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: isFocused
                              ? AppColors.jaune.withOpacity(0.80)
                              : AppColors.jaune.withOpacity(0.45),
                          size: sw * 0.050,
                        ),
                      )
                    : null,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppColors.jaune.withOpacity(0.45),
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppColors.jaune.withOpacity(0.60 + 0.40 * glowVal),
                    width: 2.2,
                  ),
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
                  borderSide: const BorderSide(
                    color: AppColors.orange,
                    width: 2.0,
                  ),
                ),
                errorStyle: TextStyle(
                  color: AppColors.orange,
                  fontSize: sw * 0.030,
                ),
              ),
            ),
            if (isFocused && scanVal >= 0)
              Positioned(
                left: 6,
                right: 6,
                top: _lerpDouble(4, sh * 0.068 - 4, scanVal),
                child: Container(
                  height: 1.5,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        AppColors.jaune.withOpacity(0.55),
                        AppColors.jauneVif.withOpacity(0.85),
                        AppColors.jaune.withOpacity(0.55),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.25, 0.50, 0.75, 1.0],
                    ),
                    borderRadius: BorderRadius.circular(1),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.jaune.withOpacity(0.50),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  // ─────────────────────────────────────────
  //  BOUTON SE CONNECTER
  // ─────────────────────────────────────────
  Widget _buildPrimaryButton(double sw, double sh) {
    return GestureDetector(
      onTapDown: (_) => _btn1Ctrl.forward(),
      onTapUp: (_) {
        _btn1Ctrl.reverse();
        _handleLogin(); // ← logique centralisée
      },
      onTapCancel: () => _btn1Ctrl.reverse(),
      child: ScaleTransition(
        scale: _btn1Scale,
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
                color: AppColors.jaune.withOpacity(0.50),
                blurRadius: 20,
                spreadRadius: 1,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: AppColors.orange.withOpacity(0.28),
                blurRadius: 32,
                spreadRadius: -3,
              ),
            ],
          ),
          child: Center(
            child: Text(
              'Se connecter',
              style: TextStyle(
                color: AppColors.noir,
                fontSize: sw * 0.048,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  BOUTON S'INSCRIRE
  // ─────────────────────────────────────────
  Widget _buildSecondaryButton(double sw, double sh) {
    return GestureDetector(
      onTapDown: (_) => _btn2Ctrl.forward(),
      onTapUp: (_) {
        _btn2Ctrl.reverse();
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const Inscription()));
      },
      onTapCancel: () => _btn2Ctrl.reverse(),
      child: ScaleTransition(
        scale: _btn2Scale,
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
                blurRadius: 18,
                spreadRadius: 1,
                offset: const Offset(0, 4),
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
                letterSpacing: 1.5,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  MOT DE PASSE OUBLIÉ
  // ─────────────────────────────────────────
  Widget _buildForgotPassword(double sw) {
    return Center(
      child: GestureDetector(
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const ForgotPassword())),
        child: RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: sw * 0.038,
              color: AppColors.blanc.withOpacity(0.50),
            ),
            children: [
              const TextSpan(text: 'Mot de passe oublié ? '),
              TextSpan(
                text: 'Cliquez ici',
                style: TextStyle(
                  color: AppColors.orange,
                  fontWeight: FontWeight.w700,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.orange.withOpacity(0.60),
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
//  HELPER
// ════════════════════════════════════════════
double _lerpDouble(double a, double b, double t) => a + (b - a) * t;

// ════════════════════════════════════════════
//  CUSTOM PAINTER — ARCS DÉCORATIFS DE COIN
// ════════════════════════════════════════════
class _CornerArcPainter extends CustomPainter {
  final double progress;
  const _CornerArcPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    for (int i = 0; i < 4; i++) {
      final r = size.width * (0.22 + i * 0.14);
      final startAngle = progress * math.pi * 2 + i * 0.55;
      final sweep = math.pi * (0.55 + i * 0.05);
      final rect = Rect.fromCircle(center: Offset(cx, cy), radius: r);
      final opacity = [0.65, 0.45, 0.28, 0.14][i];
      final width = [4.0, 2.8, 1.8, 1.0][i];

      canvas.drawArc(
        rect,
        startAngle,
        sweep,
        false,
        Paint()
          ..color = AppColors.jaune.withOpacity(opacity * 0.40)
          ..style = PaintingStyle.stroke
          ..strokeWidth = width + 12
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
              AppColors.orange.withOpacity(opacity * 0.75),
              Colors.transparent,
            ],
            stops: const [0.0, 0.30, 0.70, 1.0],
          ).createShader(rect)
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..strokeCap = StrokeCap.round,
      );
    }

    final tipAngle = progress * math.pi * 2 + math.pi * 0.55;
    final tipR = size.width * 0.22;
    final tipX = cx + tipR * math.cos(tipAngle);
    final tipY = cy + tipR * math.sin(tipAngle);

    canvas.drawCircle(
      Offset(tipX, tipY),
      5,
      Paint()
        ..color = AppColors.blanc.withOpacity(0.85)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    canvas.drawCircle(
      Offset(tipX, tipY),
      2.2,
      Paint()..color = AppColors.blanc,
    );
  }

  @override
  bool shouldRepaint(_CornerArcPainter old) => old.progress != progress;
}
