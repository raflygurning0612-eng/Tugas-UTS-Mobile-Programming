import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/app_data.dart';
import '../models/models.dart';
import '../widgets/shared_widgets.dart';
import 'checkout_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaCtrl = TextEditingController();
  final _noHpCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();

  // Regex keamanan input
  static final _safeName = RegExp(r"^[a-zA-Z\s'\-\.]+$");
  static final _safePhone = RegExp(r'^[0-9]{9,13}$');
  static final _safeAddr = RegExp(r'^[^<>{};]+$');

  bool _addressSaved = false;

  CartAnalytics get _analytics => CartAnalytics(cart);

  @override
  void initState() {
    super.initState();
    // Pre-fill jika sudah pernah mengisi sebelumnya
    _namaCtrl.text = savedAddress['nama'] ?? '';
    _noHpCtrl.text = savedAddress['noHp'] ?? '';
    _alamatCtrl.text = savedAddress['alamat'] ?? '';
    _addressSaved = (savedAddress['nama'] ?? '').isNotEmpty;
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _noHpCtrl.dispose();
    _alamatCtrl.dispose();
    super.dispose();
  }

  void _removeItem(int index) {
    setState(() => cart.removeAt(index));
  }

  void _simpanAlamat() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        savedAddress['nama'] = _namaCtrl.text.trim();
        savedAddress['noHp'] = _noHpCtrl.text.trim();
        savedAddress['alamat'] = _alamatCtrl.text.trim();
        _addressSaved = true;
      });
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Alamat pengiriman tersimpan ✓'),
          backgroundColor: Color(0xFF00897B),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _goToCheckout() {
    if (cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Keranjang masih kosong!'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    if (!_addressSaved || (savedAddress['nama'] ?? '').isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lengkapi dan simpan alamat pengiriman terlebih dahulu!'),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CheckoutPage()),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: cart.isEmpty ? _buildEmpty() : _buildContent(),
            ),
            if (cart.isNotEmpty) _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0D3B2E), Color(0xFF0F2027)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.arrow_back_ios_new,
                  color: Colors.white, size: 18),
            ),
          ),
          const SizedBox(width: 14),
          const Text(
            'Keranjang Belanja',
            style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          // Badge jumlah item — update real-time via setState
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF00897B),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${cart.length} item',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.white24),
          SizedBox(height: 16),
          Text('Keranjang masih kosong',
              style: TextStyle(color: Colors.white54, fontSize: 16)),
          SizedBox(height: 8),
          Text('Tambahkan produk dari katalog',
              style: TextStyle(color: Colors.white30, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel('Produk di Keranjang'),
          const SizedBox(height: 12),
          ...List.generate(cart.length, (i) {
            return CartItemTile(
              item: cart[i],
              onRemove: () => _removeItem(i),
            );
          }),
          const SizedBox(height: 6),

          // Total ringkasan
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1C1C2E),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(0.06)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total',
                    style: TextStyle(color: Colors.white54, fontSize: 13)),
                Text(
                  _analytics.formattedTotal,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // ── Form Alamat Pengiriman ──────────────────────────────
          const SectionLabel('📍 Alamat Pengiriman'),
          const SizedBox(height: 6),
          const Text(
            'Isi dan simpan alamat sebelum checkout.',
            style: TextStyle(color: Colors.white38, fontSize: 12),
          ),
          const SizedBox(height: 14),

          Form(
            key: _formKey,
            child: Column(
              children: [
                // Nama penerima
                TextFormField(
                  controller: _namaCtrl,
                  style: const TextStyle(color: Colors.white),
                  maxLength: 60,
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(
                        RegExp(r'[<>{};"\\/0-9]')),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Nama Penerima *',
                    hintText: 'Contoh: Budi Santoso',
                    prefixIcon: Icon(Icons.person_outline),
                    border: OutlineInputBorder(),
                    counterStyle: TextStyle(color: Colors.white38),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Nama penerima tidak boleh kosong';
                    }
                    if (v.trim().length < 3) {
                      return 'Nama minimal 3 karakter';
                    }
                    if (!_safeName.hasMatch(v.trim())) {
                      return 'Nama hanya boleh huruf, spasi, tanda petik, atau titik';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),

                // Nomor HP
                TextFormField(
                  controller: _noHpCtrl,
                  style: const TextStyle(color: Colors.white),
                  keyboardType: TextInputType.phone,
                  maxLength: 13,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(13),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Nomor HP *',
                    hintText: 'Contoh: 08123456789',
                    prefixIcon: Icon(Icons.phone_outlined),
                    prefixText: '+62  ',
                    prefixStyle: TextStyle(color: Color(0xFF00BFA5)),
                    border: OutlineInputBorder(),
                    counterStyle: TextStyle(color: Colors.white38),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Nomor HP tidak boleh kosong';
                    }
                    final digits = v.replaceAll(RegExp(r'[^0-9]'), '');
                    if (digits.length < 9) {
                      return 'Nomor HP minimal 9 digit';
                    }
                    if (digits.length > 13) {
                      return 'Nomor HP maksimal 13 digit';
                    }
                    if (!_safePhone.hasMatch(digits)) {
                      return 'Nomor HP hanya boleh berisi angka';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),

                // Alamat lengkap
                TextFormField(
                  controller: _alamatCtrl,
                  style: const TextStyle(color: Colors.white),
                  maxLines: 4,
                  maxLength: 250,
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(RegExp(r'[<>{};]')),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Alamat Lengkap *',
                    hintText:
                    'Contoh: Jl. Merdeka No. 10, RT 02/RW 03, Depok, Jawa Barat 16411',
                    prefixIcon: Icon(Icons.location_on_outlined),
                    border: OutlineInputBorder(),
                    counterStyle: TextStyle(color: Colors.white38),
                    alignLabelWithHint: true,
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Alamat tidak boleh kosong';
                    }
                    if (v.trim().length < 10) {
                      return 'Alamat minimal 10 karakter';
                    }
                    if (v.trim().length > 250) {
                      return 'Alamat terlalu panjang (maks 250 karakter)';
                    }
                    if (!_safeAddr.hasMatch(v.trim())) {
                      return 'Alamat mengandung karakter tidak diizinkan';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Tombol simpan alamat
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: _simpanAlamat,
                    icon: Icon(
                      _addressSaved ? Icons.check_circle : Icons.save_outlined,
                      size: 18,
                    ),
                    label: Text(
                      _addressSaved ? 'Perbarui Alamat' : 'Simpan Alamat',
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _addressSaved
                          ? const Color(0xFF1565C0)
                          : const Color(0xFF00897B),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),

                // Indikator status alamat
                if (_addressSaved) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00897B).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: const Color(0xFF00897B).withOpacity(0.4)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle,
                            color: Color(0xFF00BFA5), size: 16),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Alamat tersimpan: ${savedAddress['nama']}, +62 ${savedAddress['noHp']}',
                            style: const TextStyle(
                                color: Color(0xFF00BFA5), fontSize: 12),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 16, 20, MediaQuery.of(context).padding.bottom + 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C2E),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, -4)),
        ],
      ),
      child: Row(
        children: [
          // Total & jumlah item
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${cart.length} item dipilih',
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
                const SizedBox(height: 2),
                Text(
                  _analytics.formattedTotal,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          // Tombol checkout
          SizedBox(
            height: 52,
            child: ElevatedButton.icon(
              onPressed: _goToCheckout,
              icon: const Icon(Icons.shopping_bag_outlined, size: 18),
              label: const Text('Checkout',
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00897B),
                foregroundColor: Colors.white,
                padding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18)),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}