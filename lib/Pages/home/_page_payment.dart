import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class QrPaymentPage extends StatefulWidget {
  final String phoneNumber;
  final double totalAmount; // VNĐ

  const QrPaymentPage({
    super.key,
    required this.phoneNumber,
    required this.totalAmount,
  });

  @override
  State<QrPaymentPage> createState() => _QrPaymentPageState();
}

class _QrPaymentPageState extends State<QrPaymentPage> {
  static const int countdownSeconds = 15 * 60; // 15 phút
  late Timer _timer;
  int _remainingSeconds = countdownSeconds;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _remainingSeconds = countdownSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 0) {
        timer.cancel();
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String get _formattedTime {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.currency(
      locale: "vi_VN",
      symbol: "₫",
      decimalDigits: 0,
    );
    final formattedAmount = formatter.format(widget.totalAmount);

    return Scaffold(
      appBar: AppBar(title: const Text("Thanh toán mã QR")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(
              "Giao dịch hết hạn sau $_formattedTime",
              style: const TextStyle(fontSize: 14, color: Colors.blue),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Số điện thoại nhận"),
                      Text(widget.phoneNumber,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Tổng tiền"),
                      Text(formattedAmount,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // QR code giả đẹp
            Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.grey.shade400, blurRadius: 6),
                ],
              ),
              child: const Center(
                child: Icon(
                  Icons.qr_code,
                  size: 180,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text("MyApp"),
                SizedBox(width: 16),
                Text("Utility247 | PowerWater Pay"),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download),
                  label: const Text("Lưu ảnh"),
                ),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share),
                  label: const Text("Chia sẻ"),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              "Mã QR chỉ có hiệu lực ở lượt thanh toán này",
              style: TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
