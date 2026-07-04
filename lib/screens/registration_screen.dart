import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Required for FilteringTextInputFormatter
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController(text: "+91 "); // Automatically starts with +91
  bool _isLoading = false;

  Future<void> _registerAndBook() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() { _isLoading = true; });

    try {
      // 1. Authenticate user for free using Anonymous Auth
      UserCredential userCredential = await FirebaseAuth.instance.signInAnonymously();
      String uid = userCredential.user!.uid;

      // 2. Format inputs cleanly before sending to Firestore
      String cleanName = _nameController.text.trim();
      String cleanPhone = _phoneController.text.replaceAll(' ', '').trim(); // Result: +919876543210

      // 3. Save details to Firestore
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'uid': uid,
        'name': cleanName,
        'phone': cleanPhone,
        'registeredAt': FieldValue.serverTimestamp(),
      });

      // 4. Save to SharedPreferences so CartScreen knows the user is logged in
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('is_registered', true);
      await prefs.setString('user_name', cleanName);
      await prefs.setString('user_phone', cleanPhone);

      setState(() { _isLoading = false; });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("🎉 Account Registered Successfully!")),
        );
        Navigator.pop(context); // Returns to CartScreen to complete checkout process
      }

    } catch (e) {
      setState(() { _isLoading = false; });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Firebase Error: ${e.toString()}"), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Create Account"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            padding: const EdgeInsets.all(32.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.assignment_ind_rounded, size: 80, color: Colors.blue),
                  const SizedBox(height: 20),
                  const Text(
                    "Enter Registration Details",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Enter your details to instantly create your booking account.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const SizedBox(height: 32),
                  
                  // 🌟 FULL NAME INPUT FIELD
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: "Full Name", 
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                    // Only allows upper/lowercase letters and spaces
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
                    ],
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return "Please enter your name";
                      if (v.trim().length < 3) return "Name must be at least 3 letters long";
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  // 🌟 MOBILE NUMBER INPUT FIELD
                  TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: "Mobile Number", 
                      hintText: "+91 9876543210",
                      prefixIcon: Icon(Icons.phone_android_outlined),
                      border: OutlineInputBorder(),
                    ),
                    // Hardcodes the text limit to exactly 14 characters ("+91 " + 10 digits)
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(14),
                    ],
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Enter your mobile number";
                      
                      // Remove spaces to calculate true number count
                      String rawNumbers = v.replaceAll(' ', '');
                      if (!rawNumbers.startsWith('+91')) {
                        return "Number must begin with +91";
                      }
                      if (rawNumbers.length != 13) { // 13 characters = '+' (1) + '91' (2) + 10 digits (10)
                        return "Mobile number must be exactly 10 digits long";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 28),
                  
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue, 
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: _isLoading ? null : _registerAndBook,
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("Create Account & Proceed", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
