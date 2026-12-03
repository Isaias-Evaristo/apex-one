import 'package:apex_one/core/theme/app_theme.dart';
import 'package:apex_one/features/splash/presentation/splash_screen.dart';
import 'package:material_ui/material_ui.dart';

class ApexOneApp extends StatelessWidget {
  const ApexOneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apex One',
      theme: AppTheme.light,
      home: const SplashScreen(),
    );
  }
}
