// import 'dart:math' as math;
// import 'dart:ui';
// import 'package:faarf/mon_app/inscription/views/inscription.dart';
// import 'package:faarf/mon_app/login/views/login.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// // ════════════════════════════════════════════
// //  COULEURS DU LOGO
// // ════════════════════════════════════════════
// class AppColors {
//   static const Color bordeaux = Color(0xFF7A0000);
//   static const Color bordeauxDark = Color(0xFF4A0000);
//   static const Color jaune = Color(0xFFFFD700);
//   static const Color jauneVif = Color(0xFFFFCC00);
//   static const Color orange = Color(0xFFE55A00);
//   static const Color noir = Color(0xFF0D0D0D);
//   static const Color noirChaud = Color(0xFF1C0A00);
//   static const Color blanc = Color(0xFFFFFFFF);
// }

// // ════════════════════════════════════════════
// //  ACCEUIL — PLEIN ÉCRAN
// // ════════════════════════════════════════════
// class Acceuil extends StatefulWidget {
//   const Acceuil({super.key});

//   @override
//   State<Acceuil> createState() => _AcceuilState();
// }

// class _AcceuilState extends State<Acceuil> with TickerProviderStateMixin {
//   late AnimationController _borderCtrl;
//   late AnimationController _btnCtrl;
//   late AnimationController _shimmerCtrl;
//   late Animation<double> _btnScale;
//   late Animation<double> _shimmer;

//   @override
//   void initState() {
//     super.initState();

//     // Mode plein écran immersif
//     SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

//     // Ligne continue — boucle infinie 4 secondes
//     _borderCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 4),
//     )..repeat();

//     // Bouton press scale
//     _btnCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 130),
//     );
//     _btnScale = Tween<double>(
//       begin: 1.0,
//       end: 0.96,
//     ).animate(CurvedAnimation(parent: _btnCtrl, curve: Curves.easeInOut));

//     // Shimmer arrière-plan
//     _shimmerCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 6),
//     )..repeat(reverse: true);
//     _shimmer = Tween<double>(begin: 0.0, end: 1.0).animate(_shimmerCtrl);
//   }

//   @override
//   void dispose() {
//     _borderCtrl.dispose();
//     _btnCtrl.dispose();
//     _shimmerCtrl.dispose();
//     SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
//     super.dispose();
//   }

//   // ─────────────────────────────────────────
//   //  BUILD PRINCIPAL
//   // ─────────────────────────────────────────
//   @override
//   Widget build(BuildContext context) {
//     final sw = MediaQuery.of(context).size.width;
//     final sh = MediaQuery.of(context).size.height;

//     return Scaffold(
//       backgroundColor: AppColors.noir,
//       body: AnimatedBuilder(
//         animation: _shimmer,
//         builder: (_, child) => Container(
//           width: sw,
//           height: sh,
//           decoration: BoxDecoration(
//             gradient: RadialGradient(
//               center: Alignment.lerp(
//                 const Alignment(-0.4, -0.6),
//                 const Alignment(0.4, 0.2),
//                 _shimmer.value,
//               )!,
//               radius: 1.6,
//               colors: const [
//                 Color(0xFF5A0000),
//                 Color(0xFF2A0800),
//                 Color(0xFF0D0D0D),
//                 Color(0xFF1C0500),
//               ],
//               stops: const [0.0, 0.35, 0.70, 1.0],
//             ),
//           ),
//           child: child,
//         ),
//         child: Column(
//           children: [
//             // ── Zone logo 62% ──
//             Expanded(flex: 62, child: _buildLogoSection()),
//             // ── Zone boutons 38% ──
//             Expanded(flex: 38, child: _buildBottomSection()),
//           ],
//         ),
//       ),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  SECTION LOGO — remplit tout l'espace
//   // ─────────────────────────────────────────
//   Widget _buildLogoSection() {
//     return LayoutBuilder(
//       builder: (ctx, box) {
//         final w = box.maxWidth;
//         final h = box.maxHeight;

