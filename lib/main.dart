import 'package:flutter/material.dart';

void main() => runApp(const SuSayarApp());

class SuSayarApp extends StatefulWidget {
  const SuSayarApp({super.key});
  @override
  State<SuSayarApp> createState() => _SuSayarAppState();
}

class _SuSayarAppState extends State<SuSayarApp> {
  final GlobalKey<NavigatorState> _navKey = GlobalKey<NavigatorState>();
  ThemeMode _themeMode = ThemeMode.light;

  // Tema’lar (M3)
  ThemeData get _light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0E73CE)),
      );

  ThemeData get _dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0E73CE),
          brightness: Brightness.dark,
        ),
      );

  void _toggleTheme(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navKey,
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: _light,
      darkTheme: _dark,
      home: SplashScreen(
        onGuest: () {
          _navKey.currentState!.pushReplacement(
            MaterialPageRoute(
              builder: (_) => HomeShell(
                isDark: _themeMode == ThemeMode.dark,
                onThemeChanged: _toggleTheme,
              ),
            ),
          );
        },
        onLogin: () {
          _navKey.currentState!.push(
            MaterialPageRoute(builder: (_) => const _Dummy('Kayıt / Giriş')),
          );
        },
      ),
    );
  }
}

/* -----------------------------------------------------------
 *  SPLASH (Giriş) Ekranı
 * ----------------------------------------------------------*/
