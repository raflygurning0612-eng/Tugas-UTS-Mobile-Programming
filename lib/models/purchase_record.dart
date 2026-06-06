import 'laptop.dart';

class PurchaseRecord {
  final List<Laptop> items;
  final String paymentMethod;
  final String deliveryAddress;
  final DateTime date;

  PurchaseRecord({
    required this.items,
    required this.paymentMethod,
    required this.deliveryAddress,
    required this.date,
  });
}