//         return Stack(
//           fit: StackFit.expand,
//           children: [
//             // ── Rayons décoratifs inspirés du logo ──
//             CustomPaint(size: Size(w, h), painter: _RaysPainter()),

//             // ── Logo — occupe tout l'espace disponible ──
//             Padding(
//               padding: EdgeInsets.fromLTRB(
//                 w * 0.06,
//                 h * 0.06,
//                 w * 0.06,
//                 h * 0.08,
//               ),
//               child: Image.asset('assets/images/logo.jpg', fit: BoxFit.contain),
//             ),

//             // ── Vague de transition en bas ──
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: CustomPaint(
//                 size: Size(w, h * 0.22),
//                 painter: _WavePainter(),
//               ),
//             ),

//             // ── Ligne continue animée sur le contour ──
//             AnimatedBuilder(
//               animation: _borderCtrl,
//               builder: (_, __) => CustomPaint(
//                 size: Size(w, h),
//                 painter: _ContinuousLinePainter(progress: _borderCtrl.value),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   // ─────────────────────────────────────────
//   //  SECTION BAS
//   // ─────────────────────────────────────────
//   Widget _buildBottomSection() {
//     return LayoutBuilder(
//       builder: (ctx, box) {
//         final w = box.maxWidth;
//         final h = box.maxHeight;

//         return Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [Color(0xFF0D0D0D), Color(0xFF1C0500), Color(0xFF0D0D0D)],
//             ),
//           ),
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: w * 0.1),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // Ligne décorative
//                 _buildDecorativeLine(w),
//                 SizedBox(height: h * 0.04),

//                 // Sous-titre
//                 Text(
//                   'Sign in to be inspired by the works of designers\nor to inspire others with your design',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     color: AppColors.blanc.withOpacity(0.55),
//                     fontSize: w * 0.042,
//                     height: 1.6,
//                     letterSpacing: 0.3,
//                   ),
//                 ),
//                 SizedBox(height: h * 0.08),

//                 // Bouton CREATE ACCOUNT
//                 _buildAnimatedButton(
//                   label: 'Creer un compte',
//                   width: w * 0.82,
//                   height: h * 0.17,
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => Inscription()),
//                     );
//                   },
//                 ),
//                 SizedBox(height: h * 0.05),

