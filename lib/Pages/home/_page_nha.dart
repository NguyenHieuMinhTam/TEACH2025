import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:my_app/Pages/home/_page_electrical.dart';
import 'package:my_app/Pages/home/_page_water.dart';

class SmartHomePage extends StatefulWidget {
  const SmartHomePage({super.key});

  @override
  State<SmartHomePage> createState() => _SmartHomePageState();
}

class _SmartHomePageState extends State<SmartHomePage> {
  final Map<String, double> roomElectricity = {};
  final Map<String, double> roomWater = {};
  double totalElectricity = 0;
  double totalWater = 0;

  final electricPrice = 2000; // VNĐ/kWh
  final waterPrice = 10500; // VNĐ/m3

  @override
  void initState() {
    super.initState();
    _generateDummyData();
  }

  void _generateDummyData() {
    final rand = Random();
    final rooms = ['Phòng khách', 'Bếp', 'Phòng ngủ', 'Phòng tắm', 'Sân vườn'];

    for (var room in rooms) {
      double e = 50 + rand.nextInt(50).toDouble(); // 50-100 kWh
      double w = 100 + rand.nextInt(200).toDouble(); // 100-300 Lít
      roomElectricity[room] = e;
      roomWater[room] = w;
      totalElectricity += e;
      totalWater += w;
    }
  }

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.currency(locale: 'vi_VN', symbol: '₫', decimalDigits: 0);
    final totalElectricityCost = totalElectricity * electricPrice;
    final totalWaterCost = totalWater * waterPrice / 1000; // Lít -> m3

    // Top 3 phòng tiêu thụ nhiều nhất (tổng điện + nước)
    final topRooms = roomElectricity.keys.toList();
    topRooms.sort((a, b) => ((roomElectricity[b]! + roomWater[b]!) - (roomElectricity[a]! + roomWater[a]!)).toInt());
    final top3Rooms = topRooms.take(3).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Nhà của bạn")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle("Tổng quan tiêu thụ"),
            const SizedBox(height: 10),
            _buildOverviewCard("Điện", totalElectricity, totalElectricityCost, Colors.orange),
            const SizedBox(height: 10),
            _buildOverviewCard("Nước", totalWater, totalWaterCost, Colors.blue),
            const SizedBox(height: 20),

            _buildTitle("Top 3 phòng tiêu thụ"),
            const SizedBox(height: 10),
            ...top3Rooms.map((room) {
              final ePercent = roomElectricity[room]! / totalElectricity;
              final wPercent = roomWater[room]! / totalWater;
              return _buildRoomCard(room, ePercent, wPercent);
            }),

            const SizedBox(height: 20),
            _buildTitle("Gợi ý tiết kiệm"),
            const SizedBox(height: 10),
            _buildTipsCard(),

            const SizedBox(height: 20),
            _buildQuickActions(formatter, totalElectricityCost + totalWaterCost),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(String text) {
    return Text(text, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold));
  }

  Widget _buildOverviewCard(String name, double value, double cost, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              const SizedBox(height: 4),
              Text("${value.toStringAsFixed(1)} ${name=="Điện"?"kWh":"Lít"}",
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
          Column(
            children: [
              Icon(name=="Điện"?Icons.flash_on:Icons.water_drop, size: 40, color: color),
              const SizedBox(height: 4),
              Text("${NumberFormat.currency(locale: 'vi_VN', symbol: '₫', decimalDigits: 0).format(cost)}",
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRoomCard(String room, double ePercent, double wPercent) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(room, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: max(ePercent, wPercent),
              color: Colors.green,
              backgroundColor: Colors.grey[300],
            ),
            const SizedBox(height: 4),
            Text("Điện: ${(ePercent*100).toStringAsFixed(0)}% | Nước: ${(wPercent*100).toStringAsFixed(0)}%"),
          ],
        ),
      ),
    );
  }

  Widget _buildTipsCard() {
    final tips = [
      "Phòng khách đang dùng nhiều điện hơn bình thường",
      "Tuần này tiêu thụ nước tăng 15% so với tuần trước",
      "Tắt thiết bị không dùng để tiết kiệm năng lượng",
    ];
    return Column(
      children: tips.map((tip) => Card(
        color: Colors.yellow.shade50,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              const Icon(Icons.lightbulb, color: Colors.orange),
              const SizedBox(width: 8),
              Expanded(child: Text(tip)),
            ],
          ),
        ),
      )).toList(),
    );
  }

  Widget _buildQuickActions(NumberFormat formatter, double totalCost) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton(
          onPressed: () {
            // Chuyển sang page điện
            Navigator.push(context, MaterialPageRoute(builder: (context) => const ElectricPage()));
          },
          child: const Text("Chi tiết Điện"),
        ),
        ElevatedButton(
          onPressed: () {
            // Chuyển sang page nước
            Navigator.push(context, MaterialPageRoute(builder: (context) => const WaterPage()));
          },
          child: const Text("Chi tiết Nước"),
        ),
      ],
    );
  }
}
