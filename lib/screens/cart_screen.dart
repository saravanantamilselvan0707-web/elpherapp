import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; 
import '../services/cart_service.dart';
import 'payment_screen.dart';
import 'registration_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  
  void _processFirebaseBooking(BuildContext context, int totalAmount, SharedPreferences prefs) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator(color: Colors.indigoAccent)),
    );

    try {
      String name = prefs.getString('user_name') ?? 'Guest Customer';
      String phone = prefs.getString('user_phone') ?? 'No Phone';

      final List<Map<String, dynamic>> itemsList = CartService.cartItems.map((item) {
        return {
          'service_name': item.service, 
          'issue_details': item.issue,  
          'price': item.price,
        };
      }).toList();

      DocumentReference docRef = await FirebaseFirestore.instance.collection('bookings').add({
        'customer_name': name,
        'customer_phone': phone,
        'items': itemsList,
        'total_amount': totalAmount,
        'created_at': FieldValue.serverTimestamp(),
        'status': 'Pending',
      });

      setState(() {
        CartService.cartItems.clear();
      });

      if (context.mounted) Navigator.pop(context);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🎉 Booking saved to Firebase successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }

      if (context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PaymentScreen(
              amount: totalAmount,
              userName: name,
              userPhone: phone,
              bookingId: docRef.id, 
            ),
          ),
        );
      }

    } catch (error) {
      if (context.mounted) Navigator.pop(context);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Firebase Error: ${error.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartItems = CartService.cartItems;
    int totalAmount = cartItems.fold(0, (sum, item) => sum + item.price);

    return Scaffold(
      // 🟢 UPDATED: Dark Graphite Page Canvas
      backgroundColor: const Color(0xFF121212), 
      appBar: AppBar(
        title: const Text("Cart"),
        // 🟢 UPDATED: Dark Slate AppBar with White Typography
        backgroundColor: const Color(0xFF1E1E1E), 
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: cartItems.isEmpty
          ? const Center(
              child: Text(
                "Your cart is empty",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                        elevation: 0,
                        // 🟢 UPDATED: Dark Slate card surface background
                        color: const Color(0xFF1E1E1E), 
                        child: ListTile(
                          leading: const Icon(Icons.home_repair_service, color: Colors.indigoAccent),
                          title: Text(
                            item.service,
                            // 🟢 UPDATED: Main title text turns white
                            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white), 
                          ),
                          subtitle: Text(
                            "Issue: ${item.issue}",
                            // 🟢 UPDATED: Secondary description details set to subtle grey
                            style: const TextStyle(color: Colors.grey), 
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "₹${item.price}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.lightGreenAccent,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                                onPressed: () {
                                  setState(() {
                                    CartService.cartItems.removeAt(index);
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Item removed from cart"),
                                      duration: Duration(seconds: 1),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    // 🟢 UPDATED: Darkened bottom details panel container background
                    color: const Color(0xFF1E1E1E), 
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      )
                    ],
                  ),
                  child: SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Total Amount:", 
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            Text(
                              "₹$totalAmount", 
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigoAccent),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.indigoAccent,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () async {
                              final prefs = await SharedPreferences.getInstance();
                              bool isRegistered = prefs.getBool('is_registered') ?? false;

                              if (!mounted) return;

                              if (isRegistered) {
                                _processFirebaseBooking(context, totalAmount, prefs);
                              } else {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const RegistrationScreen(),
                                  ),
                                );
                              }
                            },
                            child: const Text(
                              "Proceed to Checkout",
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
