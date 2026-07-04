import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'dart:html' as html;

class PaymentScreen extends StatefulWidget {
  final int amount;
  final String userName;
  final String userPhone;
  final String bookingId;

  const PaymentScreen({
    super.key,
    required this.amount,
    required this.userName,
    required this.userPhone,
    required this.bookingId,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final String businessUpiId = "tamilupadtelater@oksbi";
  final String businessName = "elpher Services";

  bool _isLoading = false;

  // ✅ DOWNLOAD QR (FIXED WORKING WEB VERSION)
  Future<void> _downloadQr(String data) async {
    try {
      final painter = QrPainter.withQr(
        qr: QrCode.fromData(
          data: data,
          errorCorrectLevel: QrErrorCorrectLevel.L,
        ),
        color: const Color(0xFF000000),
        emptyColor: const Color(0xFFFFFFFF),
        gapless: true,
      );

      final ui.Image image = await painter.toImage(600);
      final byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);

      if (byteData == null) return;

      final Uint8List bytes = byteData.buffer.asUint8List();

      final blob = html.Blob([bytes], 'image/png');
      final url = html.Url.createObjectUrlFromBlob(blob);

      html.AnchorElement(href: url)
        ..setAttribute("download", "UPI_QR.png")
        ..click();

      html.Url.revokeObjectUrl(url);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("QR Downloaded Successfully")),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Download failed: $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final upiPayload =
        "upi://pay?pa=$businessUpiId&pn=${Uri.encodeComponent(businessName)}&am=${widget.amount}&cu=INR";

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Scan & Pay via UPI"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            padding: const EdgeInsets.all(24),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.qr_code_scanner,
                        size: 60, color: Colors.indigo),

                    const SizedBox(height: 12),

                    const Text(
                      "Instant UPI Checkout",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Scan using any UPI App (GPay, PhonePe, Paytm)",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),

                    const Divider(height: 32),

                    // ✅ QR
                    QrImageView(
                      data: upiPayload,
                      version: QrVersions.auto,
                      size: 220,
                    ),

                    const SizedBox(height: 10),

                    // ✅ DOWNLOAD BUTTON
                    TextButton.icon(
                      onPressed: () => _downloadQr(upiPayload),
                      icon: const Icon(Icons.download,
                          color: Colors.indigo),
                      label: const Text(
                        "Download QR Code",
                        style: TextStyle(color: Colors.indigo),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "₹${widget.amount}",
                      style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo),
                    ),

                    const SizedBox(height: 10),

                    // ✅ COPY UPI ID
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SelectableText(
                          businessUpiId,
                          style: const TextStyle(fontSize: 13),
                        ),
                        IconButton(
                          icon: const Icon(Icons.copy,
                              size: 18, color: Colors.indigo),
                          onPressed: () {
                            Clipboard.setData(
                              ClipboardData(text: businessUpiId),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("UPI ID Copied")),
                            );
                          },
                        )
                      ],
                    ),

                    const Divider(height: 25),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Name:",
                            style: TextStyle(color: Colors.grey)),
                        Text(widget.userName),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Phone:",
                            style: TextStyle(color: Colors.grey)),
                        Text(widget.userPhone),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // ✅ PAYMENT BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: _isLoading
                            ? null
                            : () async {
                                setState(() => _isLoading = true);

                                try {
                                  await FirebaseFirestore.instance
                                      .collection('bookings')
                                      .doc(widget.bookingId)
                                      .update({'status': 'paid'});

                                  if (!mounted) return;

                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (_) => AlertDialog(
                                      title: const Text(
                                          "Booking Successful"),
                                      content: const Text(
                                          "Payment marked as paid."),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                            Navigator.of(context)
                                                .popUntil(
                                                    (r) => r.isFirst);
                                          },
                                          child: const Text("OK"),
                                        )
                                      ],
                                    ),
                                  );
                                } finally {
                                  if (mounted) {
                                    setState(() => _isLoading = false);
                                  }
                                }
                              },
                        child: _isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              )
                            : const Text("I Have Paid"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}