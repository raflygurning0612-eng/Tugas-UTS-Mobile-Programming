import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/app_data.dart';
import '../models/models.dart';
import '../widgets/shared_widgets.dart';

class AddCustomProductPage extends StatefulWidget {
  const AddCustomProductPage({super.key});

  @override
  State<AddCustomProductPage> createState() => _AddCustomProductPageState();
}

class _AddCustomProductPageState extends State<AddCustomProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  static final _safeName = RegExp(r"^[a-zA-Z0-9 \-_'./()]+$");
  static final _safeDesc = RegExp(r'^[^<>{};]+$');

  @override
  void dispose() {
    _nameCtrl.dispose();
    _priceCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final priceRaw =
          int.tryParse(_priceCtrl.text.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
      final newLaptop = Laptop(
        name: _nameCtrl.text.trim(),
        image: '',
        priceNum: priceRaw,
        description: _descCtrl.text.trim(),
        isCustom: true,
      );
      setState(() => laptops.add(newLaptop));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Produk kustom berhasil ditambahkan ✓'),
          backgroundColor: Color(0xFF00897B),
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Tambah Barang Kustom'),
        backgroundColor: const Color(0xFF1F1F1F),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionLabel('Informasi Produk'),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _nameCtrl,
                  style: const TextStyle(color: Colors.white),
                  maxLength: 60,
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(
                        RegExp(r'[<>{};"\\/]')),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Nama Produk *',
                    hintText: 'Contoh: Acer Nitro 5',
                    prefixIcon: Icon(Icons.laptop),
                    border: OutlineInputBorder(),
                    counterStyle: TextStyle(color: Colors.white38),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Nama produk tidak boleh kosong';
                    }
                    if (v.trim().length < 3) {
                      return 'Nama produk minimal 3 karakter';
                    }
                    if (!_safeName.hasMatch(v.trim())) {
                      return 'Nama produk mengandung karakter tidak valid';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _priceCtrl,
                  style: const TextStyle(color: Colors.white),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(12),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Harga (Rp) *',
                    hintText: 'Contoh: 15000000',
                    prefixIcon: Icon(Icons.price_change),
                    prefixText: 'Rp  ',
                    prefixStyle: TextStyle(color: Color(0xFF00BFA5)),
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Harga tidak boleh kosong';
                    }
                    final n =
                    int.tryParse(v.replaceAll(RegExp(r'[^0-9]'), ''));
                    if (n == null || n <= 0) {
                      return 'Harga harus berupa angka positif';
                    }
                    if (n < 100000) return 'Harga minimal Rp 100.000';
                    if (n > 999999999) return 'Harga terlalu besar';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _descCtrl,
                  style: const TextStyle(color: Colors.white),
                  maxLines: 4,
                  maxLength: 300,
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(RegExp(r'[<>{};]')),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Deskripsi Produk *',
                    hintText: 'Tulis spesifikasi singkat produk ini...',
                    prefixIcon: Icon(Icons.description),
                    border: OutlineInputBorder(),
                    counterStyle: TextStyle(color: Colors.white38),
                    alignLabelWithHint: true,
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Deskripsi tidak boleh kosong';
                    }
                    if (v.trim().length < 10) {
                      return 'Deskripsi minimal 10 karakter';
                    }
                    if (!_safeDesc.hasMatch(v.trim())) {
                      return 'Deskripsi mengandung karakter tidak diizinkan';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 28),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: _submit,
                    icon: const Icon(Icons.add_circle_outline),
                    label: const Text('Tambahkan ke Katalog',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00897B),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}