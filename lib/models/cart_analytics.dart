import 'laptop.dart';

class CartAnalytics {
  final List<Laptop> items;

  const CartAnalytics(this.items);

  bool get isEmpty => items.isEmpty;
  int get count => items.length;

  int get total => items.fold(0, (sum, e) => sum + e.priceNum);

  double get average => isEmpty ? 0 : total / count;

  Laptop? get mostExpensive => isEmpty
      ? null
      : items.reduce((a, b) => a.priceNum > b.priceNum ? a : b);

  Laptop? get cheapest => isEmpty
      ? null
      : items.reduce((a, b) => a.priceNum < b.priceNum ? a : b);

  String get formattedTotal => _fmt(total);
  String get formattedAverage => _fmt(average.round());

  String _fmt(int n) {
    final s = n.toString();
    final buf = StringBuffer('Rp ');
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}