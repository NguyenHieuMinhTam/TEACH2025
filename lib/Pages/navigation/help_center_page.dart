import 'package:flutter/material.dart';

class HelpCenterPage extends StatefulWidget {
  const HelpCenterPage({super.key});

  @override
  State<HelpCenterPage> createState() => _HelpCenterPageState();
}

class _HelpCenterPageState extends State<HelpCenterPage> {
  final TextEditingController _questionController = TextEditingController();

  void _submitQuestion() {
    final text = _questionController.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng nhập câu hỏi trước khi gửi")),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Câu hỏi của bạn đã được gửi: \"$text\"")),
    );
    _questionController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Trung tâm trợ giúp"),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Câu hỏi thường gặp (FAQ)",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          // Danh sách câu hỏi
          const FAQItem(
            question: "Làm sao để đăng nhập?",
            answer:
                "Bạn có thể đăng nhập bằng Google, Email hoặc số điện thoại. "
                "Chọn phương thức phù hợp khi mở ứng dụng.",
          ),
          const FAQItem(
            question: "Nếu quên mật khẩu thì phải làm gì?",
            answer:
                "Chọn tính năng 'Quên mật khẩu' tại màn hình đăng nhập. "
                "Bạn sẽ nhận email hoặc SMS hướng dẫn đặt lại mật khẩu.",
          ),
          const FAQItem(
            question: "Tôi muốn đổi thông tin cá nhân?",
            answer:
                "Vào mục 'Thông tin cá nhân' trong Menu > Chỉnh sửa hồ sơ. "
                "Tại đây bạn có thể thay đổi tên, số điện thoại, email,...",
          ),
          const FAQItem(
            question: "Ứng dụng có mất phí không?",
            answer:
                "Ứng dụng hoàn toàn miễn phí. Tuy nhiên, một số dịch vụ nâng cao "
                "có thể yêu cầu thanh toán.",
          ),
          const FAQItem(
            question: "Làm sao để xem và thanh toán hóa đơn?",
            answer:
                "Vào mục 'Hóa đơn' trong ứng dụng để xem chi tiết. "
                "Bạn có thể thanh toán trực tiếp qua ví điện tử hoặc ngân hàng liên kết.",
          ),
          const FAQItem(
            question: "Tôi gặp lỗi thì liên hệ ở đâu?",
            answer:
                "Vui lòng gửi phản hồi qua mục 'Trợ giúp & Liên hệ' trong Menu "
                "hoặc liên hệ trực tiếp:\n"
                "- Hotline: 1900 1234\n"
                "- Email: hotro@myapp.com",
          ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 10),

          // Ô nhập câu hỏi
          const Text(
            "Bạn không tìm thấy câu trả lời? Gửi câu hỏi cho chúng tôi:",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _questionController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Nhập câu hỏi của bạn...",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: _submitQuestion,
            label: const Text("Gửi câu hỏi"),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FAQItem extends StatelessWidget {
  final String question;
  final String answer;

  const FAQItem({super.key, required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              answer,
              style: const TextStyle(fontSize: 14, height: 1.4, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
