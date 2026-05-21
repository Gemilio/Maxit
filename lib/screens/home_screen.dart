import 'package:flutter/material.dart';
import '../widgets/ak_icon.dart';
import 'historique_screen.dart';

const _orange = Color(0xFFFF6600);
const _card = Color(0xFF1A1A1A);
const _border = Color(0xFF2D2D2D);

class HomeScreen extends StatefulWidget {
  final VoidCallback onMenuTap;
  const HomeScreen({super.key, required this.onMenuTap});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _balanceVisible = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildTopBar(),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildBalanceSection(),
                Container(height: 1, color: _border, margin: const EdgeInsets.symmetric(horizontal: 16)),
                _buildCreditRow(),
                Container(height: 1, color: _border, margin: const EdgeInsets.symmetric(horizontal: 16)),
                const SizedBox(height: 24),
                _buildQuickActions(),
                const SizedBox(height: 20),
                _buildBanner(),
                const SizedBox(height: 20),
                _buildMiniHistorique(),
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
                const Text('MENU', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1)),
              ],
            ),
          ),
          const Spacer(),
          Column(
            children: [
              const Text('CHRISTILYNE KINGA', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Text('78 954 43 10', style: TextStyle(color: _orange, fontSize: 15, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade600), borderRadius: BorderRadius.circular(4)),
                    child: const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 14),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.search, color: Colors.white, size: 28),
        ],
      ),
    );
  }

  // ─── BALANCE SECTION ───────────────────────────────────────────────────────

  Widget _buildBalanceSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo + Principal dropdown
                Row(
                  children: [
                    const AKIcon(size: 30),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade600),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Principal', style: TextStyle(color: Colors.white, fontSize: 13)),
                          SizedBox(width: 4),
                          Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 16),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Solde toggle
                GestureDetector(
                  onTap: () => setState(() => _balanceVisible = !_balanceVisible),
                  child: Row(
                    children: [
                      Icon(
                        _balanceVisible ? Icons.remove_red_eye_outlined : Icons.visibility_off_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      _balanceVisible
                          ? const Text('325 000 CFA',
                              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))
                          : Text('- - -',
                              style: TextStyle(
                                  color: Colors.grey.shade300, fontSize: 18, letterSpacing: 6, fontWeight: FontWeight.w300)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Voir l'historique
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoriqueScreen())),
                  child: const Row(
                    children: [
                      Text("Voir l'historique",
                          style: TextStyle(color: _orange, fontSize: 13, fontWeight: FontWeight.w600)),
                      SizedBox(width: 6),
                      Icon(Icons.arrow_forward, color: _orange, size: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // QR scanner
          SizedBox(
            width: 110,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(bottom: -10, left: -20, child: _StripesDecoration()),
                Column(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: _orange, width: 3),
                      ),
                      child: const Icon(Icons.qr_code_2, color: Colors.white, size: 80),
                    ),
                    const SizedBox(height: 4),
                    const Text('scanner', style: TextStyle(color: Colors.white, fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── CRÉDIT ROW ────────────────────────────────────────────────────────────

  Widget _buildCreditRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          const Icon(Icons.phone_in_talk, color: _orange, size: 20),
          const SizedBox(width: 8),
          const Text('Crédit', style: TextStyle(color: Colors.white, fontSize: 14)),
          const SizedBox(width: 14),
          Icon(Icons.visibility_off_outlined, color: Colors.grey.shade500, size: 18),
          const SizedBox(width: 8),
          Text('0 CFA', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
          const Spacer(),
          const Icon(Icons.arrow_forward, color: _orange, size: 20),
        ],
      ),
    );
  }

  // ─── QUICK ACTIONS ─────────────────────────────────────────────────────────

  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ActionButton(icon: Icons.account_balance_wallet_outlined, label: 'Transfert'),
          _ActionButton(icon: Icons.receipt_long_outlined, label: 'Paiement'),
          _ActionButton(icon: Icons.language, label: 'Pass\nInternet', iconColor: Colors.purple.shade300),
          const _ActionButton(icon: Icons.apps, label: 'Voir plus'),
        ],
      ),
    );
  }

  // ─── BANNER ────────────────────────────────────────────────────────────────

  Widget _buildBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 130,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [Color(0xFF1B6B1B), Color(0xFF3DAA3D)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(4)),
                  child: const Text('Pass jour', style: TextStyle(color: Colors.white, fontSize: 10)),
                ),
                const SizedBox(height: 4),
                const Text('SURFEL',
                    style: TextStyle(color: Color(0xFFFFDD00), fontSize: 30, fontWeight: FontWeight.w900, letterSpacing: -1)),
                Container(
                  color: Colors.red,
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  child: const Text('1000F 5Go',
                      style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 2),
                const Text('JOUR', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Positioned(
            bottom: 10,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _dot(active: true),
                const SizedBox(width: 6),
                _dot(active: false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── MINI HISTORIQUE ───────────────────────────────────────────────────────

  Widget _buildMiniHistorique() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              const Text('Historique',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              const Spacer(),
              GestureDetector(
                onTap: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const HistoriqueScreen())),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: _card,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _border),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Afficher tout', style: TextStyle(color: Colors.white, fontSize: 12)),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward_ios, color: Colors.white, size: 11),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: _card,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _border),
            ),
            child: Column(
              children: [
                _miniTx(
                  icon: Icons.arrow_upward,
                  iconBg: const Color(0xFFE65100),
                  name: '781339941',
                  desc: "Transfert d'argent",
                  amount: '-900 CFA',
                  date: '25/03/2026 à 09:03',
                ),
                Container(height: 1, color: _border),
                _miniTx(
                  icon: Icons.receipt_long,
                  iconBg: const Color(0xFF0D47A1),
                  name: 'AUCHAN LIBERTE 6 EXT',
                  desc: 'Paiement marchand',
                  amount: '-890 CFA',
                  date: '24/03/2026 à 22:20',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniTx({
    required IconData icon,
    required Color iconBg,
    required String name,
    required String desc,
    required String amount,
    required String date,
  }) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(desc, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount,
                  style: const TextStyle(
                      color: _orange, fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(date, style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dot({required bool active}) => Container(
        width: 7,
        height: 7,
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.white.withOpacity(0.35),
          shape: BoxShape.circle,
        ),
      );
}

// ─── WIDGETS PRIVÉS ──────────────────────────────────────────────────────────

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;
  const _ActionButton({required this.icon, required this.label, this.iconColor = _orange});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 74,
          height: 74,
          decoration: BoxDecoration(color: _card, borderRadius: BorderRadius.circular(16), border: Border.all(color: _border)),
          child: Icon(icon, color: iconColor, size: 30),
        ),
        const SizedBox(height: 7),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 11.5)),
      ],
    );
  }
}

class _StripesDecoration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.5,
      child: Column(
        children: [
          _stripe(const Color(0xFFFF6600)),
          const SizedBox(height: 4),
          _stripe(const Color(0xFFFFCC00)),
          const SizedBox(height: 4),
          _stripe(const Color(0xFF00AAAA)),
          const SizedBox(height: 4),
          _stripe(const Color(0xFF00AA44)),
        ],
      ),
    );
  }

  Widget _stripe(Color color) => Container(width: 90, height: 6, color: color);
}
