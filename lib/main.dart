
import 'package:flutter/material.dart';

void main() {
  runApp(const RAEMApp());
}

class RAEMApp extends StatelessWidget {
  const RAEMApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RAEM',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101114),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFC0C0C0),
          surface: Color(0xFF202126),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic =
        WidgetsBinding.instance.platformDispatcher.locale.languageCode == 'ar';

    return Directionality(
      textDirection:
          isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF101114),
          title: const Text(
            'RAEM',
            style: TextStyle(
              color: Color(0xFFD0D0D0),
              fontSize: 27,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
            ),
          ),
          actions: const [
            Icon(Icons.search, color: Colors.white),
            SizedBox(width: 20),
            Icon(Icons.more_vert, color: Colors.white),
            SizedBox(width: 12),
          ],
        ),
        body: Column(
          children: [
            const SizedBox(height: 25),
            const CircleAvatar(
              radius: 43,
              backgroundColor: Color(0xFF303238),
              child: Icon(
                Icons.chat_bubble,
                size: 42,
                color: Color(0xFFC0C0C0),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'RAEM',
              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isArabic ? 'تواصل بلا حدود' : 'Connect Without Limits',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  _action(Icons.chat, isArabic ? 'محادثة' : 'Chat'),
                  const SizedBox(width: 10),
                  _action(Icons.call, isArabic ? 'مكالمة' : 'Call'),
                  const SizedBox(width: 10),
                  _action(Icons.video_call, isArabic ? 'فيديو' : 'Video'),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  isArabic ? 'المحادثات' : 'Chats',
                  style: const TextStyle(
                    color: Color(0xFFD0D0D0),
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.forum_outlined,
                      size: 65,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 15),
                    Text(
                      isArabic
                          ? 'ابدأ أول محادثة لك مع RAEM'
                          : 'Start your first RAEM conversation',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _action(IconData icon, String title) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 17),
        decoration: BoxDecoration(
          color: const Color(0xFF24262B),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF777777)),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFFD0D0D0), size: 27),
            const SizedBox(height: 7),
            Text(
              title,
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

