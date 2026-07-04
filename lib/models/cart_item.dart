class CartItem {
  final String category;
  final String service;
 final String issue;
  final String address;
  final String date;
  final String time;
  final int price;
  final String? image;

  CartItem({
    required this.category,
    required this.service,
    required this.issue,
    required this.address,
    required this.date,
    required this.time,
    required this.price,
    this.image,
  });
}
