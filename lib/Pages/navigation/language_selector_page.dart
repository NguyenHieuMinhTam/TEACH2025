import 'package:flutter/material.dart';

class LanguageSelectorPage extends StatefulWidget {
  const LanguageSelectorPage({super.key});

  @override
  LanguageSelectorPageState createState() => LanguageSelectorPageState();
}

class LanguageSelectorPageState extends State<LanguageSelectorPage> {
  String _selectedLanguage = "Tiếng Việt";

  final List<Map<String, String>> _languages = [
    {"code": "vi", "name": "Tiếng Việt (Vietnamese)"},
    {"code": "en", "name": "English (English US)"},
    {"code": "zh", "name": "中文 (Chinese)"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thay đổi ngôn ngữ"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: Colors.grey[200],
      body: ListView.builder(
        itemCount: _languages.length,
        itemBuilder: (context, index) {
          final lang = _languages[index];
          final isSelected = _selectedLanguage == lang["name"];

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedLanguage = lang["name"]!;
              });
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    lang["name"]!,
                    style: const TextStyle(fontSize: 16),
                  ),
                  if (isSelected)
                    const Icon(Icons.check, color: Colors.blue, size: 22),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
