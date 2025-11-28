import 'package:flutter/material.dart';

class SecuritySettingsPage extends StatefulWidget {
  const SecuritySettingsPage({super.key});

  @override
  State<SecuritySettingsPage> createState() => _SecuritySettingsPageState();
}

class _SecuritySettingsPageState extends State<SecuritySettingsPage> {
  bool _twoFactorEnabled = false;
  bool _otpSent = false;
  bool _otpVerified = false;

  final TextEditingController _currentPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _changePassword() {
    final current = _currentPasswordController.text;
    final newPass = _newPasswordController.text;
    final confirm = _confirmPasswordController.text;

    if (newPass != confirm) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mật khẩu mới không khớp!")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Đổi mật khẩu thành công!")),
    );

    _currentPasswordController.clear();
    _newPasswordController.clear();
    _confirmPasswordController.clear();
  }

  void _sendOtp() {
    if (_phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng nhập số điện thoại!")),
      );
      return;
    }

    setState(() {
      _otpSent = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("OTP đã gửi đến ${_phoneController.text}")),
    );
  }

  void _verifyOtp() {
    if (_otpController.text == "123456") { // giả lập OTP
      setState(() {
        _twoFactorEnabled = true;
        _otpVerified = true;
      });
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("2FA đã được bật thành công!")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("OTP không hợp lệ!")),
      );
    }
  }

  void _showOtpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Xác thực số điện thoại"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _otpController,
              decoration: const InputDecoration(
                labelText: "Nhập mã OTP",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _verifyOtp,
              child: const Text("Xác thực"),
            ),
          ],
        ),
      ),
    );
  }

  void _toggle2FA() {
    if (!_twoFactorEnabled) {
      _phoneController.text = "";
      _otpController.text = "";
      _otpSent = false;
      _otpVerified = false;

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Bật xác thực 2 bước (2FA)"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _phoneController,
                decoration: const InputDecoration(
                  labelText: "Số điện thoại",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _sendOtp,
                child: const Text("Gửi OTP"),
              ),
              if (_otpSent) ...[
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _showOtpDialog,
                  child: const Text("Nhập OTP"),
                ),
              ]
            ],
          ),
        ),
      );
    } else {
      setState(() {
        _twoFactorEnabled = false;
        _otpVerified = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("2FA đã được tắt")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cài đặt bảo mật"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Đổi mật khẩu",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _currentPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Mật khẩu hiện tại",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _newPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Mật khẩu mới",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _confirmPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Xác nhận mật khẩu mới",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            Center(
              child: ElevatedButton(
                onPressed: _changePassword,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Đổi mật khẩu",
                  style: TextStyle(color: Color.fromARGB(255, 15, 14, 14), fontSize: 18),
                ),
              ),
            ),
            const SizedBox(height: 40),
            const Divider(thickness: 1),
            const SizedBox(height: 20),
            const Text(
              "Xác thực 2 bước (2FA)",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            SwitchListTile(
              title: const Text("Bật xác thực 2 bước để tăng cường bảo mật tài khoản"),
              value: _twoFactorEnabled,
              onChanged: (val) => _toggle2FA(),
              activeThumbColor: Colors.deepPurple,
            ),
            if (_twoFactorEnabled && _otpVerified)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  "2FA đang bật và đã xác thực",
                  style: TextStyle(color: Colors.green[700], fontWeight: FontWeight.bold),
                ),
              )
          ],
        ),
      ),
    );
  }
}
