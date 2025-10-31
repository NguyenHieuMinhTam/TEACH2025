import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  // Ví dụ danh sách thông báo
  final List<Map<String, String>> _notifications = const [
    {
      "title": "Cảnh báo điện",
      "content": "Mức tiêu thụ điện hôm nay vượt quá 80% hạn mức.",
      "time": "03/10/2025 08:30"
    },
    {
      "title": "Cảnh báo nước",
      "content": "Mức tiêu thụ nước hôm nay vượt quá 70% hạn mức.",
      "time": "03/10/2025 08:00"
    },
    {
      "title": "Bảo trì hệ thống",
      "content": "Hệ thống sẽ bảo trì vào 04/10/2025 từ 00:00 - 03:00.",
      "time": "02/10/2025 18:00"
    },
    {
      "title": "Nhắc nhở thanh toán",
      "content": "Hóa đơn điện nước tháng 9 chưa thanh toán.",
      "time": "01/10/2025 10:00"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Thông báo & Nhắc nhở"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return Card(
            color: isDark ? Colors.grey[800] : Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: isDark ? Colors.grey[700]! : Colors.grey[300]!),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                item['title']!,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['content']!,
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? Colors.grey[300] : Colors.grey[800],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['time']!,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              leading: Icon(
                Icons.notifications,
                color: Colors.deepPurple,
                size: 32,
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: isDark ? Colors.grey[400] : Colors.grey[600],
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Bạn đã đọc: ${item['title']}"),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
