class ServiceItem {
  final String name;
  final int price;

  ServiceItem({
    required this.name,
    required this.price,
  });
}

class ServiceCategory {
  final String name;
  final String image;
  final List<ServiceItem> services;

  ServiceCategory({
    required this.name,
    required this.image,
    required this.services,
  });
}
