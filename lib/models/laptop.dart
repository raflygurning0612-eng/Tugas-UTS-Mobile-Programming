class Laptop {
  final String name;
  final String image;
  final int priceNum;
  final String description;
  final bool isCustom;

  const Laptop({
    required this.name,
    required this.image,
    required this.priceNum,
    required this.description,
    this.isCustom = false,
  });

  String get price {
    final s = priceNum.toString();
    final buf = StringBuffer('Rp ');
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return buf.toString();
  }

  Laptop copyWith({
    String? name,
    String? image,
    int? priceNum,
    String? description,
    bool? isCustom,
  }) =>
      Laptop(
        name: name ?? this.name,
        image: image ?? this.image,
        priceNum: priceNum ?? this.priceNum,
        description: description ?? this.description,
        isCustom: isCustom ?? this.isCustom,
      );
}