//                 // LOG IN
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => Login()),
//                     );
//                   },
//                   child: Text(
//                     'Se connecter',
//                     style: TextStyle(
//                       color: AppColors.jaune.withOpacity(0.85),
//                       fontSize: w * 0.045,
//                       fontWeight: FontWeight.w600,
//                       letterSpacing: 2.5,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   // ─────────────────────────────────────────
//   //  LIGNE DÉCORATIVE DÉGRADÉE
//   // ─────────────────────────────────────────
//   Widget _buildDecorativeLine(double w) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Container(
//           width: w * 0.15,
//           height: 1.5,
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.transparent, AppColors.bordeaux],
//             ),
//           ),
//         ),
//         Container(
//           width: w * 0.12,
//           height: 3,
//           margin: const EdgeInsets.symmetric(horizontal: 6),
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [AppColors.bordeaux, AppColors.jaune, AppColors.orange],
//             ),
//             borderRadius: BorderRadius.circular(2),
//             boxShadow: [
//               BoxShadow(color: AppColors.jaune.withOpacity(0.4), blurRadius: 8),
//             ],
//           ),
//         ),
//         Container(
//           width: w * 0.15,
//           height: 1.5,
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [AppColors.bordeaux, Colors.transparent],
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   // ─────────────────────────────────────────
//   //  BOUTON ANIMÉ
//   // ─────────────────────────────────────────
//   Widget _buildAnimatedButton({
//     required String label,
//     required double width,
//     required double height,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTapDown: (_) => _btnCtrl.forward(),
//       onTapUp: (_) {
//         _btnCtrl.reverse();
//         onTap();
//       },
//       onTapCancel: () => _btnCtrl.reverse(),
//       child: ScaleTransition(
//         scale: _btnScale,
//         child: Container(
//           width: width,
//           height: height,
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [
//                 AppColors.bordeaux,
//                 Color(0xFF9B0000),
//                 AppColors.bordeauxDark,
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(50),
//             border: Border.all(
//               color: AppColors.jaune.withOpacity(0.5),
//               width: 1.8,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.bordeaux.withOpacity(0.7),
//                 blurRadius: 20,
//                 spreadRadius: 2,
//                 offset: const Offset(0, 6),
//               ),
//               BoxShadow(
//                 color: AppColors.jaune.withOpacity(0.15),
//                 blurRadius: 30,
//                 spreadRadius: -4,
//               ),
//             ],
//           ),
//           child: Center(
//             child: Text(
//               label,
//               style: TextStyle(
//                 color: AppColors.blanc,
//                 fontSize: height * 0.32,
//                 fontWeight: FontWeight.w800,
//                 letterSpacing: 2.8,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ════════════════════════════════════════════
// //  CUSTOM PAINTER — RAYONS (ambiance logo)
// // ════════════════════════════════════════════
// class _RaysPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final cx = size.width / 2;
//     final cy = size.height * 0.42;
//     final maxR = size.width * 1.15;
//     const rays = 18;

//     for (int i = 0; i < rays; i++) {
//       final angle = (i / rays) * math.pi * 2;
//       final isYellow = i % 2 == 0;
//       final opacity = isYellow ? 0.06 : 0.04;

//       final paint = Paint()
//         ..color = (isYellow ? AppColors.jaune : AppColors.bordeaux).withOpacity(
//           opacity,
//         )
//         ..style = PaintingStyle.fill;

//       final halfW = math.pi / rays * 0.75;
//       final path = Path()
//         ..moveTo(cx, cy)
//         ..arcTo(
//           Rect.fromCircle(center: Offset(cx, cy), radius: maxR),
//           angle - halfW,
//           halfW * 2,
//           false,
//         )
//         ..close();

//       canvas.drawPath(path, paint);
//     }

//     // Halo central doux
//     canvas.drawCircle(
//       Offset(cx, cy),
//       size.width * 0.1,
//       Paint()
//         ..color = AppColors.bordeaux.withOpacity(0.10)
//         ..style = PaintingStyle.fill
//         ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24),
//     );
//   }

//   @override
//   bool shouldRepaint(_RaysPainter old) => false;
// }

// // ════════════════════════════════════════════
// //  CUSTOM PAINTER — LIGNE CONTINUE ANIMÉE
// // ════════════════════════════════════════════
// class _ContinuousLinePainter extends CustomPainter {
//   final double progress;
//   const _ContinuousLinePainter({required this.progress});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final w = size.width;
//     final h = size.height;

//     final path = Path()
//       ..moveTo(0, 0)
//       ..lineTo(w, 0)
//       ..lineTo(w, h)
//       ..lineTo(0, h)
//       ..close();

//     final metrics = path.computeMetrics().toList();
//     if (metrics.isEmpty) return;

//     final m = metrics.first;
//     final totalLen = m.length;

//     // La ligne visible = 30% du périmètre
//     final visibleLen = totalLen * 0.30;
//     final startPos = (progress * totalLen) % totalLen;
//     final endPos = startPos + visibleLen;

//     // ── Halo large orange ──
//     _drawArc(
//       canvas,
//       m,
//       totalLen,
//       startPos,
//       endPos,
//       Paint()
//         ..color = AppColors.orange.withOpacity(0.22)
//         ..style = PaintingStyle.stroke
//         ..strokeWidth = 24
//         ..strokeCap = StrokeCap.round
//         ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14),
//     );

//     // ── Glow jaune moyen ──
//     _drawArc(
//       canvas,
//       m,
//       totalLen,
//       startPos,
//       endPos,
//       Paint()
//         ..color = AppColors.jaune.withOpacity(0.50)
//         ..style = PaintingStyle.stroke
//         ..strokeWidth = 11
//         ..strokeCap = StrokeCap.round
//         ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
//     );

//     // ── Ligne jaune nette ──
//     _drawArc(
//       canvas,
//       m,
//       totalLen,
//       startPos,
//       endPos,
//       Paint()
//         ..color = AppColors.jauneVif
//         ..style = PaintingStyle.stroke
//         ..strokeWidth = 3.5
//         ..strokeCap = StrokeCap.round,
//     );

//     // ── Cœur brillant blanc (centre de la ligne) ──
//     final coreS = startPos + visibleLen * 0.38;
//     final coreE = startPos + visibleLen * 0.62;
//     _drawArc(
//       canvas,
//       m,
//       totalLen,
//       coreS,
//       coreE,
//       Paint()
//         ..color = AppColors.blanc.withOpacity(0.88)
//         ..style = PaintingStyle.stroke
//         ..strokeWidth = 1.6
//         ..strokeCap = StrokeCap.round,
//     );
//   }

//   void _drawArc(
//     Canvas canvas,
//     PathMetric m,
//     double totalLen,
//     double start,
//     double end,
//     Paint paint,
//   ) {
//     final s = start % totalLen;
//     final e = end % totalLen;

//     if (s < e) {
//       canvas.drawPath(m.extractPath(s, e), paint);
//     } else {
//       // Wrap autour du périmètre
//       canvas.drawPath(m.extractPath(s, totalLen), paint);
//       if (e > 0) canvas.drawPath(m.extractPath(0, e), paint);
//     }
//   }

//   @override
//   bool shouldRepaint(_ContinuousLinePainter old) => old.progress != progress;
// }

// // ════════════════════════════════════════════
// //  CUSTOM PAINTER — VAGUE DE TRANSITION
// // ════════════════════════════════════════════
// class _WavePainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final w = size.width;
//     final h = size.height;

//     canvas.drawPath(
//       Path()
//         ..moveTo(0, h * 0.40)
//         ..cubicTo(w * 0.28, h * 0.00, w * 0.72, h * 0.80, w, h * 0.35)
//         ..lineTo(w, h)
//         ..lineTo(0, h)
//         ..close(),
//       Paint()
//         ..shader = LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [
//             Colors.transparent,
//             AppColors.noirChaud.withOpacity(0.75),
//             AppColors.noir,
//           ],
//         ).createShader(Rect.fromLTWH(0, 0, w, h)),
//     );
//   }

//   @override
//   bool shouldRepaint(_WavePainter old) => false;
// }

// import 'dart:math' as math;
// import 'package:faarf/mon_app/inscription/views/inscription.dart';
// import 'package:faarf/mon_app/login/views/login.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// // ════════════════════════════════════════════
// //  PALETTE GLOBALE
// // ════════════════════════════════════════════
// class AppColors {
//   AppColors._();

//   static const Color bordeaux = Color(0xFF7A0000);
//   static const Color bordeauxDark = Color(0xFF4A0000);
//   static const Color jaune = Color(0xFFFFD700);
//   static const Color jauneVif = Color(0xFFFFCC00);
//   static const Color orange = Color(0xFFE55A00);
//   static const Color noir = Color(0xFF0D0D0D);
//   static const Color noirChaud = Color(0xFF1C0A00);
//   static const Color blanc = Color(0xFFFFFFFF);
// }

// // ════════════════════════════════════════════
// //  ACCEUIL — STATEFUL WIDGET
// // ════════════════════════════════════════════
// class Acceuil extends StatefulWidget {
//   const Acceuil({super.key});

//   @override
//   State<Acceuil> createState() => _AcceuilState();
// }

// class _AcceuilState extends State<Acceuil> with TickerProviderStateMixin {
//   // Arc doré tournant autour du logo
//   late final AnimationController _arcCtrl;

//   // Pulse du cercle logo (halation qui respire)
//   late final AnimationController _pulseCtrl;
//   late final Animation<double> _pulse;

//   // Scale bouton principal
//   late final AnimationController _btnCtrl;
//   late final Animation<double> _btnScale;

//   // Scale bouton secondaire
//   late final AnimationController _btn2Ctrl;
//   late final Animation<double> _btn2Scale;

//   @override
//   void initState() {
//     super.initState();

//     SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

//     // Arc jaune tourne en 3 secondes
//     _arcCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 3),
//     )..repeat();

//     // Pulse douce toutes les 2 s
//     _pulseCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1800),
//     )..repeat(reverse: true);
//     _pulse = Tween<double>(
//       begin: 0.96,
//       end: 1.04,
//     ).animate(CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

//     // Bouton CREATE ACCOUNT
//     _btnCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 120),
//     );
//     _btnScale = Tween<double>(
//       begin: 1.0,
//       end: 0.95,
//     ).animate(CurvedAnimation(parent: _btnCtrl, curve: Curves.easeInOut));

//     // Bouton SE CONNECTER
//     _btn2Ctrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 120),
//     );
//     _btn2Scale = Tween<double>(
//       begin: 1.0,
//       end: 0.95,
//     ).animate(CurvedAnimation(parent: _btn2Ctrl, curve: Curves.easeInOut));
//   }

//   @override
//   void dispose() {
//     _arcCtrl.dispose();
//     _pulseCtrl.dispose();
//     _btnCtrl.dispose();
//     _btn2Ctrl.dispose();
//     SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
//     super.dispose();
//   }

//   // ─────────────────────────────────────────
//   //  BUILD PRINCIPAL
//   // ─────────────────────────────────────────
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final sw = size.width;
//     final sh = size.height;

//     return Scaffold(
//       backgroundColor: AppColors.noirChaud,
//       body: Stack(
//         children: [
//           // ── Fond global bordeaux foncé ──
//           Container(
//             width: sw,
//             height: sh,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   Color(0xFF3A0000),
//                   Color(0xFF1C0A00),
//                   Color(0xFF0D0D0D),
//                 ],
//                 stops: [0.0, 0.55, 1.0],
//               ),
//             ),
//           ),

//           // ── Zone HAUTE arrondie bordeaux (~ 55 % de l'écran) ──
//           _TopCurvedSection(sw: sw, sh: sh),

//           // ── Contenu principal (scrollable) ──
//           SafeArea(
//             child: Column(
//               children: [
//                 // ── Cercle logo + arc ──
//                 SizedBox(height: sh * 0.055),
//                 _buildLogoCircle(sw, sh),

//                 // ── Espace entre cercle et carte ──
//                 SizedBox(height: sh * 0.038),

//                 // ── Carte blanche (fond noirChaud clair) ──
//                 Expanded(child: _buildCard(sw, sh)),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  CERCLE LOGO + ARC JAUNE ANIMÉ
//   // ─────────────────────────────────────────
//   Widget _buildLogoCircle(double sw, double sh) {
//     final circleD = sw * 0.50; // Diamètre du cercle logo
//     final ringD = circleD + 24; // Diamètre de l'anneau animé

//     return Center(
//       child: SizedBox(
//         width: ringD,
//         height: ringD,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             // ── Anneau arc jaune animé ──
//             AnimatedBuilder(
//               animation: _arcCtrl,
//               builder: (_, __) => CustomPaint(
//                 size: Size(ringD, ringD),
//                 painter: _GoldenArcPainter(progress: _arcCtrl.value),
//               ),
//             ),

//             // ── Cercle logo avec pulse ──
//             ScaleTransition(
//               scale: _pulse,
//               child: Container(
//                 width: circleD,
//                 height: circleD,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: AppColors.bordeauxDark,
//                   border: Border.all(
//                     color: AppColors.jaune.withOpacity(0.55),
//                     width: 2.5,
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppColors.jaune.withOpacity(0.20),
//                       blurRadius: 28,
//                       spreadRadius: 4,
//                     ),
//                     BoxShadow(
//                       color: AppColors.bordeaux.withOpacity(0.70),
//                       blurRadius: 16,
//                       spreadRadius: 2,
//                     ),
//                   ],
//                 ),
//                 // ── Image logo FAARF ──
//                 child: ClipOval(
//                   child: Image.asset(
//                     'assets/images/logo.jpg',
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  CARTE BASSE (boutons + texte)
//   // ─────────────────────────────────────────
//   Widget _buildCard(double sw, double sh) {
//     return Container(
//       width: sw,
//       decoration: BoxDecoration(
//         color: const Color(0xFF1A0500),
//         borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.55),
//             blurRadius: 32,
//             offset: const Offset(0, -6),
//           ),
//         ],
//       ),
//       child: Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: sw * 0.10,
//           vertical: sh * 0.030,
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // Ligne décorative dorée
//             _buildDivider(sw),
//             SizedBox(height: sh * 0.032),

//             // Texte de bienvenue
//             Text(
//               'Fonds d\'Appui aux Activités\nRémunératrices des Femmes',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 color: AppColors.blanc.withOpacity(0.55),
//                 fontSize: sw * 0.038,
//                 height: 1.6,
//                 letterSpacing: 0.4,
//               ),
//             ),
//             SizedBox(height: sh * 0.010),
//             Text(
//               '( FAARF )',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 color: AppColors.jaune.withOpacity(0.80),
//                 fontSize: sw * 0.042,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 3.0,
//               ),
//             ),

//             SizedBox(height: sh * 0.048),

//             // ── Bouton CRÉER UN COMPTE ──
//             _buildPrimaryButton(
//               label: 'CRÉER UN COMPTE',
//               sw: sw,
//               sh: sh,
//               ctrl: _btnCtrl,
//               scale: _btnScale,
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => Inscription()),
//                 );
//               },
//             ),

