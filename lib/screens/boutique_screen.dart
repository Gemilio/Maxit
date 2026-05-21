import 'package:flutter/material.dart';

const _orange = Color(0xFFFF6600);
const _card = Color(0xFF1A1A1A);
const _border = Color(0xFF2D2D2D);

class BoutiqueScreen extends StatefulWidget {
  final VoidCallback onMenuTap;
  const BoutiqueScreen({super.key, required this.onMenuTap});

  @override
  State<BoutiqueScreen> createState() => _BoutiqueScreenState();
}

class _BoutiqueScreenState extends State<BoutiqueScreen> {
  int _categoryIndex = 0;
  static const _categories = ['Tous', 'Téléphones', 'Forfaits', 'Box Internet', 'Accessoires'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildTopBar(),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSearchBar(),
                const SizedBox(height: 12),
                _buildCategories(),
                const SizedBox(height: 16),
                _buildPromoBanner(),
                const SizedBox(height: 16),
                _buildSectionTitle('Téléphones populaires'),
                const SizedBox(height: 10),
                _buildPhonesGrid(),
                const SizedBox(height: 16),
                _buildSectionTitle('Forfaits & Pass'),
                const SizedBox(height: 10),
                _buildForfaitsList(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ─── TOP BAR ───────────────────────────────────────────────────────────────

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          GestureDetector(
            onTap: widget.onMenuTap,
            child: Column(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(color: _orange, shape: BoxShape.circle),
                  child: const Icon(Icons.menu, color: Colors.white, size: 22),
                ),
                const SizedBox(height: 2),
                const Text('MENU',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1)),
              ],
            ),
          ),
          const Spacer(),
          const Text('Boutique',
              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const Spacer(),
          Stack(
            children: [
              const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 28),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: const BoxDecoration(color: _orange, shape: BoxShape.circle),
                  child: const Center(
                    child: Text('3',
                        style: TextStyle(
                            color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── SEARCH BAR ────────────────────────────────────────────────────────────

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: _card,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: _border),
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            Icon(Icons.search, color: Colors.grey.shade500, size: 20),
            const SizedBox(width: 10),
            Text('Rechercher un produit...',
                style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  // ─── CATÉGORIES ────────────────────────────────────────────────────────────

  Widget _buildCategories() {
    return SizedBox(
      height: 36,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        itemBuilder: (_, i) {
          final selected = i == _categoryIndex;
          return GestureDetector(
            onTap: () => setState(() => _categoryIndex = i),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: selected ? _orange : _card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: selected ? _orange : _border),
              ),
              child: Text(
                _categories[i],
                style: TextStyle(
                  color: selected ? Colors.white : Colors.grey.shade400,
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ─── PROMO BANNER ──────────────────────────────────────────────────────────

  Widget _buildPromoBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        border: Border.all(color: _orange.withValues(alpha: 0.4)),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                      color: _orange, borderRadius: BorderRadius.circular(4)),
                  child: const Text('PROMO',
                      style: TextStyle(
                          color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 6),
                const Text('Samsung Galaxy A55',
                    style: TextStyle(
                        color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Text('249 000 CFA',
                        style: TextStyle(
                            color: _orange, fontSize: 15, fontWeight: FontWeight.w700)),
                    const SizedBox(width: 10),
                    Text('299 000 CFA',
                        style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 12,
                            decoration: TextDecoration.lineThrough)),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            right: 16,
            top: 0,
            bottom: 0,
            child: Center(
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: _card,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: _border),
                ),
                child: const Icon(Icons.smartphone, color: Colors.white54, size: 40),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── SECTION TITLE ─────────────────────────────────────────────────────────

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
          const Spacer(),
          Text('Voir tout',
              style: TextStyle(color: _orange, fontSize: 13, fontWeight: FontWeight.w500)),
          const SizedBox(width: 4),
          const Icon(Icons.arrow_forward_ios, color: _orange, size: 11),
        ],
      ),
    );
  }

  // ─── GRID TÉLÉPHONES ───────────────────────────────────────────────────────

  Widget _buildPhonesGrid() {
    const phones = [
      _PhoneProduct(name: 'iPhone 15', price: '699 000 CFA', badge: 'Nouveau'),
      _PhoneProduct(name: 'Samsung A35', price: '189 000 CFA', badge: ''),
      _PhoneProduct(name: 'Tecno Spark 20', price: '89 000 CFA', badge: 'Promo'),
      _PhoneProduct(name: 'Xiaomi Redmi 13', price: '119 000 CFA', badge: ''),
    ];

    return SizedBox(
      height: 170,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: phones.length,
        itemBuilder: (_, i) => _buildPhoneCard(phones[i]),
      ),
    );
  }

  Widget _buildPhoneCard(_PhoneProduct p) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _border),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 70,
                    height: 80,
                    decoration: BoxDecoration(
                      color: const Color(0xFF111111),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.smartphone, color: Colors.white38, size: 44),
                  ),
                ),
                const SizedBox(height: 8),
                Text(p.name,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(p.price,
                    style: const TextStyle(
                        color: _orange, fontSize: 11, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          if (p.badge.isNotEmpty)
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: p.badge == 'Nouveau' ? Colors.blue.shade700 : Colors.red,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(p.badge,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
              ),
            ),
        ],
      ),
    );
  }

  // ─── LISTE FORFAITS ────────────────────────────────────────────────────────

  Widget _buildForfaitsList() {
    const forfaits = [
      _Forfait(name: 'Pass Jour 5Go', price: '1 000 CFA', validity: '24h', color: Color(0xFF1B6B1B)),
      _Forfait(name: 'Pass Semaine 15Go', price: '3 500 CFA', validity: '7 jours', color: Color(0xFF0D47A1)),
      _Forfait(name: 'Pass Mois 50Go', price: '10 000 CFA', validity: '30 jours', color: Color(0xFF4A148C)),
      _Forfait(name: 'Forfait Illimité', price: '25 000 CFA', validity: '30 jours', color: Color(0xFFBF360C)),
    ];

    return Column(
      children: forfaits
          .map((f) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _card,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _border),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(color: f.color, borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.wifi, color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(f.name,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600)),
                          const SizedBox(height: 3),
                          Text('Validité : ${f.validity}',
                              style: TextStyle(
                                  color: Colors.grey.shade500, fontSize: 12)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(f.price,
                            style: const TextStyle(
                                color: _orange,
                                fontSize: 13,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            border: Border.all(color: _orange),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Text('Acheter',
                              style: TextStyle(
                                  color: _orange, fontSize: 11, fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }
}

// ─── DATA CLASSES ─────────────────────────────────────────────────────────────

class _PhoneProduct {
  final String name;
  final String price;
  final String badge;
  const _PhoneProduct({required this.name, required this.price, required this.badge});
}

class _Forfait {
  final String name;
  final String price;
  final String validity;
  final Color color;
  const _Forfait(
      {required this.name, required this.price, required this.validity, required this.color});
}
