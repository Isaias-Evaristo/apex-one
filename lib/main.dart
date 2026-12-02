import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ApexOneApp());
}

class ApexOneApp extends StatelessWidget {
  const ApexOneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apex One',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF275EFE)),
      ),
      home: const ApexOneSplashScreen(),
    );
  }
}

class ApexOneSplashScreen extends StatelessWidget {
  const ApexOneSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF8FAFF), Color(0xFFEAF0FF)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            child: Column(
              children: [
                const Spacer(flex: 3),
                Container(
                  width: 92,
                  height: 92,
                  decoration: BoxDecoration(
                    color: const Color(0xFF102A56),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x33275EFE),
                        blurRadius: 30,
                        offset: Offset(0, 14),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet_rounded,
                    color: Colors.white,
                    size: 44,
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Apex One',
                  style: TextStyle(
                    color: Color(0xFF102A56),
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Sua vida financeira, com clareza.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF60708F),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(flex: 3),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: const SizedBox(
                    width: 96,
                    child: LinearProgressIndicator(
                      value: 0.72,
                      minHeight: 4,
                      backgroundColor: Color(0xFFD8E1F5),
                      color: Color(0xFF275EFE),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Carteira digital demonstrativa',
                  style: TextStyle(
                    color: Color(0xFF7A879F),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
