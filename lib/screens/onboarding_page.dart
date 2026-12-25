import 'package:flutter/material.dart';

import '../core/app_locale.dart';
import '../core/app_store.dart';
import '../core/app_theme.dart';
import '../main.dart';
import '../widgets/common_widgets.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final nameCtrl = TextEditingController();
  final chickCtrl = TextEditingController(text: 'دح');
  String selectedTheme = 'theme_0';
  int selectedAvatar = 0;
  bool saving = false;
  String? errorText;

  @override
  void dispose() {
    nameCtrl.dispose();
    chickCtrl.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final name = nameCtrl.text.trim();
    final chick = chickCtrl.text.trim();
    if (name.isEmpty) {
      setState(() => errorText = 'اكتب اسمك الأول عشان نبدأ');
      return;
    }
    if (chick.isEmpty) {
      setState(() => errorText = 'اكتب اسم الكتكوت اللي بتحبه');
      return;
    }
    setState(() {
      saving = true;
      errorText = null;
    });
    AppStore.instance.selectedTheme = selectedTheme;
    AppStore.instance.selectedAvatar = selectedAvatar;
    await AppStore.instance.completeOnboarding(name: name, chickName: chick);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = paletteFor(selectedTheme);
    return AppPaletteScope(
      palette: p,
      child: Scaffold(
        body: FuturisticBackdrop(
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 36),
              children: [
                GlassCard(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    children: [
                      const AppLogoOrb(size: 92),
                      const SizedBox(height: 16),
                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [p.accent, p.secondaryAccent],
                        ).createShader(bounds),
                        child: Text(
                          tr('أهلاً بيك في Yalla Da7', 'Welcome to Yalla Da7'),
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'سمّي كتكوتك المستقبلي عشان يوصلك باسمه في كل مكان جوه وبره التطبيق ✨',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white70, fontSize: 13.5),
                      ),
                      const SizedBox(height: 18),
                      TextField(
                        controller: nameCtrl,
                        decoration: InputDecoration(
                          labelText: tr('اسمك', 'Your Name'),
                          prefixIcon: const Icon(Icons.person_outline_rounded),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: chickCtrl,
                        decoration: InputDecoration(
                          labelText: tr('اسم الكتكوت', 'Chick Name'),
                          prefixIcon: const Icon(Icons.pets_rounded),
                        ),
                      ),
                      if (errorText != null) ...[
                        const SizedBox(height: 10),
                        Text(
                          errorText!,
                          style: TextStyle(color: p.danger, fontWeight: FontWeight.w700),
                        ),
                      ],
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: saving ? null : _finish,
                          child: Text(
                            saving
                                ? tr('جاري التجهيز...', 'Setting up...')
                                : tr('ابدأ الآن', 'Get Started'),
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                    ],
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
