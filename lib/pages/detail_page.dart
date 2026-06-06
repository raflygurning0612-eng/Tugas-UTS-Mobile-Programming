import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../models/models.dart';

class DetailPage extends StatefulWidget {
  final Laptop laptop;

  const DetailPage({super.key, required this.laptop});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool _inCart = false;

  @override
  void initState() {
    super.initState();
    _inCart = cart.contains(widget.laptop);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.laptop.name)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: widget.laptop.isCustom
                        ? Container(
                      height: 220,
                      width: double.infinity,
                      color: const Color(0xFF2A2A2A),
                      child: const Icon(Icons.devices_other,
                          size: 80, color: Colors.white24),
                    )
                        : Image.network(
                      widget.laptop.image,
                      height: 280,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          height: 280,
                          color: const Color(0xFF2A2A2A),
                          child: Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                                  : null,
                              color: const Color(0xFF00897B),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Text(widget.laptop.name,
                    style: const TextStyle(
                        fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(widget.laptop.price,
                    style: const TextStyle(
                        fontSize: 22,
                        color: Color(0xFF00897B),
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),

                Text(widget.laptop.description,
                    style: const TextStyle(fontSize: 15, height: 1.6)),

                if (widget.laptop.isCustom)
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00897B).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: const Color(0xFF00897B).withOpacity(0.4)),
                    ),
                    child: const Text('Produk Kustom',
                        style: TextStyle(
                            color: Color(0xFF00BFA5), fontSize: 12)),
                  ),
                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: _inCart
                        ? null
                        : () {
                      setState(() {
                        cart.add(widget.laptop);
                        _inCart = true;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              '${widget.laptop.name} ditambahkan ke keranjang ✓'),
                          backgroundColor: const Color(0xFF00897B),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    icon: Icon(
                        _inCart ? Icons.check : Icons.add_shopping_cart),
                    label: Text(
                        _inCart
                            ? 'Sudah di Keranjang'
                            : 'Tambah ke Keranjang',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _inCart
                          ? Colors.grey.shade700
                          : const Color(0xFF00897B),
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