//             SizedBox(height: sh * 0.025),

//             // ── Bouton SE CONNECTER ──
//             _buildSecondaryButton(
//               label: 'SE CONNECTER',
//               sw: sw,
//               sh: sh,
//               ctrl: _btn2Ctrl,
//               scale: _btn2Scale,
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => Login()),
//                 );
//               },
//             ),

//             SizedBox(height: sh * 0.025),

//             // Lien mot de passe oublié
//             // GestureDetector(
//             //   onTap: () {
//             //     // TODO: mot de passe oublié
//             //   },
//             //   child: Text(
//             //     'Mot de passe oublié ?',
//             //     style: TextStyle(
//             //       color: AppColors.orange.withOpacity(0.70),
//             //       fontSize: sw * 0.036,
//             //       letterSpacing: 0.5,
//             //     ),
//             //   ),
//             // ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  BOUTON PRIMAIRE — CRÉER UN COMPTE
//   // ─────────────────────────────────────────
//   Widget _buildPrimaryButton({
//     required String label,
//     required double sw,
//     required double sh,
//     required AnimationController ctrl,
//     required Animation<double> scale,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTapDown: (_) => ctrl.forward(),
//       onTapUp: (_) {
//         ctrl.reverse();
//         onTap();
//       },
//       onTapCancel: () => ctrl.reverse(),
//       child: ScaleTransition(
//         scale: scale,
//         child: Container(
//           width: sw * 0.80,
//           height: sh * 0.068,
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [
//                 AppColors.bordeaux,
//                 Color(0xFF9B0000),
//                 AppColors.bordeauxDark,
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(50),
//             border: Border.all(
//               color: AppColors.jaune.withOpacity(0.55),
//               width: 1.8,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.bordeaux.withOpacity(0.65),
//                 blurRadius: 18,
//                 spreadRadius: 2,
//                 offset: const Offset(0, 5),
//               ),
//               BoxShadow(
//                 color: AppColors.jaune.withOpacity(0.12),
//                 blurRadius: 28,
//                 spreadRadius: -4,
//               ),
//             ],
//           ),
//           child: Center(
//             child: Text(
//               label,
//               style: TextStyle(
//                 color: AppColors.blanc,
//                 fontSize: sw * 0.042,
//                 fontWeight: FontWeight.w800,
//                 letterSpacing: 2.2,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  BOUTON SECONDAIRE — SE CONNECTER
//   // ─────────────────────────────────────────
//   Widget _buildSecondaryButton({
//     required String label,
//     required double sw,
//     required double sh,
//     required AnimationController ctrl,
//     required Animation<double> scale,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTapDown: (_) => ctrl.forward(),
//       onTapUp: (_) {
//         ctrl.reverse();
//         onTap();
//       },
//       onTapCancel: () => ctrl.reverse(),
//       child: ScaleTransition(
//         scale: scale,
//         child: Container(
//           width: sw * 0.80,
//           height: sh * 0.068,
//           decoration: BoxDecoration(
//             color: Colors.transparent,
//             borderRadius: BorderRadius.circular(50),
//             border: Border.all(
//               color: AppColors.jaune.withOpacity(0.70),
//               width: 1.8,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.jaune.withOpacity(0.10),
//                 blurRadius: 18,
//                 spreadRadius: 1,
//               ),
//             ],
//           ),
//           child: Center(
//             child: Text(
//               label,
//               style: TextStyle(
//                 color: AppColors.jaune,
//                 fontSize: sw * 0.042,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 2.2,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // ─────────────────────────────────────────
//   //  DIVISEUR DÉCORATIF DORÉ
//   // ─────────────────────────────────────────
//   Widget _buildDivider(double sw) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Container(
//           width: sw * 0.15,
//           height: 1.5,
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.transparent, AppColors.bordeaux],
//             ),
//           ),
//         ),
//         Container(
//           width: sw * 0.14,
//           height: 3,
//           margin: const EdgeInsets.symmetric(horizontal: 6),
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [AppColors.bordeaux, AppColors.jaune, AppColors.orange],
//             ),
//             borderRadius: BorderRadius.circular(2),
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.jaune.withOpacity(0.45),
//                 blurRadius: 8,
//               ),
//             ],
//           ),
//         ),
//         Container(
//           width: sw * 0.15,
//           height: 1.5,
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [AppColors.bordeaux, Colors.transparent],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ════════════════════════════════════════════
// //  SECTION HAUTE ARRONDIE (fond bordeaux)
// // ════════════════════════════════════════════
// class _TopCurvedSection extends StatelessWidget {
//   final double sw, sh;
//   const _TopCurvedSection({required this.sw, required this.sh});

