import 'package:flutter/material.dart';
import 'package:booklapangan/pages/succes_page.dart';

class QrisPaymentPage extends StatelessWidget {
  final int totalAmount;
  final String courtName;

  const QrisPaymentPage({
    super.key,
    required this.totalAmount,
    required this.courtName,
  });

  @override
  Widget build(BuildContext context) {
    // Format nominal
    String formatCurrency(int value) {
      return value.toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (m) => '${m[1]}.',
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
        title: const Text(
          'QRIS Payment',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            const Text(
              'Payment Amount',
              style: TextStyle(
                fontSize: 18,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Rp ${formatCurrency(totalAmount)}',
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 30),

            // === QR IMAGE dari asset ===
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Image.asset(
                'assets/QR.png', // pastikan path benar
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 30),
            const Text(
              'Scan to Pay',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Point your camera at the QR code\nOpen your mobile banking or e-wallet app\nand scan the QR code above to complete your payment',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const Spacer(),

            // === BUTTON I HAVE PAID ===
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  // ✅ Kirim semua data ke BookingSuccessPage
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookingSuccessPage(
                        courtName: courtName,
                        paymentMethod: "QRIS",
                        duration: "1 Jam",
                        pricePerHour: 50000,
                        totalPrice: totalAmount.toDouble(),
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.check, color: Colors.white),
                label: const Text(
                  'I Have Paid',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // === Tombol Share dan Save
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.share, color: Colors.grey),
                SizedBox(width: 6),
                Text('Share', style: TextStyle(color: Colors.grey)),
                SizedBox(width: 20),
                Icon(Icons.download, color: Colors.grey),
                SizedBox(width: 6),
                Text('Save', style: TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
