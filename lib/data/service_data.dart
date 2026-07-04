import '../models/service_model.dart';

final List<ServiceCategory> serviceCategories = [
  ServiceCategory(
    name: "kitchen Cleaning",
    image: "assets/images/kitchen.png",
    services: [
      ServiceItem(name: "Stove Cleaning", price: 299),
      ServiceItem(name: "Chimney Cleaning", price: 799),
      ServiceItem(name: "Fan Cleaning", price: 100),
      ServiceItem(name: "Window Cleaning", price: 249),
      ServiceItem(name: "Cupboard Cleaning", price: 799),
      ServiceItem(name: "Floor Mopping", price: 200),
    ],
  ),
  ServiceCategory(
    name: "Repairing",
    image: "assets/images/repair.png",
    services: [
      ServiceItem(name: "Mixi Repair", price: 250),
      ServiceItem(name: "Washing Machine Repair", price: 499),
      ServiceItem(name: "AC Repair", price: 699),
      ServiceItem(name: "Chimney Repair", price: 599),
      ServiceItem(name: "Small Carpentry Works", price: 399),
    ],
  ),
  ServiceCategory(
    name: "Washing",
    image: "assets/images/washing.png",
    services: [
      ServiceItem(name: "Dry Cloth Washing", price: 199),
      ServiceItem(name: "Car Washing", price: 999),
      ServiceItem(name: "Bike Washing", price: 200),
    ],
  ),
  ServiceCategory(
    name: "Acting Driver",
    image: "assets/images/driver.png",
    services: [
      ServiceItem(name: "Automatic Car Driver", price:199 ),
      ServiceItem(name: "Manual Car Driver", price: 250),
    ],
  ),
];