//   @override
//   Widget build(BuildContext context) {
//     return ClipPath(
//       clipper: _BottomCurveClipper(),
//       child: Container(
//         width: sw,
//         height: sh * 0.56,
//         decoration: const BoxDecoration(
//           gradient: RadialGradient(
//             center: Alignment(0, -0.3),
//             radius: 1.2,
//             colors: [
//               Color(0xFF8A0000),
//               Color(0xFF5A0000),
//               Color(0xFF3A0000),
//               Color(0xFF1C0A00),
//             ],
//             stops: [0.0, 0.35, 0.70, 1.0],
//           ),
//         ),
//         // Particules décoratives (cercles flous en fond)
//         child: Stack(
//           children: [
//             Positioned(
//               top: -sh * 0.08,
//               left: -sw * 0.10,
//               child: _blurCircle(
//                 sw * 0.55,
//                 AppColors.bordeaux.withOpacity(0.35),
//               ),
//             ),
//             Positioned(
//               top: sh * 0.02,
//               right: -sw * 0.12,
//               child: _blurCircle(sw * 0.42, AppColors.orange.withOpacity(0.18)),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _blurCircle(double d, Color color) => Container(
//     width: d,
//     height: d,
//     decoration: BoxDecoration(
//       shape: BoxShape.circle,
//       color: color,
//       boxShadow: [BoxShadow(color: color, blurRadius: d * 0.4)],
//     ),
//   );
// }

