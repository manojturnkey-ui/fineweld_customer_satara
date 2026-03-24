import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
// Add this
// Add this


void main() {
  runApp(const ProductRegistrationApp());
}

class ProductRegistrationApp extends StatelessWidget {
  const ProductRegistrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Registration',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF5CABD3),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        visualDensity: VisualDensity.adaptivePlatformDensity,
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF5CABD3),
          secondary: Color(0xFF4A9BC6),
        ),
      ),
      home: const ProductRegistrationScreen(),
    );
  }
}

class ProductRegistrationScreen extends StatefulWidget {
  const ProductRegistrationScreen({super.key});

  @override
  State<ProductRegistrationScreen> createState() =>
      _ProductRegistrationScreenState();
}

class _ProductRegistrationScreenState
    extends State<ProductRegistrationScreen> {
  bool _showProductDetails = false;
  Map<String, dynamic>? qrData;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFF8F9FA),
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }

  /// 🔹 QR SCAN (mock – replace with real scanner later)
 void _launchCamera() async {
  final result = await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const QRScannerScreen(),
    ),
  );

  if (result != null) {
    setState(() {
      qrData = result;
      _showProductDetails = true;
    });
  }
}


  void _registerProduct() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Product registered successfully!'),
        backgroundColor: Colors.green.shade400,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );

    setState(() {
      _showProductDetails = false;
      qrData = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _QRCodeScanCard(onLaunchCamera: _launchCamera),

            if (_showProductDetails && qrData != null) ...[
              const SizedBox(height: 40),
              _ProductDetailsCard(
                productName: qrData!['product_name'],
                modelNumber: qrData!['model_number'],
                warrantyEnd: qrData!['warranty_end'],
                onRegister: _registerProduct,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// ================= QR SCAN CARD =================
class _QRCodeScanCard extends StatelessWidget {
  final VoidCallback onLaunchCamera;

  const _QRCodeScanCard({required this.onLaunchCamera});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF5CABD3).withOpacity(0.1),
            const Color(0xFF5CABD3).withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF5CABD3).withOpacity(0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5CABD3).withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF5CABD3),
                      Color(0xFF4A9BC6),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.qr_code_scanner,
                  size: 28,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Scan QR Code',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A2332),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Quick & easy product registration',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: onLaunchCamera,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5CABD3),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'Launch Camera',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ================= PRODUCT DETAILS =================
class _ProductDetailsCard extends StatelessWidget {
  final String productName;
  final String modelNumber;
  final String warrantyEnd;
  final VoidCallback onRegister;

  const _ProductDetailsCard({
    required this.productName,
    required this.modelNumber,
    required this.warrantyEnd,
    required this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Confirm Product Details',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A2332),
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFF5CABD3).withOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                productName,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A2332),
                ),
              ),
              const SizedBox(height: 12),
              Text("Model Number: $modelNumber"),
              const SizedBox(height: 8),
              Text("Warranty Ends: $warrantyEnd"),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: onRegister,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5CABD3),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Register This Product',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class QRScannerScreen extends StatelessWidget {
  const QRScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Scan Product QR'),
        backgroundColor: Colors.black,
      ),
      body: MobileScanner(
        onDetect: (BarcodeCapture capture) {
          final List<Barcode> barcodes = capture.barcodes;

          if (barcodes.isEmpty) return;

          final String? rawValue = barcodes.first.rawValue;
          if (rawValue == null) return;

          try {
            final data = jsonDecode(rawValue);

            Navigator.pop(context, {
              "product_name": data['product_name'],
              "model_number": data['model_number'],
              "warranty_end": data['warranty_end'],
            });
          } catch (e) {
            Navigator.pop(context);
          }
        },
      ),
    );
  }
}
