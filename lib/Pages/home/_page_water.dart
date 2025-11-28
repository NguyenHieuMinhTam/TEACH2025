import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:my_app/Pages/home/_page_payment.dart';

class WaterPage extends StatefulWidget {
  const WaterPage({super.key});

  @override
  State<WaterPage> createState() => _WaterPageState();
}

class _WaterPageState extends State<WaterPage> {
  final double waterPrice = 10500.0; // Giá thị trường đồng/m³
  bool showDailyDetail = false;

  Map<int, double?> dailyUsage = {}; // Ngày -> m³
  final List<Map<String, dynamic>> rooms = [
    {'name': 'Bếp', 'percent': 0.15},
    {'name': 'Phòng tắm', 'percent': 0.35},
    {'name': 'Phòng giặt', 'percent': 0.15},
    {'name': 'Nhà vệ sinh', 'percent': 0.10},
    {'name': 'Sân trước nhà', 'percent': 0.05},
    {'name': 'Vườn', 'percent': 0.15},
    {'name': 'Khác', 'percent': 0.05},
  ];

  @override
  void initState() {
    super.initState();
    _initializeDailyUsage();
  }

  void _initializeDailyUsage() {
    final now = DateTime.now();
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
    final rand = Random();

    for (int i = 1; i <= daysInMonth; i++) {
      dailyUsage[i] = 330 + rand.nextInt(200).toDouble(); // 50..200 lít
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().day;
    double m3Used = dailyUsage.entries
        .where((e) => e.key <= today && e.value != null)
        .fold(0.0, (sum, e) => sum + (e.value ?? 0));
    final double bill = m3Used * waterPrice / 1000; // tính thành VNĐ
    final formatter = NumberFormat("#,##0", "vi_VN");

    return Scaffold(
      appBar: AppBar(title: const Text("Nước sinh hoạt")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle("Tổng quan"),
            const SizedBox(height: 10),
            _buildOverviewCard(m3Used),

            const SizedBox(height: 20),
            _buildTitle("Mức tiêu thụ 5 ngày gần đây"),
            const SizedBox(height: 10),
            _buildDailyUsageSummary(today),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  showDailyDetail = !showDailyDetail;
                });
              },
              child: Text(showDailyDetail ? "Ẩn chi tiết" : "Xem chi tiết"),
            ),
            const SizedBox(height: 10),
            Visibility(
              visible: showDailyDetail,
              child: _buildDailyUsageDetail(today),
            ),

            const SizedBox(height: 20),
            _buildTitle("Hóa đơn tháng này"),
            const SizedBox(height: 10),
            _buildBillCard(bill, formatter),

            const SizedBox(height: 20),
            _buildTitle("Mức tiêu thụ theo vị trí"),
            const SizedBox(height: 10),
            _buildRoomUsage(),
          ],
        ),
      ),
    );
  }

  // ====================== UI COMPONENTS ======================

  Widget _buildTitle(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildOverviewCard(double m3Used) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Tiêu thụ tháng này",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              const SizedBox(height: 4),
              Text("${m3Used.toStringAsFixed(1)} Lít",
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
          const Icon(Icons.water_drop, size: 40, color: Colors.blue),
        ],
      ),
    );
  }

  Widget _buildDailyUsageSummary(int today) {
    double totalUsage = dailyUsage.entries
        .where((e) => e.value != null)
        .fold(0.0, (sum, e) => sum + (e.value ?? 0));

    int startDay = today - 4;
    if (startDay < 1) startDay = 1;

    List<Widget> bars = [];
    for (int day = startDay; day <= today; day++) {
      final value = dailyUsage[day];
      final percent = value != null && totalUsage > 0
          ? (value / totalUsage).toDouble()
          : 0.0;
      bars.add(
        Expanded(
          child: Column(
            children: [
              Text("$day", style: const TextStyle(fontSize: 12)),
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: percent,
                color: Colors.blue,
                backgroundColor: Colors.grey[300],
                minHeight: 12,
              ),
              const SizedBox(height: 2),
              Text(
                  value != null ? "${(percent * 100).toStringAsFixed(0)}%" : "-",
                  style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: bars,
    );
  }

  Widget _buildDailyUsageDetail(int today) {
    List<MapEntry<int, double?>> entries = dailyUsage.entries
        .where((e) => e.key <= today)
        .toList();

    final total = entries
        .where((e) => e.value != null)
        .fold(0.0, (sum, e) => sum + (e.value ?? 0));

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Column(
        children: [
          Row(
            children: const [
              Expanded(flex: 1, child: Text("Ngày", style: TextStyle(fontWeight: FontWeight.bold))),
              Expanded(flex: 2, child: Text("Tiêu thụ (Lít)", style: TextStyle(fontWeight: FontWeight.bold))),
              Expanded(flex: 1, child: Text("%", style: TextStyle(fontWeight: FontWeight.bold))),
            ],
          ),
          const Divider(),
          ...entries.map((entry) {
            final day = entry.key;
            final value = entry.value;
            final percent =
                value != null && total > 0 ? (value / total * 100).toDouble() : 0.0;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(flex: 1, child: Text("$day")),
                  Expanded(flex: 2, child: Text(value != null ? value.toStringAsFixed(1) : "-")),
                  Expanded(flex: 1, child: Text(value != null ? "${percent.toStringAsFixed(0)}%" : "-")),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildBillCard(double bill, NumberFormat formatter) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Số tiền",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              Text("${formatter.format(bill)}đ",
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                   MaterialPageRoute(
                    builder: (context) => QrPaymentPage(
                      phoneNumber: "0826105807",
                      totalAmount: bill, // bill từ WaterPage
                    ),
                  ),
                );
              },
              child: const Text("Thanh toán ngay"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoomUsage() {
    return Column(
      children: rooms.map((room) {
        final percent = (room['percent'] ?? 0).toDouble();
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(room['name'],
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500)),
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: percent,
                color: Colors.blue,
                backgroundColor: Colors.grey[300],
              ),
              const SizedBox(height: 4),
              Text("${(percent * 100).toStringAsFixed(0)}%"),
            ],
          ),
        );
      }).toList(),
    );
  }
}
