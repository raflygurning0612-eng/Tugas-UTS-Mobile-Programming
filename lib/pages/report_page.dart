import 'package:flutter/material.dart';
import '../models/models.dart';
import '../data/app_data.dart';
import '../widgets/shared_widgets.dart';
import 'home_page.dart';

class ReportPage extends StatefulWidget {
  final CartAnalytics? analytics;
  final bool fromPayment;

  const ReportPage({
    super.key,
    this.analytics,
    this.fromPayment = false,
  });

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animCtrl;
  late Animation<double> _barAnim;

  CartAnalytics get _effectiveAnalytics {
    if (widget.analytics != null && !widget.analytics!.isEmpty) {
      return widget.analytics!;
    }
    if (lastPurchaseRecord != null) {
      return CartAnalytics(lastPurchaseRecord!.items);
    }
    return CartAnalytics(const []);
  }

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _barAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutCubic);
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Laporan Belanja'),
        backgroundColor: const Color(0xFF1F1F1F),
        leading: widget.fromPayment
            ? IconButton(
          icon: const Icon(Icons.home_outlined, color: Colors.white),
          onPressed: () => Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const HomePage()),
                (r) => false,
          ),
        )
            : null,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.analytics_outlined, color: Color(0xFF00BFA5)),
          ),
        ],
      ),
      body: SafeArea(
        child: _effectiveAnalytics.isEmpty
            ? const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.bar_chart, size: 64, color: Colors.white24),
              SizedBox(height: 16),
              Text('Keranjang masih kosong.',
                  style:
                  TextStyle(color: Colors.white54, fontSize: 16)),
              SizedBox(height: 8),
              Text('Tambahkan produk untuk melihat laporan.',
                  style:
                  TextStyle(color: Colors.white30, fontSize: 13)),
            ],
          ),
        )
            : SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00897B), Color(0xFF004D40)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('📊 Ringkasan Belanja Kamu',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Text(
                      'Kamu memilih ${_effectiveAnalytics.count} laptop dengan '
                          'total belanja ${_effectiveAnalytics.formattedTotal}. '
                          'Rata-rata harga per item adalah ${_effectiveAnalytics.formattedAverage}. '
                          '${_effectiveAnalytics.count > 1 ? "Laptop termahal yang kamu pilih adalah ${_effectiveAnalytics.mostExpensive!.name}, "
                          'sementara yang paling terjangkau adalah ${_effectiveAnalytics.cheapest!.name}.' : ''}',
                      style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.6),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              const SectionLabel('Detail Statistik'),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      icon: Icons.shopping_cart,
                      label: 'Jumlah Item',
                      value: '${_effectiveAnalytics.count}',
                      color: const Color(0xFF00897B),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      icon: Icons.account_balance_wallet,
                      label: 'Total Belanja',
                      value: _effectiveAnalytics.formattedTotal,
                      color: const Color(0xFF1565C0),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      icon: Icons.calculate,
                      label: 'Rata-rata Harga',
                      value: _effectiveAnalytics.formattedAverage,
                      color: const Color(0xFF6A1B9A),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Distribusi Harga',
                              style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 11)),
                          const SizedBox(height: 8),
                          ..._effectiveAnalytics.items.map((lap) {
                            final ratio = _effectiveAnalytics.total == 0
                                ? 0.0
                                : lap.priceNum / _effectiveAnalytics.total;
                            return Padding(
                              padding:
                              const EdgeInsets.only(bottom: 6),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    lap.name,
                                    style: const TextStyle(
                                        color: Colors.white38,
                                        fontSize: 9),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2),
                                  LayoutBuilder(
                                    builder: (ctx, constraints) =>
                                        Stack(
                                          children: [
                                            Container(
                                              height: 6,
                                              width: constraints.maxWidth,
                                              decoration: BoxDecoration(
                                                color: Colors.white10,
                                                borderRadius:
                                                BorderRadius.circular(
                                                    4),
                                              ),
                                            ),
                                            Container(
                                              height: 6,
                                              width: constraints.maxWidth *
                                                  ratio,
                                              decoration: BoxDecoration(
                                                color: const Color(
                                                    0xFF00897B),
                                                borderRadius:
                                                BorderRadius.circular(
                                                    4),
                                              ),
                                            ),
                                          ],
                                        ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              if (_effectiveAnalytics.count > 1) ...[
                const SectionLabel('Sorotan Harga'),
                const SizedBox(height: 12),
                HighlightTile(
                  label: '🏆 Termahal',
                  laptop: _effectiveAnalytics.mostExpensive!,
                  color: const Color(0xFFFFB300),
                ),
                const SizedBox(height: 10),
                HighlightTile(
                  label: '💚 Termurah',
                  laptop: _effectiveAnalytics.cheapest!,
                  color: const Color(0xFF00897B),
                ),
                const SizedBox(height: 20),
              ],

              const SectionLabel('📊 Grafik Perbandingan Harga'),
              const SizedBox(height: 12),
              _buildBarChart(),
              const SizedBox(height: 20),

              const SectionLabel('Semua Item di Keranjang'),
              const SizedBox(height: 12),
              ..._effectiveAnalytics.items.asMap().entries.map((e) {
                final i = e.key;
                final lap = e.value;
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: const BoxDecoration(
                          color: Color(0xFF00897B),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text('${i + 1}',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: lap.isCustom
                            ? Container(
                            width: 72,
                            height: 72,
                            color: const Color(0xFF2A2A2A),
                            child: const Icon(Icons.devices_other,
                                color: Colors.white24))
                            : Image.network(
                          lap.image,
                          width: 72,
                          height: 72,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                              width: 72,
                              height: 72,
                              color: const Color(0xFF2A2A2A),
                              child: const Icon(Icons.laptop,
                                  color: Colors.white24)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(lap.name,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14)),
                            const SizedBox(height: 4),
                            Text(lap.price,
                                style: const TextStyle(
                                    color: Color(0xFF00BFA5),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildBarChart() {
    final items = _effectiveAnalytics.items;
    if (items.isEmpty) return const SizedBox.shrink();

    final maxPrice = items.map((e) => e.priceNum).reduce((a, b) => a > b ? a : b);

    final barColors = [
      const Color(0xFF00897B),
      const Color(0xFF1565C0),
      const Color(0xFF6A1B9A),
      const Color(0xFFE65100),
      const Color(0xFF00838F),
    ];

    return AnimatedBuilder(
      animation: _barAnim,
      builder: (context, _) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Perbandingan harga per laptop',
                style: TextStyle(color: Colors.white54, fontSize: 11),
              ),
              const SizedBox(height: 16),
              ...items.asMap().entries.map((entry) {
                final i = entry.key;
                final lap = entry.value;
                final ratio = maxPrice == 0
                    ? 0.0
                    : (lap.priceNum / maxPrice) * _barAnim.value;
                final color = barColors[i % barColors.length];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              lap.name,
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 12),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            lap.price,
                            style: TextStyle(
                                color: color,
                                fontSize: 11,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      LayoutBuilder(
                        builder: (ctx, constraints) => Stack(
                          children: [
                            Container(
                              height: 10,
                              width: constraints.maxWidth,
                              decoration: BoxDecoration(
                                color: Colors.white10,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            Container(
                              height: 10,
                              width: constraints.maxWidth * ratio,
                              decoration: BoxDecoration(
                                color: color,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }
}