// // ════════════════════════════════════════════
// //  CLIPPER — courbe douce en bas de la section haute
// // ════════════════════════════════════════════
// class _BottomCurveClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     final path = Path();
//     path.lineTo(0, size.height * 0.82);
//     path.cubicTo(
//       size.width * 0.25,
//       size.height * 1.08,
//       size.width * 0.75,
//       size.height * 0.62,
//       size.width,
//       size.height * 0.88,
//     );
//     path.lineTo(size.width, 0);
//     path.close();
//     return path;
//   }

//   @override
//   bool shouldReclip(_BottomCurveClipper old) => false;
// }

// // ════════════════════════════════════════════
// //  CUSTOM PAINTER — ARC DORÉ TOURNANT
// //  Reproduit l'anneau partiel jaune qui tourne
// //  autour du cercle logo (comme le mock-up rose)
// // ════════════════════════════════════════════
// class _GoldenArcPainter extends CustomPainter {
//   final double progress; // 0.0 → 1.0
//   const _GoldenArcPainter({required this.progress});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final cx = size.width / 2;
//     final cy = size.height / 2;
//     final r = (size.width / 2) - 6;

//     // Angle de départ qui tourne avec progress
//     final startAngle = progress * math.pi * 2 - math.pi / 2;

//     // Arc visible = 270° (¾ du cercle)
//     const sweepAngle = math.pi * 1.5;

