import 'package:flutter/material.dart';
import '../widgets/shared_widgets.dart';
import 'home_page.dart';
import 'report_page.dart';

class PaymentPage extends StatefulWidget {
  final String paymentMethod;

  const PaymentPage({
    super.key,
    required this.paymentMethod,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));
    _scaleAnim = CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut);
    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  IconData get _methodIcon {
    switch (widget.paymentMethod) {
      case 'QRIS':
        return Icons.qr_code_2;
      case 'E-Wallet':
        return Icons.account_balance_wallet;
      case 'Transfer Bank':
        return Icons.account_balance;
      default:
        return Icons.delivery_dining;
    }
  }

  void _backToHome() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
          (r) => false,
    );
  }

  void _viewReport() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const ReportPage(fromPayment: true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateStr =
        '${now.day}/${now.month}/${now.year}  ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F0F0F), Color(0xFF0D2B22)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 12),
                child: Row(
                  children: [
                    const Spacer(),
                    TextButton(
                      onPressed: _backToHome,
                      child: const Text('Tutup',
                          style: TextStyle(color: Colors.white54)),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      ScaleTransition(
                        scale: _scaleAnim,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF00897B),
                                Color(0xFF004D40)
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                  color: const Color(0xFF00897B)
                                      .withOpacity(0.4),
                                  blurRadius: 30,
                                  offset: const Offset(0, 8))
                            ],
                          ),
                          child: const Icon(Icons.check_rounded,
                              color: Colors.white, size: 52),
                        ),
                      ),
                      const SizedBox(height: 24),

                      FadeTransition(
                        opacity: _fadeAnim,
                        child: const Text('Pembayaran Berhasil!',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 8),
                      FadeTransition(
                        opacity: _fadeAnim,
                        child: const Text(
                            'Pesanan kamu sedang diproses 🎉',
                            style: TextStyle(
                                color: Colors.white54, fontSize: 14)),
                      ),
                      const SizedBox(height: 36),

                      FadeTransition(
                        opacity: _fadeAnim,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1C1C2E),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.07)),
                          ),
                          child: Column(
                            children: [
                              DetailRow(
                                  label: 'Status',
                                  value: 'Berhasil',
                                  valueColor: const Color(0xFF00BFA5)),
                              const Divider(color: Colors.white10, height: 24),
                              DetailRow(
                                  label: 'Metode Pembayaran',
                                  value: widget.paymentMethod,
                                  icon: _methodIcon),
                              const Divider(color: Colors.white10, height: 24),
                              DetailRow(
                                  label: 'Waktu', value: dateStr),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      if (widget.paymentMethod == 'QRIS')
                        _buildQrisInfo(),
                      if (widget.paymentMethod == 'Transfer Bank')
                        _buildBankInfo(),
                      if (widget.paymentMethod == 'COD')
                        _buildCodInfo(),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.fromLTRB(
                    24, 0, 24, MediaQuery.of(context).padding.bottom + 20),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton.icon(
                        onPressed: _viewReport,
                        icon: const Icon(Icons.bar_chart, size: 20),
                        label: const Text('Lihat Laporan Belanja',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00897B),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          elevation: 0,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: TextButton(
                        onPressed: _backToHome,
                        child: const Text('Kembali ke Beranda',
                            style: TextStyle(
                                color: Colors.white54, fontSize: 14)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQrisInfo() {
    return FadeTransition(
      opacity: _fadeAnim,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C2E),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: const Color(0xFF00897B).withOpacity(0.3)),
        ),
        child: const Column(
          children: [
            Icon(Icons.qr_code_2, color: Colors.white, size: 80),
            SizedBox(height: 12),
            Text('Scan QRIS untuk menyelesaikan pembayaran',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildBankInfo() {
    return FadeTransition(
      opacity: _fadeAnim,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C2E),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: const Color(0xFF00897B).withOpacity(0.3)),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Rekening Tujuan',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            BankRow(bank: 'BCA', norek: '1234 5678 9012'),
            BankRow(bank: 'Mandiri', norek: '9876 5432 1000'),
          ],
        ),
      ),
    );
  }

  Widget _buildCodInfo() {
    return FadeTransition(
      opacity: _fadeAnim,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C2E),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: const Color(0xFF00897B).withOpacity(0.3)),
        ),
        child: const Row(
          children: [
            Icon(Icons.delivery_dining,
                color: Color(0xFF00BFA5), size: 40),
            SizedBox(width: 14),
            Expanded(
              child: Text(
                'Siapkan uang tunai saat kurir tiba.',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}