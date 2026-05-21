import 'package:flutter/material.dart';

const _orange = Color(0xFFFF6600);
const _bg = Color(0xFF0D0D0D);
const _card = Color(0xFF1A1A1A);
const _border = Color(0xFF2D2D2D);

enum _TxType { sent, received, payment }

class _TxItem {
  final _TxType type;
  final String name;
  final String desc;
  final int amount;
  final String time;
  const _TxItem({required this.type, required this.name, required this.desc, required this.amount, required this.time});
}

class _TxGroup {
  final String date;
  final List<_TxItem> items;
  const _TxGroup({required this.date, required this.items});
}

class HistoriqueScreen extends StatefulWidget {
  const HistoriqueScreen({super.key});

  @override
  State<HistoriqueScreen> createState() => _HistoriqueScreenState();
}

class _HistoriqueScreenState extends State<HistoriqueScreen> {
  int _filterIndex = 0;
  static const _filters = ['Tous', 'Envois', 'Reçus', 'Paiements'];

  static const _groups = [
    _TxGroup(date: '23 Mar 2026', items: [
      _TxItem(type: _TxType.received, name: 'Jean Paul KINDO', desc: 'Transfert reçu', amount: 15000, time: '14:32'),
      _TxItem(type: _TxType.sent, name: 'Marie DIALLO', desc: 'Transfert envoyé', amount: -5000, time: '10:15'),
    ]),
    _TxGroup(date: '22 Mar 2026', items: [
      _TxItem(type: _TxType.payment, name: 'Pass Internet 5Go', desc: 'Achat de pass', amount: -1000, time: '18:45'),
      _TxItem(type: _TxType.received, name: 'CHRISTILYNE KINGA', desc: 'Rechargement', amount: 50000, time: '09:00'),
    ]),
    _TxGroup(date: '20 Mar 2026', items: [
      _TxItem(type: _TxType.sent, name: 'Alioune FALL', desc: 'Transfert envoyé', amount: -20000, time: '16:22'),
      _TxItem(type: _TxType.payment, name: 'Boutique Orange', desc: 'Achat crédit', amount: -2500, time: '11:30'),
    ]),
    _TxGroup(date: '18 Mar 2026', items: [
      _TxItem(type: _TxType.received, name: 'KOUASSI Konan', desc: 'Transfert reçu', amount: 10000, time: '20:10'),
      _TxItem(type: _TxType.payment, name: 'Canal+', desc: 'Abonnement mensuel', amount: -8000, time: '08:30'),
    ]),
    _TxGroup(date: '15 Mar 2026', items: [
      _TxItem(type: _TxType.received, name: 'Agence Orange Lomé', desc: 'Dépôt agence', amount: 100000, time: '11:00'),
      _TxItem(type: _TxType.sent, name: 'Fatou CAMARA', desc: 'Transfert envoyé', amount: -30000, time: '15:45'),
    ]),
    _TxGroup(date: '12 Mar 2026', items: [
      _TxItem(type: _TxType.payment, name: 'MaxIt TV', desc: 'Abonnement TV', amount: -5000, time: '09:20'),
      _TxItem(type: _TxType.sent, name: 'Kofi MENSAH', desc: 'Transfert envoyé', amount: -12000, time: '14:00'),
    ]),
    _TxGroup(date: '08 Mar 2026', items: [
      _TxItem(type: _TxType.received, name: 'Awa TRAORE', desc: 'Transfert reçu', amount: 25000, time: '17:55'),
    ]),
  ];

  List<_TxGroup> get _filtered {
    if (_filterIndex == 0) return _groups;
    final type = [null, _TxType.sent, _TxType.received, _TxType.payment][_filterIndex]!;
    return _groups
        .map((g) => _TxGroup(date: g.date, items: g.items.where((i) => i.type == type).toList()))
        .where((g) => g.items.isNotEmpty)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Historique', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: _border),
        ),
      ),
      body: Column(
        children: [
          // ── Filtres
          Container(
            height: 48,
            color: _bg,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: _filters.length,
              itemBuilder: (_, i) {
                final selected = i == _filterIndex;
                return GestureDetector(
                  onTap: () => setState(() => _filterIndex = i),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
                    decoration: BoxDecoration(
                      color: selected ? _orange : _card,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: selected ? _orange : _border),
                    ),
                    child: Text(
                      _filters[i],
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
          ),
          Container(height: 1, color: _border),
          // ── Liste
          Expanded(
            child: _filtered.isEmpty
                ? Center(child: Text('Aucune transaction', style: TextStyle(color: Colors.grey.shade600, fontSize: 14)))
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 20),
                    itemCount: _filtered.length,
                    itemBuilder: (_, i) => _buildGroup(_filtered[i]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroup(_TxGroup group) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(group.date,
              style: TextStyle(color: Colors.grey.shade500, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 0.5)),
        ),
        ...group.items.map(_buildItem),
      ],
    );
  }

  Widget _buildItem(_TxItem item) {
    final isPositive = item.amount > 0;
    final amountStr = isPositive ? '+${_fmt(item.amount)} CFA' : '-${_fmt(item.amount.abs())} CFA';
    final amountColor = isPositive ? Colors.green.shade400 : _orange;

    final (IconData iconData, Color iconBg) = switch (item.type) {
      _TxType.received => (Icons.arrow_downward, const Color(0xFF1B5E20)),
      _TxType.sent => (Icons.arrow_upward, const Color(0xFFE65100)),
      _TxType.payment => (Icons.receipt_long, const Color(0xFF0D47A1)),
    };

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _border),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(iconData, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name,
                    style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 3),
                Text(item.desc, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amountStr, style: TextStyle(color: amountColor, fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: 3),
              Text(item.time, style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  String _fmt(int n) {
    final s = n.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(' ');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}
