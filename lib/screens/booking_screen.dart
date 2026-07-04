import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Required for checking login state

import '../models/service_model.dart';
import '../models/cart_item.dart';
import '../services/cart_service.dart';
import 'registration_screen.dart'; // Import your new registration screen
import 'payment_screen.dart';      // Import your new payment screen


class BookingScreen extends StatefulWidget {
  final ServiceCategory category;

  const BookingScreen({
    super.key,
    required this.category,
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final TextEditingController issueController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String? selectedService;
  int selectedPrice = 0;

  Future<void> pickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
      initialDate: DateTime.now(),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  Future<void> pickTime() async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  @override
  void dispose() {
    issueController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.name),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Select Service",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          DropdownButtonFormField<String>(
            value: selectedService,
            decoration: const InputDecoration(
              labelText: "Select Service",
              border: OutlineInputBorder(),
            ),
            items: widget.category.services.map((service) {
              return DropdownMenuItem<String>(
                value: service.name,
                child: Text("${service.name} - ₹${service.price}"),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedService = value;

                selectedPrice = widget.category.services
                    .firstWhere((item) => item.name == value)
                    .price;
              });
            },
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color.fromARGB(255, 76, 89, 175)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.currency_rupee,
                  color: Color.fromARGB(255, 175, 139, 76),
                ),
                const SizedBox(width: 8),
                Text(
                  "Service Price : ₹$selectedPrice",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 175, 76, 96),
                  ),
                ),
              ],
            ),
          ),

          // 1. Added acting driver minimum requirement text banner below container
          if (widget.category.name == "Acting Driver")
            const Padding(
              padding: EdgeInsets.only(top: 8.0, left: 4.0),
              child: Text(
                "*Minimum 5 hours booking required",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.redAccent,
                ),
              ),
            ),

          const SizedBox(height: 25),
          const Text(
            "Describe in detail",
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: issueController,
            maxLines: 5,
            decoration: const InputDecoration(
              hintText: "Explain your problem...",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 25),
          ElevatedButton.icon(
            onPressed: pickDate,
            icon: const Icon(Icons.calendar_today),
            label: Text(
              selectedDate == null
                  ? "Select Date"
                  : selectedDate.toString().split(" ")[0],
            ),
          ),
          const SizedBox(height: 15),
          ElevatedButton.icon(
            onPressed: pickTime,
            icon: const Icon(Icons.access_time),
            label: Text(
              selectedTime == null
                  ? "Select Time"
                  : selectedTime!.format(context),
            ),
          ),
          const SizedBox(height: 25),
          TextField(
            controller: addressController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: "Service Address",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            height: 55,
            child: ElevatedButton(
              onPressed: () {
                if (selectedService == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please select a service first."),
                    ),
                  );
                  return;
                }

                if (issueController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please enter the issue description."),
                    ),
                  );
                  return;
                }

                if (addressController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please enter the service address."),
                    ),
                  );
                  return;
                }

                // Step A: Save custom form variables into the service instance
                CartService.addItem(
                  CartItem(
                    category: widget.category.name,
                    service: selectedService!,
                    price: selectedPrice,
                    issue: issueController.text,
                    address: addressController.text,
                    date: selectedDate == null
                        ? "Not Selected"
                        : selectedDate.toString().split(" ")[0],
                    time: selectedTime == null
                        ? "Not Selected"
                        : selectedTime!.format(context),
                  ),
                );

                // Step B: Show success badge toast
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Service added to cart successfully."),
                    backgroundColor: Colors.green,
                  ),
                );

                // Step C: Route cleanly back to Home dashboard view panel
                // This allows items to be populated and managed in your CartScreen
                Navigator.pop(context);
              },
              child: const Text(
                "Add to Cart",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
