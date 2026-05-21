import 'package:flutter/material.dart';

const _orange = Color(0xFFFF6600);
const _card = Color(0xFF1A1A1A);
const _border = Color(0xFF2D2D2D);

class MaLigneScreen extends StatelessWidget {
  final VoidCallback onMenuTap;
  const MaLigneScreen({super.key, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildTopBar(),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildCreditInternetRow(),
                const SizedBox(height: 12),
                _buildLargeActions(),
                const SizedBox(height: 12),
                _buildSmallActions(),
                const SizedBox(height: 16),
                _buildBanner(),
                const SizedBox(height: 16),
                _buildCallCard(),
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
            onTap: onMenuTap,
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
                    style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1)),
              ],
            ),
          ),
          const Spacer(),
          Column(
            children: [
              const Text('CHRISTILYNE KINGA',
                  style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('78 954 43 10',
                      style: TextStyle(color: _orange, fontSize: 15, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(4)),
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

  // ─── CRÉDIT / INTERNET ─────────────────────────────────────────────────────

  Widget _buildCreditInternetRow() {
    return IntrinsicHeight(
      child: Row(
        children: [
          // Crédit
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.call, color: _orange, size: 22),
                      const SizedBox(width: 8),
                      const Text('Crédit',
                          style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.visibility_off_outlined, color: Colors.grey.shade500, size: 18),
                      const SizedBox(width: 6),
                      Text('0 CFA', style: TextStyle(color: Colors.grey.shade300, fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    children: [
                      Text('Détails', style: TextStyle(color: _orange, fontSize: 13, fontWeight: FontWeight.w500)),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward, color: _orange, size: 14),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Séparateur vertical
          Container(width: 1, color: _border),
          // Internet
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 16, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          border: Border.all(color: _orange, width: 1.5),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.wifi_off, color: _orange, size: 14),
                      ),
                      const SizedBox(width: 8),
                      const Text('Internet',
                          style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.visibility_off_outlined, color: Colors.grey.shade500, size: 18),
                      const SizedBox(width: 6),
                      Text('0 ko', style: TextStyle(color: Colors.grey.shade300, fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    children: [
                      Text('Détails', style: TextStyle(color: _orange, fontSize: 13, fontWeight: FontWeight.w500)),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward, color: _orange, size: 14),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── GRANDES ACTIONS (3 boutons) ───────────────────────────────────────────

  Widget _buildLargeActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _LargeBtn(icon: Icons.sim_card, iconColor: _orange, label: 'Achat crédit'),
          const SizedBox(width: 10),
          _LargeBtn(icon: Icons.card_travel, iconColor: Color(0xFF26C6DA), label: 'Achat pass'),
          const SizedBox(width: 10),
          _LargeBtn(icon: Icons.router, iconColor: Color(0xFF42A5F5), label: 'Fibre/ADSL'),
        ],
      ),
    );
  }

  // ─── PETITES ACTIONS (4 boutons) ───────────────────────────────────────────

  Widget _buildSmallActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _SmallBtn(
            child: const Icon(Icons.live_tv, color: Colors.amber, size: 30),
            label: 'LIVE TV',
          ),
          _SmallBtn(
            child: Icon(Icons.smartphone, color: Colors.purple.shade300, size: 28),
            label: 'Pass\nInternet',
          ),
          _SmallBtn(
            child: const Text('5G',
                style: TextStyle(color: Color(0xFF4488FF), fontSize: 22, fontWeight: FontWeight.w900)),
            label: '5G',
          ),
          const _SmallBtn(
            child: Icon(Icons.apps, color: _orange, size: 30),
            label: 'Voir plus',
          ),
        ],
      ),
    );
  }

  // ─── BANNER ────────────────────────────────────────────────────────────────

  Widget _buildBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 120,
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
                    style: TextStyle(
                        color: Color(0xFFFFDD00), fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -1)),
                Container(
                  color: Colors.red,
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  child: const Text('1000F 5Go',
                      style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 8,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _dot(active: false),
                const SizedBox(width: 6),
                _dot(active: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── CARTE APPEL ───────────────────────────────────────────────────────────

  Widget _buildCallCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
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
            decoration: BoxDecoration(
              border: Border.all(color: Colors.green, width: 2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.phone, color: Colors.green, size: 22),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('78 954 43 10',
                  style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 3),
              Text('Mon numéro principal', style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, color: _orange, size: 16),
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

class _LargeBtn extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  const _LargeBtn({required this.icon, required this.iconColor, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 90,
        decoration: BoxDecoration(
          color: _card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: iconColor, size: 32),
            const SizedBox(height: 6),
            Text(label,
                style: const TextStyle(color: Colors.white, fontSize: 11.5),
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _SmallBtn extends StatelessWidget {
  final Widget child;
  final String label;
  const _SmallBtn({required this.child, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 74,
          height: 74,
          decoration: BoxDecoration(
            color: _card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _border),
          ),
          child: Center(child: child),
        ),
        const SizedBox(height: 7),
        Text(label,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 11.5)),
      ],
    );
  }
}
