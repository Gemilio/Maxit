import 'package:flutter/material.dart';
import '../widgets/ak_icon.dart';
import 'home_screen.dart';
import 'ma_ligne_screen.dart';
import 'orange_money_screen.dart';
import 'boutique_screen.dart';
import 'orange_bank_screen.dart';

const _orange = Color(0xFFFF6600);
const _bg = Color(0xFF0D0D0D);
const _border = Color(0xFF2D2D2D);

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  int _currentIndex = 0;
  bool _faceIdEnabled = true;

  void _onTabChange(int index) => setState(() => _currentIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: _bg,
      drawer: _buildDrawer(),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            HomeScreen(onMenuTap: () => _scaffoldKey.currentState?.openDrawer()),
            OrangeMoneyScreen(onMenuTap: () => _scaffoldKey.currentState?.openDrawer()),
            MaLigneScreen(onMenuTap: () => _scaffoldKey.currentState?.openDrawer()),
            BoutiqueScreen(onMenuTap: () => _scaffoldKey.currentState?.openDrawer()),
            OrangeBankScreen(onMenuTap: () => _scaffoldKey.currentState?.openDrawer()),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButton: _currentIndex <= 2
          ? FloatingActionButton(
              onPressed: () {},
              backgroundColor: _orange,
              shape: const CircleBorder(),
              child: const Icon(Icons.person, color: Colors.white, size: 28),
            )
          : null,
    );
  }

  // ─── DRAWER ────────────────────────────────────────────────────────────────

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: _bg,
      child: SafeArea(
        child: Column(
          children: [
            // En-tête
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: const BoxDecoration(color: _orange, shape: BoxShape.circle),
                        child: const Icon(Icons.person, color: Colors.white, size: 32),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Christilyne KINGA',
                              style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            RichText(
                              text: const TextSpan(children: [
                                TextSpan(text: 'Ma formule : ', style: TextStyle(color: Colors.white, fontSize: 12)),
                                TextSpan(text: "Jamono New S'cool", style: TextStyle(color: _orange, fontSize: 12)),
                              ]),
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.close, color: Colors.white, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: _orange),
                      minimumSize: const Size(double.infinity, 44),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Changer ma formule', style: TextStyle(color: _orange, fontSize: 14)),
                  ),
                ],
              ),
            ),
            Container(height: 2, color: _orange),
            // Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // FaceID toggle
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: Row(
                      children: [
                        const Icon(Icons.fingerprint, color: Colors.white, size: 26),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Text('Utiliser FaceID /\nTouchID',
                              style: TextStyle(color: Colors.white, fontSize: 14)),
                        ),
                        Switch(
                          value: _faceIdEnabled,
                          onChanged: (v) => setState(() => _faceIdEnabled = v),
                          activeColor: Colors.white,
                          activeTrackColor: _orange,
                          inactiveTrackColor: Colors.grey.shade800,
                          inactiveThumbColor: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                  _divider(),
                  _item(icon: const AKIcon(size: 24), label: 'Gérer mon compte Orange Money'),
                  _divider(),
                  _item(
                    icon: const Icon(Icons.info_outline, color: Colors.white, size: 24),
                    label: "Conditions d'utilisation",
                  ),
                  _divider(),
                  _item(
                    icon: const Icon(Icons.menu_book_outlined, color: Colors.white, size: 24),
                    label: 'Nos agences & points de vente',
                  ),
                  _divider(),
                  _item(
                    icon: Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(color: _orange, shape: BoxShape.circle),
                      child: const Icon(Icons.support_agent, color: Colors.white, size: 18),
                    ),
                    label: 'Parler à un conseiller',
                  ),
                  _divider(),
                  _item(
                    icon: const Icon(Icons.group_add_outlined, color: Colors.white, size: 24),
                    label: 'Inviter un proche à telecharger Max it',
                  ),
                  Container(height: 1, color: Colors.grey.shade800, margin: const EdgeInsets.symmetric(vertical: 4)),
                  _item(
                    icon: const Icon(Icons.favorite_border, color: Colors.white, size: 24),
                    label: 'Favoris',
                  ),
                  Container(height: 2, color: _orange, margin: const EdgeInsets.symmetric(vertical: 4)),
                  // Déconnexion
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        const Icon(Icons.logout, color: _orange, size: 24),
                        const SizedBox(width: 16),
                        const Text('Déconnexion', style: TextStyle(color: Colors.white, fontSize: 14)),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: _orange, borderRadius: BorderRadius.circular(20)),
                          child: const Text('MaxIt - 19.3.0(190300)',
                              style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                      ],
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

  Widget _divider() => Container(height: 1, color: _border);

  Widget _item({required Widget icon, required String label}) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            icon,
            const SizedBox(width: 16),
            Expanded(child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14))),
          ],
        ),
      ),
    );
  }

  // ─── BOTTOM NAV ────────────────────────────────────────────────────────────

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(color: Colors.black, border: Border(top: BorderSide(color: _border))),
      child: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: _orange,
        unselectedItemColor: Colors.grey.shade600,
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: _onTabChange,
        selectedFontSize: 10,
        unselectedFontSize: 10,
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(
            icon: AKIcon(size: 22, color: _currentIndex == 1 ? _orange : Colors.grey.shade600),
            label: 'Orange Money',
          ),
          const BottomNavigationBarItem(icon: Icon(Icons.dialpad), label: 'Ma ligne'),
          const BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Boutique'),
          const BottomNavigationBarItem(icon: Icon(Icons.account_balance_outlined), label: 'Orange Bank'),
        ],
      ),
    );
  }
}

