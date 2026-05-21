import 'package:flutter/material.dart';

const _orange = Color(0xFFFF6600);
const _card = Color(0xFF1A1A1A);
const _border = Color(0xFF2D2D2D);

class OrangeBankScreen extends StatelessWidget {
  final VoidCallback onMenuTap;
  const OrangeBankScreen({super.key, required this.onMenuTap});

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
                const SizedBox(height: 12),
                _buildAccountCard(),
                const SizedBox(height: 20),
                _buildServicesGrid(),
                const SizedBox(height: 20),
                _buildRecentOps(),
                const SizedBox(height: 20),
                _buildInfoBanner(),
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
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1)),
              ],
            ),
          ),
          const Spacer(),
          Row(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(color: _orange, shape: BoxShape.circle),
                child: const Center(
                  child: Text('OB',
                      style: TextStyle(
                          color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 8),
              const Text('Orange Bank',
                  style: TextStyle(
                      color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.notifications_outlined, color: Colors.white, size: 26),
        ],
      ),
    );
  }

  // ─── CARTE COMPTE ──────────────────────────────────────────────────────────

  Widget _buildAccountCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFFCC4400), Color(0xFFFF6600)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('Compte Orange Bank',
                  style: TextStyle(color: Colors.white70, fontSize: 12)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text('Principal',
                    style: TextStyle(color: Colors.white, fontSize: 11)),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Row(
            children: [
              Icon(Icons.visibility_off_outlined, color: Colors.white70, size: 18),
              SizedBox(width: 8),
              Text('••• ••• CFA',
                  style: TextStyle(
                      color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 2)),
            ],
          ),
          const SizedBox(height: 4),
          const Text('Solde disponible',
              style: TextStyle(color: Colors.white60, fontSize: 11)),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.credit_card, color: Colors.white70, size: 16),
              const SizedBox(width: 6),
              Text('OB •••• •••• •••• 4821',
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8), fontSize: 12, letterSpacing: 1)),
              const Spacer(),
              const Text('CHRISTILYNE K.',
                  style: TextStyle(color: Colors.white70, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  // ─── GRILLE SERVICES ───────────────────────────────────────────────────────

  Widget _buildServicesGrid() {
    const services = [
      _Service(icon: Icons.swap_horiz, label: 'Virement', color: Color(0xFF1565C0)),
      _Service(icon: Icons.savings_outlined, label: 'Épargne', color: Color(0xFF2E7D32)),
      _Service(icon: Icons.account_balance_outlined, label: 'Crédit', color: Color(0xFF6A1B9A)),
      _Service(icon: Icons.receipt_outlined, label: 'Relevé', color: Color(0xFFE65100)),
      _Service(icon: Icons.contactless_outlined, label: 'Paiement', color: Color(0xFF00695C)),
      _Service(icon: Icons.bar_chart_outlined, label: 'Analyse', color: Color(0xFF37474F)),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Services',
              style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: services.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.05,
            ),
            itemBuilder: (_, i) => _buildServiceTile(services[i]),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceTile(_Service s) {
    return Container(
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: s.color, borderRadius: BorderRadius.circular(12)),
            child: Icon(s.icon, color: Colors.white, size: 22),
          ),
          const SizedBox(height: 8),
          Text(s.label,
              style: const TextStyle(color: Colors.white, fontSize: 12),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }

  // ─── OPÉRATIONS RÉCENTES ───────────────────────────────────────────────────

  Widget _buildRecentOps() {
    const ops = [
      _BankOp(
          icon: Icons.arrow_downward,
          iconBg: Color(0xFF1B5E20),
          name: 'Virement reçu',
          desc: 'De KOUASSI Konan',
          amount: '+75 000 CFA',
          date: '28 Mar 2026',
          positive: true),
      _BankOp(
          icon: Icons.arrow_upward,
          iconBg: Color(0xFFBF360C),
          name: 'Virement émis',
          desc: 'Vers Orange Money',
          amount: '-50 000 CFA',
          date: '25 Mar 2026',
          positive: false),
      _BankOp(
          icon: Icons.receipt_long,
          iconBg: Color(0xFF0D47A1),
          name: 'Prélèvement',
          desc: 'Abonnement mensuel',
          amount: '-15 000 CFA',
          date: '20 Mar 2026',
          positive: false),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('Dernières opérations',
                  style: TextStyle(
                      color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
              const Spacer(),
              Text('Tout voir',
                  style: TextStyle(
                      color: _orange, fontSize: 13, fontWeight: FontWeight.w500)),
              const SizedBox(width: 4),
              const Icon(Icons.arrow_forward_ios, color: _orange, size: 11),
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
                for (int i = 0; i < ops.length; i++) ...[
                  if (i > 0) Container(height: 1, color: _border),
                  _buildOpItem(ops[i]),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOpItem(_BankOp op) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: op.iconBg, shape: BoxShape.circle),
            child: Icon(op.icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(op.name,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(op.desc,
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(op.amount,
                  style: TextStyle(
                      color: op.positive ? Colors.green.shade400 : _orange,
                      fontSize: 13,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(op.date,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  // ─── BANNIÈRE INFO ─────────────────────────────────────────────────────────

  Widget _buildInfoBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _orange.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: _orange, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.shield_outlined, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Compte sécurisé',
                    style: TextStyle(
                        color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                SizedBox(height: 3),
                Text('Vos fonds sont garantis et protégés par Orange Bank.',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── DATA CLASSES ─────────────────────────────────────────────────────────────

class _Service {
  final IconData icon;
  final String label;
  final Color color;
  const _Service({required this.icon, required this.label, required this.color});
}

class _BankOp {
  final IconData icon;
  final Color iconBg;
  final String name;
  final String desc;
  final String amount;
  final String date;
  final bool positive;
  const _BankOp(
      {required this.icon,
      required this.iconBg,
      required this.name,
      required this.desc,
      required this.amount,
      required this.date,
      required this.positive});
}
