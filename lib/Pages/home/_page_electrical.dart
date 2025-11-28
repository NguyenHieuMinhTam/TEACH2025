import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:my_app/Pages/home/_page_payment.dart';

class ElectricPage extends StatefulWidget {
  const ElectricPage({super.key});

  @override
  State<ElectricPage> createState() => _ElectricPageState();
}

class _ElectricPageState extends State<ElectricPage> {
  final double marketPrice = 2000.5; // Giá thị trường đồng/kWh
  bool showDailyDetail = false;      // Hiển thị bảng chi tiết

  Map<int, double?> dailyUsage = {}; // Ngày -> kWh
  final List<Map<String, dynamic>> devices = [
    {'name': 'Tủ lạnh', 'percent': 0.15},
    {'name': 'Điều hòa', 'percent': 0.15},
    {'name': 'Quạt trần', 'percent': 0.10},
    {'name': 'Tivi', 'percent': 0.10},
    {'name': 'Robot hút bụi', 'percent': 0.05},
    {'name': 'Máy giặt', 'percent': 0.10},
    {'name': 'Bóng đèn', 'percent': 0.10},
    {'name': 'Máy nước nóng', 'percent': 0.05},
    {'name': 'Lò vi sóng, bếp điện', 'percent': 0.05},
    {'name': 'Thiết bị khác', 'percent':0.15}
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

    // Khởi tạo từ ngày 1 → ngày cuối tháng
    for (int i = 1; i <= daysInMonth; i++) {
      dailyUsage[i] = 5 + rand.nextInt(16).toDouble(); // 5..20 kWh
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().day;
    double kWhUsed = dailyUsage.entries
        .where((e) => e.key <= today && e.value != null)
        .fold(0.0, (sum, e) => sum + (e.value ?? 0));
    final double bill = kWhUsed * marketPrice;
    final formatter = NumberFormat("#,##0", "vi_VN");

    return Scaffold(
      appBar: AppBar(title: const Text("Điện năng")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle("Tổng quan"),
            const SizedBox(height: 10),
            _buildOverviewCard(kWhUsed),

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
            _buildTitle("Mức tiêu thụ theo thiết bị"),
            const SizedBox(height: 10),
            _buildDeviceUsage(),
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

  Widget _buildOverviewCard(double kWhUsed) {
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
              Text("${kWhUsed.toStringAsFixed(1)} kWh",
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
          const Icon(Icons.flash_on, size: 40, color: Colors.orange),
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
                color: Colors.green,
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
              Expanded(flex: 2, child: Text("Tiêu thụ (kWh)", style: TextStyle(fontWeight: FontWeight.bold))),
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
                // Chuyển qua page Payment
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QrPaymentPage(
                      phoneNumber: "0826105807",
                      totalAmount: bill, // Tổng tiền điện tính từ ElectricPage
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

  Widget _buildDeviceUsage() {
    return Column(
      children: devices.map((device) {
        final percent = (device['percent'] ?? 0).toDouble();
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(device['name'],
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500)),
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: percent.toDouble(),
                color: Colors.orange,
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