class SplashScreen extends StatelessWidget {
  final VoidCallback onGuest;
  final VoidCallback onLogin;
  const SplashScreen({super.key, required this.onGuest, required this.onLogin});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Arka plan resmi (yoksa degrade’yi gösterir)
          Image.asset(
            'assets/splash_bg.png',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [cs.primary.withOpacity(.25), cs.surface],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              );
            },
          ),
          // Hafif karartma
          Container(color: Colors.black.withOpacity(0.08)),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  const _Headline(
                    text:
                        'Kendin ve çocukların için\nbir şeyler yapmaya hazır\nmısın?',
                  ),
                  const Spacer(),
                  const Text(
                    'SuSayar',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 40,
                      letterSpacing: .5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _FilledCapsuleButton(
                    text: 'GİRİŞ YAP / KAYIT OL',
                    onTap: onLogin,
                  ),
                  const SizedBox(height: 16),
                  _OutlinedCapsuleButton(
                    text: 'MİSAFİR',
                    onTap: onGuest,
                    borderColor: Colors.white.withOpacity(.95),
                    textColor: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Headline extends StatelessWidget {
  final String text;
  const _Headline({required this.text});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 34,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}

class _FilledCapsuleButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const _FilledCapsuleButton({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: Material(
          elevation: 4,
          borderRadius: BorderRadius.circular(36),
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(36),
              gradient: LinearGradient(
                colors: [cs.primary, cs.primary.withOpacity(.75)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(36),
              onTap: onTap,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: Text(
                    'GİRİŞ YAP / KAYIT OL',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      letterSpacing: .3,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OutlinedCapsuleButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color borderColor;
  final Color textColor;
  const _OutlinedCapsuleButton({
    required this.text,
    required this.onTap,
    required this.borderColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: InkWell(
          borderRadius: BorderRadius.circular(36),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0),
              borderRadius: BorderRadius.circular(36),
              border: Border.all(color: borderColor, width: 2),
            ),
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w700,
                  letterSpacing: .3,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* -----------------------------------------------------------
 *  HOME (Ana) Shell
 * ----------------------------------------------------------*/
class HomeShell extends StatelessWidget {
  final bool isDark;
  final void Function(ThemeMode) onThemeChanged;
  const HomeShell({super.key, required this.isDark, required this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SuSayar'),
        actions: [
          Row(
            children: [
              Icon(isDark ? Icons.nightlight_round : Icons.wb_sunny_outlined,
                  size: 18, color: cs.onSurfaceVariant),
              const SizedBox(width: 6),
              Text(isDark ? 'Gece Modu' : 'Gündüz Modu',
                  style: TextStyle(color: cs.onSurfaceVariant)),
              const SizedBox(width: 8),
              Switch.adaptive(
                value: isDark,
                onChanged: (v) =>
                    onThemeChanged(v ? ThemeMode.dark : ThemeMode.light),
              ),
              const SizedBox(width: 8),
            ],
          )
        ],
      ),
      body: LayoutBuilder(
        builder: (context, c) {
          final wide = c.maxWidth >= 900;
          if (wide) {
            return Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: const DailyFootprintCard()),
                  const SizedBox(width: 12),
                  Expanded(child: const _QuickGrid()),
                ],
              ),
            );
          }
          // dar ekran
          return ListView(
            padding: const EdgeInsets.all(12),
            children: const [
              DailyFootprintCard(),
              SizedBox(height: 12),
              _QuickGrid(),
            ],
          );
        },
      ),
    );
  }
}

/* -----------------------------------------------------------
 *  Günlük Su Ayak İzi Kartı (kırmızı gradient halka ile)
 * ----------------------------------------------------------*/
class DailyFootprintCard extends StatelessWidget {
  const DailyFootprintCard({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    const double valueLt = 135; // örnek tüketim
    const double goalLt = 120;  // örnek hedef

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.shield_moon_rounded, size: 18, color: cs.primary),
                const SizedBox(width: 8),
                Text('Günlük Su Ayak İzi',
                    style: TextStyle(
                        color: cs.onSurface, fontWeight: FontWeight.w700)),
                const Spacer(),
                Icon(Icons.tune_rounded, size: 20, color: cs.onSurfaceVariant),
              ],
            ),
            const SizedBox(height: 10),
            Center(
              child: GradientGauge(
                valueLiters: valueLt,
                goalLiters: goalLt,
                size: 190,
                stroke: 18,
                gradientColors: const [Color(0xFFE53935), Color(0xFFB71C1C)],
                trackColor: cs.onSurface.withOpacity(.20),
                centerBuilder: (_) => Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      valueLt.toStringAsFixed(0) + ' L',
                      style: TextStyle(
                        color: cs.onSurface,
                        fontWeight: FontWeight.w800,
                        fontSize: 26,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text('Hedef: ${goalLt.toStringAsFixed(0)} L',
                        style: TextStyle(
                            color: cs.onSurfaceVariant, fontSize: 12.5)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Hedefi aşıyorsun (+${(valueLt - goalLt).toStringAsFixed(0)} L). Küçük dokunuşlarla azaltalım.',
              style: const TextStyle(
                color: Color(0xFFE53935),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _tipChip(context, 'Kısa duş'),
                _tipChip(context, 'Bulaşık makinede'),
                _tipChip(context, 'Sifonu yarım çek'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _tipChip(BuildContext context, String label) {
    final cs = Theme.of(context).colorScheme;
    return Chip(
      avatar: Icon(Icons.check_rounded, size: 16, color: cs.primary),
      label: Text(label, style: TextStyle(color: cs.onSurface)),
      shape: StadiumBorder(side: BorderSide(color: cs.outlineVariant)),
      backgroundColor: cs.surface,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}

/* -----------------------------------------------------------
 *  6’lı Hızlı Menü Grid’i
 * ----------------------------------------------------------*/
class _QuickGrid extends StatelessWidget {
  const _QuickGrid();

  @override
  Widget build(BuildContext context) {
    final items = <({IconData icon, String title})>[
      (icon: Icons.home_rounded, title: 'Hane Bilgileri'),
      (icon: Icons.flag_rounded, title: 'Hedeflerim'),
      (icon: Icons.camera_alt_rounded, title: 'Sayaç Okuma'),
      (icon: Icons.bar_chart_rounded, title: 'Şehrin Durumu'),
      (icon: Icons.history_rounded, title: 'Geçmiş'),
      (icon: Icons.settings_rounded, title: 'Ayarlar'),
    ];

    return GridView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.25,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemBuilder: (context, i) {
        final it = items[i];
        return InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => _Dummy(it.title)),
          ),
          child: Card(
            elevation: 0,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(it.icon, size: 28, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(height: 12),
                  Text(
                    it.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/* -----------------------------------------------------------
 *  Gradient Gauge (yeniden kullanılabilir halka)
 * ----------------------------------------------------------*/
class GradientGauge extends StatelessWidget {
  final double valueLiters;
  final double goalLiters;
  final double size;
  final double stroke;
  final List<Color> gradientColors;
  final Color trackColor;
  final Widget Function(double progress)? centerBuilder;

  const GradientGauge({
    super.key,
    required this.valueLiters,
    required this.goalLiters,
    this.size = 180,
    this.stroke = 16,
    this.gradientColors = const [Color(0xFFE53935), Color(0xFFB71C1C)],
    this.trackColor = const Color(0xFFE5E7EB),
    this.centerBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (goalLiters <= 0)
        ? 0.0
        : (valueLiters / goalLiters).clamp(0.0, 2.0).toDouble();

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _GaugePainter(
          progress: progress,
          stroke: stroke,
          gradient: SweepGradient(
            startAngle: -3.14159 / 2,
            endAngle: 3 * 3.14159 / 2,
            colors: gradientColors,
          ),
          trackColor: trackColor,
        ),
        child: Center(child: centerBuilder?.call(progress)),
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double progress; // 0..2
  final double stroke;
  final SweepGradient gradient;
  final Color trackColor;

  _GaugePainter({
    required this.progress,
    required this.stroke,
    required this.gradient,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - stroke) / 2;

    // Track
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.14159 / 2,
      2 * 3.14159,
      false,
      trackPaint,
    );

    // Dolum
    final sweep = (2 * 3.14159) * progress.clamp(0.0, 1.0);
    final fgPaint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.14159 / 2,
      sweep,
      false,
      fgPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _GaugePainter old) =>
      old.progress != progress ||
      old.stroke != stroke ||
      old.trackColor != trackColor ||
      old.gradient != gradient;
}

/* -----------------------------------------------------------
 *  Yer tutucu sayfa
 * ----------------------------------------------------------*/
class _Dummy extends StatelessWidget {
  final String title;
  const _Dummy(this.title, {super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text(title)),
    );
  }
}
