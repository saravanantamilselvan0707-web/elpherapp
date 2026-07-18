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
      UserCredential userCredential = await FirebaseAuth.instance.signInAnonymously();
      String uid = userCredential.user!.uid;

      String cleanName = _nameController.text.trim();
      String cleanPhone = _phoneController.text.replaceAll(' ', '').trim(); 

      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'uid': uid,
        'name': cleanName,
        'phone': cleanPhone,
        'registeredAt': FieldValue.serverTimestamp(),
      });

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('is_registered', true);
      await prefs.setString('user_name', cleanName);
      await prefs.setString('user_phone', cleanPhone);

      setState(() { _isLoading = false; });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("🎉 Account Registered Successfully!"),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context); 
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
    // 🟢 UI STYLE: Re-usable input outlines to match other dark mode pages
    final customOutlineBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.white24),
    );
    final customFocusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.indigoAccent, width: 2),
    );
    final customErrorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
    );

    return Scaffold(
      // 🟢 CHANGED: Set to dark graphite background canvas
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Create Account"),
        // 🟢 CHANGED: Set to slate dark app bar header with white typography
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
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
                  // 🟢 CHANGED: Swapped basic blue with your clean branding indigo accent
                  const Icon(Icons.assignment_ind_rounded, size: 80, color: Colors.indigoAccent),
                  const SizedBox(height: 20),
                  const Text(
                    "Enter Registration Details",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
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
                    // 🟢 CHANGED: High contrast text color setup for high visibility
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    cursorColor: Colors.indigoAccent,
                    decoration: InputDecoration(
                      labelText: "Full Name", 
                      labelStyle: const TextStyle(color: Colors.grey),
                      prefixIcon: const Icon(Icons.person_outline, color: Colors.white70),
                      enabledBorder: customOutlineBorder,
                      focusedBorder: customFocusedBorder,
                      errorBorder: customErrorBorder,
                      focusedErrorBorder: customErrorBorder,
                      border: customOutlineBorder,
                    ),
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
                    // 🟢 CHANGED: High contrast text color setup for high visibility
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    cursorColor: Colors.indigoAccent,
                    decoration: InputDecoration(
                      labelText: "Mobile Number", 
                      hintText: "+91 9876543210",
                      hintStyle: const TextStyle(color: Colors.white24),
                      labelStyle: const TextStyle(color: Colors.grey),
                      prefixIcon: const Icon(Icons.phone_android_outlined, color: Colors.white70),
                      enabledBorder: customOutlineBorder,
                      focusedBorder: customFocusedBorder,
                      errorBorder: customErrorBorder,
                      focusedErrorBorder: customErrorBorder,
                      border: customOutlineBorder,
                    ),
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(14),
                    ],
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Enter your mobile number";
                      
                      String rawNumbers = v.replaceAll(' ', '');
                      if (!rawNumbers.startsWith('+91')) {
                        return "Number must begin with +91";
                      }
                      if (rawNumbers.length != 13) { 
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
                        // 🟢 CHANGED: Modern indigo action button setup
                        backgroundColor: Colors.indigoAccent, 
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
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
