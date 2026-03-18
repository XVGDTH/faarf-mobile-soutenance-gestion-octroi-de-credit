import 'package:faarf/mon_app/constantes/menu.dart';
import 'package:faarf/mon_app/home/view/home.dart';
import 'package:faarf/mon_app/prendre_credit/views/prendre_credit.dart';
import 'package:faarf/mon_app/profil_&_securite/views/profil_et_securite.dart';
import 'package:faarf/mon_app/suivi_dossier/views/suivi_dossier.dart';
import 'package:flutter/material.dart';

// Simulez une page Chat si vous ne l'avez pas encore
class ChatPlaceholder extends StatelessWidget {
  const ChatPlaceholder({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text("Page Chat")));
}

class MainNavigationWrapper extends StatefulWidget {
  const MainNavigationWrapper({super.key});

  @override
  State<MainNavigationWrapper> createState() => _MainNavigationWrapperState();
}

class _MainNavigationWrapperState extends State<MainNavigationWrapper> {
  int _currentIndex = 0;

  // Liste des pages correspondant aux icônes du menu dans l'ordre
  final List<Widget> _pages = [
    const Home(), // Index 0
    const PrendreCredit(), // Index 1
    const SuiviDossier(), // Index 2
    const MonProfil(), // Index 3
    const ChatPlaceholder(), // Index 4
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack permet de garder l'état des pages quand on change d'onglet
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: CustomBottomMenu(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}
