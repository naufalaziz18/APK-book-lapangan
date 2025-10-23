import 'package:flutter/material.dart';
import 'package:booklapangan/pages/succes_page.dart';
import 'qr_payment.dart'; // pastikan path benar

class PaymentMethodPage extends StatelessWidget {
  final int totalAmount;
  final String courtName;
  final int pricePerHour; // harga per jam
  final int duration; // durasi (misalnya "2 Jam")

  const PaymentMethodPage({
    super.key,
    required this.totalAmount,
    required this.courtName,
    required this.pricePerHour,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
        title: const Text(
          'Payment Method',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Colors.black,
            fontSize: 20,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Choose Payment',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Select your preferred payment method',
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
              const SizedBox(height: 24),

              // === Pay on Location ===
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookingSuccessPage(
                        courtName: courtName,
                        paymentMethod: "Pay on Location",
                        duration: duration.toString(),
                        pricePerHour: pricePerHour.toDouble(),
                        totalPrice: totalAmount.toDouble(),
                      ),
                    ),
                  );
                },
                child: _buildPaymentOption(
                  icon: Icons.account_balance_wallet_outlined,
                  title: 'Pay on Location',
                  subtitle: 'Cash payment',
                  description: 'Pay with cash when you arrive at the location',
                ),
              ),

              // === Pay via QRIS ===
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QrisPaymentPage(
                        totalAmount: totalAmount,
                        courtName: courtName,
                      ),
                    ),
                  );
                },
                child: _buildPaymentOption(
                  icon: Icons.qr_code_2_rounded,
                  title: 'Pay via QRIS',
                  subtitle: 'Digital payment',
                  description:
                      'Scan QR code to pay instantly with your e-wallet',
                ),
              ),

              // === Booking Policy ===
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline, color: Colors.black87),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Booking Policy',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Your payment method can’t be changed after completing the order",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 Widget untuk item metode pembayaran
  Widget _buildPaymentOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.06),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: const Color(0xFFF3F4F6),
            child: Icon(icon, size: 30, color: Colors.black87),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const Divider(height: 22, thickness: 1),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
