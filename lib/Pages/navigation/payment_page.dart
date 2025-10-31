import 'package:flutter/material.dart';

class PaymentMethodsPage extends StatefulWidget {
  const PaymentMethodsPage({super.key});

  @override
  State<PaymentMethodsPage> createState() => PaymentMethodsPageState();
}

class PaymentMethodsPageState extends State<PaymentMethodsPage> {
  // Danh sách ví dụ: thẻ và tài khoản ngân hàng
  List<Map<String, String>> paymentMethods = [
    {
      "type": "Thẻ tín dụng",
      "name": "Visa **** 1234",
      "bank": "Techcombank",
    },
    {
      "type": "Ngân hàng",
      "name": "Tài khoản 0123456789",
      "bank": "Vietcombank",
    },
  ];

  void _addPaymentMethod() {
    showDialog(
      context: context,
      builder: (context) {
        final typeController = TextEditingController();
        final nameController = TextEditingController();
        final bankController = TextEditingController();

        return AlertDialog(
          title: const Text("Thêm phương thức thanh toán"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: typeController,
                  decoration: const InputDecoration(labelText: "Loại (Thẻ/Ngân hàng)"),
                ),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Tên thẻ/tài khoản"),
                ),
                TextField(
                  controller: bankController,
                  decoration: const InputDecoration(labelText: "Ngân hàng"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Hủy"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  paymentMethods.add({
                    "type": typeController.text,
                    "name": nameController.text,
                    "bank": bankController.text,
                  });
                });
                Navigator.pop(context);
              },
              child: const Text("Thêm"),
            ),
          ],
        );
      },
    );
  }

  void _deletePaymentMethod(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Xóa phương thức thanh toán"),
        content: Text(
            "Bạn có chắc muốn xóa ${paymentMethods[index]['name']} không?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Hủy"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                paymentMethods.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text("Xóa", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Phương thức thanh toán"),
        backgroundColor: const Color.fromARGB(255, 249, 249, 250),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: paymentMethods.length,
        itemBuilder: (context, index) {
          final item = paymentMethods[index];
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
                item['name']!,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              subtitle: Text(
                "${item['type']} - ${item['bank']}",
                style: TextStyle(
                  fontSize: 14,
                  color: isDark ? Colors.grey[300] : Colors.grey[800],
                ),
              ),
              leading: Icon(
                item['type'] == "Thẻ tín dụng"
                    ? Icons.credit_card
                    : Icons.account_balance,
                color: Colors.deepPurple,
                size: 32,
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _deletePaymentMethod(index),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addPaymentMethod,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add),
      ),
    );
  }
}
