import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../models/models.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Histori Pembelian'),
        backgroundColor: const Color(0xFF1F1F1F),
      ),
      body: SafeArea(
        child: purchaseHistory.isEmpty
            ? const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.receipt_long, size: 80, color: Colors.white24),
              SizedBox(height: 16),
              Text('Belum ada histori pembelian',
                  style:
                  TextStyle(color: Colors.white54, fontSize: 16)),
            ],
          ),
        )
            : ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: purchaseHistory.length,
          itemBuilder: (context, index) {
            final record = purchaseHistory[
            purchaseHistory.length - 1 - index];
            final dateStr =
                '${record.date.day}/${record.date.month}/${record.date.year}'
                '  ${record.date.hour.toString().padLeft(2, '0')}:'
                '${record.date.minute.toString().padLeft(2, '0')}';
            final total =
                CartAnalytics(record.items).formattedTotal;

            return _HistoryCard(
              record: record,
              dateStr: dateStr,
              total: total,
            );
          },
        ),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final PurchaseRecord record;
  final String dateStr;
  final String total;

  const _HistoryCard({
    required this.record,
    required this.dateStr,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                  colors: [Color(0xFF00897B), Color(0xFF004D40)]),
              borderRadius:
              BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle,
                    color: Colors.white, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'via ${record.paymentMethod} • $dateStr',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13),
                  ),
                ),
              ],
            ),
          ),

          if (record.deliveryAddress.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: Row(
                children: [
                  const Icon(Icons.location_on,
                      color: Color(0xFF00BFA5), size: 14),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      record.deliveryAddress,
                      style: const TextStyle(
                          color: Colors.white54, fontSize: 11),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),

          ...record.items.map((laptop) => _HistoryItemRow(laptop: laptop)),

          const Divider(color: Colors.white12, height: 1),

          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${record.items.length} item',
                    style: const TextStyle(
                        color: Colors.white54, fontSize: 12)),
                Text('Total: $total',
                    style: const TextStyle(
                        color: Color(0xFF00BFA5),
                        fontWeight: FontWeight.bold,
                        fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryItemRow extends StatelessWidget {
  final Laptop laptop;

  const _HistoryItemRow({required this.laptop});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: laptop.isCustom
                ? Container(
                width: 72,
                height: 72,
                color: const Color(0xFF2A2A2A),
                child: const Icon(Icons.devices_other,
                    color: Colors.white24))
                : Image.network(
              laptop.image,
              width: 72,
              height: 72,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  width: 72,
                  height: 72,
                  color: const Color(0xFF2A2A2A),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF00897B),
                      strokeWidth: 2,
                    ),
                  ),
                );
              },
              errorBuilder: (_, __, ___) => Container(
                  width: 72,
                  height: 72,
                  color: const Color(0xFF2A2A2A),
                  child:
                  const Icon(Icons.laptop, color: Colors.white24)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(laptop.name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14)),
                const SizedBox(height: 4),
                Text(laptop.price,
                    style: const TextStyle(
                        color: Color(0xFF00BFA5),
                        fontWeight: FontWeight.w600,
                        fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}