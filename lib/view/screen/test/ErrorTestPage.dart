import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String? selectedUsername;
  List<String> usernames = [];

  // جلب مسار الملف
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  // إنشاء الملف
  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/usernames.txt');
  }

  // تحميل البيانات من الملف
  Future<void> loadUsernames() async {
    try {
      final file = await _localFile;
      if (await file.exists()) {
        String content = await file.readAsString();
        setState(() {
          usernames = content.split('\n'); // كل اسم في سطر
          if (usernames.isNotEmpty) selectedUsername = usernames.last;
        });
      }
    } catch (e) {
      print('Error loading usernames: $e');
    }
  }

  // حفظ اسم جديد
  Future<void> saveUsername(String username) async {
    if (username.isEmpty) return;
    final file = await _localFile;

    if (!usernames.contains(username)) {
      usernames.add(username);
      await file.writeAsString(usernames.join('\n'));
    }

    setState(() {
      selectedUsername = username;
    });
  }

  @override
  void initState() {
    super.initState();
    loadUsernames();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تسجيل الدخول')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: selectedUsername,
              decoration: InputDecoration(labelText: 'اختر اسم المستخدم'),
              items: usernames
                  .map((name) => DropdownMenuItem(
                value: name,
                child: Text(name),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedUsername = value;
                });
              },
              onSaved: (value) {
                selectedUsername = value;
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (selectedUsername != null && selectedUsername!.isNotEmpty) {
                  saveUsername(selectedUsername!);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('تم حفظ الاسم كتذكير')),
                  );
                }
              },
              child: Text('حفظ الاسم كتذكير'),
            ),
          ],
        ),
      ),
    );
  }
}
