import 'package:flutter/material.dart';

import '../models/service_model.dart';
import '../screens/booking_screen.dart';


class CategoryCard extends StatelessWidget {
  final ServiceCategory category;

  const CategoryCard({
    super.key,
    required this.category,
  });

  IconData _getCategoryIcon(String categoryName) {
    switch (categoryName) {
      case "Kitchen Cleaning":
        return Icons.kitchen;
      case "Repair Service":
        return Icons.handyman;
      case "Washing Service":
        return Icons.local_laundry_service;
      case "Active Driver Service":
        return Icons.drive_eta;
      default:
        return Icons.home_repair_service;
    }
  }

  Color _getCategoryColor(String categoryName) {
    switch (categoryName) {
      case "Kitchen Cleaning":
        return Colors.orange.shade100;
      case "Repair Service":
        return Colors.blue.shade100;
      case "Washing Service":
        return Colors.green.shade100;
      case "Active Driver Service":
        return Colors.purple.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BookingScreen(
                category: category,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: _getCategoryColor(category.name),
                child: Icon(
                  _getCategoryIcon(category.name),
                  size: 34,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "${category.services.length} Services Available",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.arrow_forward_ios,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}