//     final rect = Rect.fromCircle(center: Offset(cx, cy), radius: r);

//     // ── Halo orange large ──
//     canvas.drawArc(
//       rect,
//       startAngle,
//       sweepAngle,
//       false,
//       Paint()
//         ..color = AppColors.orange.withOpacity(0.30)
//         ..style = PaintingStyle.stroke
//         ..strokeWidth = 20
//         ..strokeCap = StrokeCap.round
//         ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
//     );

//     // ── Glow jaune moyen ──
//     canvas.drawArc(
//       rect,
//       startAngle,
//       sweepAngle,
//       false,
//       Paint()
//         ..color = AppColors.jaune.withOpacity(0.55)
//         ..style = PaintingStyle.stroke
//         ..strokeWidth = 10
//         ..strokeCap = StrokeCap.round
//         ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
//     );

//     // ── Arc jaune net ──
//     canvas.drawArc(
//       rect,
//       startAngle,
//       sweepAngle,
//       false,
//       Paint()
//         ..shader = SweepGradient(
//           startAngle: startAngle,
//           endAngle: startAngle + sweepAngle,
//           colors: const [
//             Colors.transparent,
//             AppColors.jauneVif,
//             AppColors.jaune,
//             AppColors.orange,
//             AppColors.jaune,
//           ],
//           stops: const [0.0, 0.15, 0.50, 0.80, 1.0],
//         ).createShader(rect)
//         ..style = PaintingStyle.stroke
//         ..strokeWidth = 4.5
//         ..strokeCap = StrokeCap.round,
//     );

//     // ── Cœur blanc brillant (pointe lumineuse) ──
//     final tipAngle = startAngle + sweepAngle * 0.72;
//     final tipX = cx + r * math.cos(tipAngle);
//     final tipY = cy + r * math.sin(tipAngle);

//     canvas.drawCircle(
//       Offset(tipX, tipY),
//       5,
//       Paint()
//         ..color = AppColors.blanc.withOpacity(0.92)
//         ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
//     );
//     canvas.drawCircle(
//       Offset(tipX, tipY),
//       2.5,
//       Paint()..color = AppColors.blanc,
//     );
//   }

//   @override
//   bool shouldRepaint(_GoldenArcPainter old) => old.progress != progress;
// }
