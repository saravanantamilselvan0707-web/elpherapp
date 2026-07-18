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
    // 💡 TIP: Make sure strings match your model names exactly (e.g. "kitchen Cleaning")
    switch (categoryName.toLowerCase().trim()) {
      case "kitchen cleaning":
        return Icons.kitchen;
      case "repairing":
      case "repair service":
        return Icons.handyman;
      case "washing":
      case "washing service":
        return Icons.local_laundry_service;
      case "acting driver":
      case "active driver service":
        return Icons.drive_eta;
      default:
        return Icons.home_repair_service;
    }
  }

  Color _getCategoryColor(String categoryName) {
    // 🟢 UPDATED: Darkened/vibrant accent tints tailored for Dark Mode backgrounds
    switch (categoryName.toLowerCase().trim()) {
      case "kitchen cleaning":
        return const Color(0xFFFF9800).withOpacity(0.2); // Vibrant Amber tint
      case "repairing":
      case "repair service":
        return const Color(0xFF2196F3).withOpacity(0.2); // Vibrant Blue tint
      case "washing":
      case "washing service":
        return const Color(0xFF4CAF50).withOpacity(0.2); // Vibrant Green tint
      case "acting driver":
      case "active driver service":
        return const Color(0xFF9C27B0).withOpacity(0.2); // Vibrant Purple tint
      default:
        return Colors.white12;
    }
  }

  Color _getCategoryIconColor(String categoryName) {
    // 🟢 UPDATED: Vibrant foreground colors for the icons inside avatars
    switch (categoryName.toLowerCase().trim()) {
      case "kitchen cleaning":
        return const Color(0xFFFFB74D);
      case "repairing":
      case "repair service":
        return const Color(0xFF64B5F6);
      case "washing":
      case "washing service":
        return const Color(0xFF81C784);
      case "acting driver":
      case "active driver service":
        return const Color(0xFFBA68C8);
      default:
        return Colors.white70;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0, // Flat design looks cleaner in dark layouts
      margin: const EdgeInsets.symmetric(vertical: 10),
      // 🟢 UPDATED: Dark slate color for card surface container
      color: const Color(0xFF1E1E1E), 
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
                  color: _getCategoryIconColor(category.name),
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
                        // 🟢 UPDATED: Title typography shifted to clean white
                        color: Colors.white, 
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "${category.services.length} Services Available",
                      style: const TextStyle(
                        // 🟢 UPDATED: Muted light grey text for description readability
                        color: Colors.grey, 
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.arrow_forward_ios,
                size: 18,
                // 🟢 UPDATED: Arrow chevron icons changed to white
                color: Colors.white54, 
              ),
            ],
          ),
        ),
      ),
    );
  }
}
