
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
  late bool isArabic;

  @override
  void initState() {
    super.initState();
    isArabic = WidgetsBinding.instance.platformDispatcher.locale
            .languageCode ==
        'ar';
  }

  void toggleLanguage() {
    setState(() {
      isArabic = !isArabic;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090909),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFC0C0C0),
          secondary: Color(0xFF999999),
          surface: Color(0xFF181818),
        ),
        useMaterial3: true,
      ),
      home: RaemHome(
        isArabic: isArabic,
        onLanguageChange: toggleLanguage,
      ),
    );
  }
}

class RaemHome extends StatelessWidget {
  final bool isArabic;
  final VoidCallback onLanguageChange;

  const RaemHome({
    super.key,
    required this.isArabic,
    required this.onLanguageChange,
  });

  void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF444444),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection:
          isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF090909),
          title: const Text(
            'RAEM',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 4,
              color: Color(0xFFC0C0C0),
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: onLanguageChange,
              icon: const Icon(
                Icons.language,
                color: Color(0xFFC0C0C0),
              ),
              tooltip: 'Language',
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 35),

                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF202020),
                    border: Border.all(
                      color: const Color(0xFFC0C0C0),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.08),
                        blurRadius: 25,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.forum_rounded,
                    size: 52,
                    color: Color(0xFFC0C0C0),
                  ),
                ),

                const SizedBox(height: 22),

                const Text(
                  'RAEM',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 8,
                    color: Color(0xFFC0C0C0),
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  isArabic
                      ? 'دردش ومكالمات بلا حدود'
                      : 'Chat and Calls Without Limits',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 55),

                buildAction(
                  context,
                  icon: Icons.login_rounded,
                  title: isArabic ? 'تسجيل الدخول' : 'Login',
                  onTap: () => showMessage(
                    context,
                    isArabic
                        ? 'تسجيل الدخول قريبًا'
                        : 'Login coming soon',
                  ),
                ),

                const SizedBox(height: 16),

                buildAction(
                  context,
                  icon: Icons.person_add_alt_1,
                  title: isArabic
                      ? 'إنشاء حساب جديد'
                      : 'Create New Account',
                  onTap: () => showMessage(
                    context,
                    isArabic
                        ? 'إنشاء الحساب قريبًا'
                        : 'Account creation coming soon',
                  ),
                  filled: true,
                ),

                const SizedBox(height: 35),

                Row(
                  children: [
                    Expanded(child: feature(Icons.chat, isArabic ? 'دردشة' : 'Chat')),
                    const SizedBox(width: 12),
                    Expanded(child: feature(Icons.call, isArabic ? 'مكالمات' : 'Calls')),
                    const SizedBox(width: 12),
                    Expanded(child: feature(Icons.lock, isArabic ? 'خصوصية' : 'Privacy')),
                  ],
                ),

                const SizedBox(height: 55),

                Text(
                  isArabic
                      ? 'RAEM — عالمك، تواصلك'
                      : 'RAEM — Your World, Your Connection',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white38,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildAction(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool filled = false,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: filled
          ? ElevatedButton.icon(
              onPressed: onTap,
              icon: Icon(icon, color: Colors.black),
              label: Text(
                title,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFC0C0C0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            )
          : OutlinedButton.icon(
              onPressed: onTap,
              icon: Icon(icon, color: const Color(0xFFC0C0C0)),
              label: Text(
                title,
                style: const TextStyle(
                  color: Color(0xFFC0C0C0),
                  fontSize: 16,
                ),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(
                  color: Color(0xFF777777),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
    );
  }

  Widget feature(IconData icon, String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF181818),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF333333)),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFFC0C0C0), size: 25),
          const SizedBox(height: 9),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
