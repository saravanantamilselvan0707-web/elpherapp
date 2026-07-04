import 'package:flutter/material.dart';

class BookingForm extends StatelessWidget {
  final TextEditingController issueController;
  final TextEditingController addressController;

  final VoidCallback pickImage;
  final VoidCallback pickDate;
  final VoidCallback pickTime;
  final VoidCallback addToCart;

  final Widget imageWidget;

  final String selectedDate;
  final String selectedTime;

  const BookingForm({
    super.key,
    required this.issueController,
    required this.addressController,
    required this.pickImage,
    required this.pickDate,
    required this.pickTime,
    required this.addToCart,
    required this.imageWidget,
    required this.selectedDate,
    required this.selectedTime,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [

        const Text(
          "Issue Description",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),

        const SizedBox(height: 10),

        TextField(
          controller: issueController,
          maxLines: 5,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: "Describe your issue...",
          ),
        ),

        const SizedBox(height: 25),

        const Text(
          "Upload Image",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),

        const SizedBox(height: 10),

        ElevatedButton.icon(
          onPressed: pickImage,
          icon: const Icon(Icons.camera_alt),
          label: const Text("Select Image"),
        ),

        const SizedBox(height: 15),

        imageWidget,

        const SizedBox(height: 25),

        ElevatedButton.icon(
          onPressed: pickDate,
          icon: const Icon(Icons.calendar_today),
          label: Text(selectedDate),
        ),

        const SizedBox(height: 15),

        ElevatedButton.icon(
          onPressed: pickTime,
          icon: const Icon(Icons.access_time),
          label: Text(selectedTime),
        ),

        const SizedBox(height: 25),

        TextField(
          controller: addressController,
          maxLines: 3,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Service Address",
          ),
        ),

        const SizedBox(height: 30),

        SizedBox(
          height: 55,
          child: ElevatedButton(
            onPressed: addToCart,
            child: const Text(
              "Add to Cart",
              style: TextStyle(fontSize: 18),
            ),
          ),
        ),
      ],
    );
  }
}