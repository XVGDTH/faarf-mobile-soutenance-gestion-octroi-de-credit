import 'package:faarf/mon_app/acceuil/view/bienvenue.dart';
import 'package:faarf/mon_app/chat/views/chat.dart';
import 'package:faarf/mon_app/page%20de%20contacts%20&%20email/views/page_contacts.dart';
import 'package:flutter/material.dart';

// ════════════════════════════════════════════
//  COULEURS FAARF (Bordeaux, Jaune, Noir)
// ════════════════════════════════════════════

// ════════════════════════════════════════════
//  MODÈLE DE DONNÉES FAQ
// ════════════════════════════════════════════
class FaqItem {
  final String question;
  final String answer;
  final String category;
  bool isExpanded;

  FaqItem({
    required this.question,
    required this.answer,
    required this.category,
    this.isExpanded = false,
  });
}

class FaqPage extends StatefulWidget {
  const FaqPage({super.key});

  @override
  State<FaqPage> createState() => _FaqPageState();
}

class _FaqPageState extends State<FaqPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'Tous';

  final List<String> _categories = [
    'Tous',
    'Demande de Crédit',
    'Remboursement',
    'Documents',
    'Compte Client',
    'Sécurité',
  ];

  final List<FaqItem> _faqData = [
    FaqItem(
      category: 'Demande de Crédit',
      question: 'Quelles sont les conditions pour obtenir un crédit au FAARF ?',
      answer:
          'Pour bénéficier d\'un crédit au FAARF, vous devez être une femme exerçant une activité génératrice de revenus au Burkina Faso, être âgée d\'au moins 18 ans et fournir les documents requis (CNIB, photos, justificatifs d\'activité).',
    ),
    FaqItem(
      category: 'Demande de Crédit',
      question: 'Quel est le montant maximum que je peux emprunter ?',
      answer:
          'Le montant maximum dépend de votre type d\'activité et de votre historique de remboursement au FAARF. Les montants varient généralement de 50 000 FCFA à plusieurs millions pour les projets plus importants.',
    ),
    FaqItem(
      category: 'Remboursement',
      question: 'Puis-je rembourser mon crédit par anticipation ?',
      answer:
          'Oui, le FAARF encourage le remboursement anticipé. Vous pouvez le faire à tout moment via l\'application ou en agence sans frais de pénalité supplémentaires.',
    ),
    FaqItem(
      category: 'Remboursement',
      question: 'Que faire si j\'ai un retard de paiement ?',
      answer:
          'En cas de difficulté, nous vous conseillons de contacter immédiatement votre agent FAARF ou d\'utiliser le bouton "Reporter une échéance" dans votre espace client pour trouver une solution amiable.',
    ),
    FaqItem(
      category: 'Documents',
      question: 'Quels documents dois-je fournir pour mon dossier ?',
      answer:
          'Les documents essentiels sont : une copie de votre CNIB en cours de validité, deux photos d\'identité, un justificatif de domicile et les documents relatifs à votre activité commerciale.',
    ),
    FaqItem(
      category: 'Compte Client',
      question: 'Comment suivre l\'avancement de ma demande ?',
      answer:
          'Vous pouvez suivre votre dossier en temps réel dans la section "Suivi de Crédit" de l\'application. Vous recevrez également des notifications à chaque étape importante.',
    ),
    FaqItem(
      category: 'Sécurité',
      question: 'Mes données personnelles sont-elles sécurisées ?',
      answer:
          'Absolument. Le FAARF utilise des protocoles de sécurité bancaire de haut niveau pour protéger vos informations personnelles et financières conformément aux lois en vigueur.',
    ),
  ];

  List<FaqItem> get _filteredFaq {
    return _faqData.where((item) {
      final matchesSearch =
          item.question.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item.answer.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory =
          _selectedCategory == 'Tous' || item.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grisClair,
      body: CustomScrollView(
        slivers: [
          // --- APP BAR IMMERSIVE ---
          _buildSliverAppBar(),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- BARRE DE RECHERCHE ---
                _buildSearchSection(),

                // --- FILTRES CATÉGORIES ---
                _buildCategoryFilter(),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Text(
                    'Questions Fréquentes',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.noir,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // --- LISTE DES QUESTIONS (ACCORDÉON) ---
          _filteredFaq.isEmpty
              ? SliverFillRemaining(child: _buildNoResult())
              : SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _buildFaqCard(_filteredFaq[index]),
                      childCount: _filteredFaq.length,
                    ),
                  ),
                ),

          // --- SECTION CONTACT ---
          SliverToBoxAdapter(child: _buildContactSection()),
        ],
      ),
    );
  }

  // --- WIDGET : SLIVER APP BAR ---
  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 180.0,
      floating: false,
      pinned: true,
      backgroundColor: AppColors.bordeaux,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: const Text(
          'Centre d\'Aide FAARF',
          style: TextStyle(
            color: AppColors.blanc,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Container(color: AppColors.bordeaux),
            Positioned(
              right: -50,
              top: -20,
              child: Icon(
                Icons.help_outline_rounded,
                size: 200,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
            const Center(
              child: Padding(
                padding: EdgeInsets.only(top: 40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.live_help_rounded,
                      color: AppColors.jaune,
                      size: 40,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Comment pouvons-nous vous aider ?',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.blanc),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  // --- WIDGET : SECTION RECHERCHE ---
  Widget _buildSearchSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.blanc,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          onChanged: (v) => setState(() => _searchQuery = v),
          decoration: const InputDecoration(
            hintText: 'Rechercher un sujet, un mot-clé...',
            prefixIcon: Icon(Icons.search, color: AppColors.bordeaux),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          ),
        ),
      ),
    );
  }

  // --- WIDGET : FILTRE CATÉGORIES ---
  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final cat = _categories[index];
          final isSelected = _selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              label: Text(cat),
              selected: isSelected,
              onSelected: (selected) {
                setState(() => _selectedCategory = cat);
              },
              selectedColor: AppColors.bordeaux,
              backgroundColor: AppColors.blanc,
              labelStyle: TextStyle(
                color: isSelected ? AppColors.blanc : AppColors.grisFonce,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isSelected ? AppColors.bordeaux : AppColors.border,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // --- WIDGET : CARTE FAQ (ACCORDÉON) ---
  Widget _buildFaqCard(FaqItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.blanc,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.border),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: Text(
            item.question,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.noir,
            ),
          ),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.bordeaux.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.help_outline,
              color: AppColors.bordeaux,
              size: 18,
            ),
          ),
          iconColor: AppColors.bordeaux,
          collapsedIconColor: Colors.grey,
          childrenPadding: const EdgeInsets.fromLTRB(15, 0, 15, 20),
          children: [
            const Divider(height: 1),
            const SizedBox(height: 15),
            Text(
              item.answer,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET : SECTION CONTACT ---
  Widget _buildContactSection() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: AppColors.noir,
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: const NetworkImage(
            'https://images.unsplash.com/photo-1534536281715-e28d76689b4d?q=80&w=1000',
          ),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            AppColors.noir.withOpacity(0.85),
            BlendMode.darken,
          ),
        ),
      ),
      child: Column(
        children: [
          const Text(
            'Vous n\'avez pas trouvé votre réponse ?',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Nos conseillères sont disponibles pour vous accompagner personnellement.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildContactBtn(Icons.chat_bubble_outline, 'Chatbot', () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Chat()),
                );
              }),
              _buildContactBtn(Icons.phone_in_talk_outlined, 'Appeler', () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AppelPage()),
                );
              }),
              _buildContactBtn(Icons.email_outlined, 'Email', () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => EmailPage()),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContactBtn(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.jaune,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: AppColors.bordeaux, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResult() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_rounded, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 20),
          const Text(
            'Aucune réponse trouvée',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Essayez avec d\'autres mots-clés.',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
