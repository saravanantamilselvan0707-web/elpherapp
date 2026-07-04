import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'payment_screen.dart';

class OtplessVerificationScreen extends StatefulWidget {
  final int totalAmount;
  final String userName;
  final String userPhone;

  const OtplessVerificationScreen({
    super.key,
    required this.totalAmount,
    required this.userName,
    required this.userPhone,
  });

  @override
  State<OtplessVerificationScreen> createState() => _OtplessVerificationScreenState();
}

class _OtplessVerificationScreenState extends State<OtplessVerificationScreen> {
  bool _isLoading = false;

  // Step A: Trigger the free WhatsApp redirect authorization 
  Future<void> _verifyViaWhatsApp() async {
    setState(() => _isLoading = true);

    try {
      // Replace with your real hosted OTPLESS or WAuth API endpoint credentials
      final response = await http.post(
        Uri.parse("https://otpless.app"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "phoneNumber": "+91${widget.userPhone}",
          "channel": "WHATSAPP"
        }),
      );

      if (response.statusCode == 200) {
        // Step B: Save authenticated parameters locally on device cache tree
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_name', widget.userName);
        await prefs.setString('user_phone', widget.userPhone);
        await prefs.setBool('is_registered', true);

        if (!mounted) return;
        
        // Skip straight into checkout transactions layout
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => PaymentScreen(
              amount: widget.totalAmount,
              userName: widget.userName,
              userPhone: widget.userPhone,
            ),
          ),
        );
      } else {
        throw Exception("Verification channel failure.");
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Authentication failed. Please verify your phone has WhatsApp enabled.")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Secure Login")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.security, size: 80, color: Colors.indigo),
            const SizedBox(height: 25),
            const Text(
              "Verify Your Identity",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "We will authenticate your phone (+91 ${widget.userPhone}) instantly using WhatsApp for zero extra charge.",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366), // WhatsApp Green hex color code
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _isLoading ? null : _verifyViaWhatsApp,
                icon: _isLoading 
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : const Icon(Icons.chat_bubble_outline),
                label: const Text("Verify with WhatsApp", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
