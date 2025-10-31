import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chính sách bảo mật"),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildPolicyBox(
            title: "Thông tin thu thập",
            content:
                "- Thông tin cá nhân: Họ tên, số điện thoại, email.\n"
                "- Thông tin sử dụng: Chỉ số điện, nước, lịch sử thanh toán.\n"
                "- Dữ liệu thiết bị: Loại thiết bị, hệ điều hành.",
          ),
          _buildPolicyBox(
            title: "Mục đích sử dụng",
            content:
                "- Cung cấp dịch vụ quản lý điện – nước.\n"
                "- Hỗ trợ khách hàng, xử lý sự cố.\n"
                "- Nâng cao trải nghiệm và cải tiến ứng dụng.",
          ),
          _buildPolicyBox(
            title: "Bảo mật thông tin",
            content:
                "Chúng tôi áp dụng các biện pháp kỹ thuật và tổ chức hợp lý "
                "để bảo vệ thông tin người dùng khỏi truy cập trái phép, mất mát hoặc lạm dụng.",
          ),
          _buildPolicyBox(
            title: "Chia sẻ dữ liệu",
            content:
                "Thông tin cá nhân của bạn sẽ không được bán hoặc chia sẻ cho bên thứ ba, "
                "trừ khi có sự đồng ý của bạn hoặc theo quy định pháp luật.",
          ),
          _buildPolicyBox(
            title: "Quyền của người dùng",
            content:
                "Bạn có quyền truy cập, chỉnh sửa hoặc xóa dữ liệu cá nhân. "
                "Để thực hiện, vui lòng liên hệ bộ phận hỗ trợ.",
          ),
          _buildPolicyBox(
            title: "Liên hệ",
            content:
                "📧 Email: hotro@myapp.com\n☎️ Hotline: 1900 1234\n🌐 Website: www.myapp.com",
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              "Cập nhật lần cuối: 02/10/2025",
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPolicyBox({required String title, required String content}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
