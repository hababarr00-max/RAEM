import 'package:flutter/material.dart';

void main() {
  runApp(const RaemApp());
}

class RaemApp extends StatefulWidget {
  const RaemApp({super.key});

  @override
  State<RaemApp> createState() => _RaemAppState();
}

class _RaemAppState extends State<RaemApp> {
  bool isArabic = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: MyHomePage(
        isArabic: isArabic,
        onToggleLang: () {
          setState(() {
            isArabic = !isArabic;
          });
        },
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  final bool isArabic;
  final VoidCallback onToggleLang;
  const MyHomePage({super.key, required this.isArabic, required this.onToggleLang});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF24262B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF24262B),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        title: Text(
          isArabic ? 'الرئيسية' : 'Home',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          const SizedBox(width: 20),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
          const SizedBox(width: 12),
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
            isArabic ? 'اتصال بلا حدود' : 'Connect Without Limits',
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _action(
                    icon: Icons.chat_bubble_outline,
                    title: isArabic ? 'محادثة' : 'Chat',
                    subtitle: isArabic ? 'ابدأ محادثة جديدة' : 'Start new chat',
                    color: const Color(0xFFD0D0D0),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _action(
                    icon: Icons.group_outlined,
                    title: isArabic ? 'المجموعات' : 'Groups',
                    subtitle: isArabic ? 'انضم للمجموعات' : 'Join groups',
                    color: const Color(0xFFD0D0D0),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _action(
                    icon: Icons.forum_outlined,
                    title: isArabic ? 'المنتدى' : 'Forum',
                    subtitle: isArabic ? 'ناقش مع الجميع' : 'Discuss with all',
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: onToggleLang,
                    child: _action(
                      icon: Icons.language,
                      title: isArabic ? 'English' : 'العربية',
                      subtitle: isArabic ? 'تغيير اللغة' : 'Change Language',
                      color: const Color(0xFFD0D0D0),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Text(
            isArabic ? 'حديث لك مع RAEM' : 'Talk with RAEM',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _action({required IconData icon, required String title, required String subtitle, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF24262B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF777777)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 7),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
