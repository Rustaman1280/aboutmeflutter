import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio',
      theme: ThemeData(
        brightness: Brightness.dark,
        fontFamily: 'Roboto',
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00C853),
          secondary: Color(0xFF1DE9B6),
          surface: Color(0xFF0D0F0E),
          background: Color(0xFF06130C),
        ),
        scaffoldBackgroundColor: const Color(0xFF06130C),
        useMaterial3: true,
      ),
      home: const PortfolioHomePage(),
    );
  }
}

// Backwards compatibility: existing tests or code may still reference MyApp.
// This simply re-uses the new PortfolioApp configuration.
class MyApp extends PortfolioApp {
  const MyApp({super.key});
}

class PortfolioHomePage extends StatelessWidget {
  const PortfolioHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const _RadialBackground(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _TopBar(),
                  const SizedBox(height: 24),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final maxW = constraints.maxWidth;
                        return SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(minHeight: constraints.maxHeight - 40),
                            child: IntrinsicHeight(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _HeroTitle(maxWidth: maxW),
                                  const SizedBox(height: 28),
                                  Expanded(
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: _PhotoAndSocials(maxWidth: maxW),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Center(
                                    child: _GlassButton(
                                      onTap: () => _showBiodataDialog(context),
                                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: const [
                                          Icon(Icons.info_outline, size: 18),
                                          SizedBox(width: 8),
                                          Text('LIHAT SELENGKAPNYA'),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 40),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void _showBiodataDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierColor: Colors.black87.withOpacity(0.6),
    builder: (ctx) {
      return Dialog(
        backgroundColor: const Color(0xFF0F1914).withOpacity(0.85),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24), side: BorderSide(color: Colors.white12)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 22, 24, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.badge_outlined, color: Colors.white70),
                    const SizedBox(width: 10),
                    const Text('Biodata', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: .5)),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.of(ctx).pop(),
                      tooltip: 'Tutup',
                    )
                  ],
                ),
                const SizedBox(height: 8),
                const Divider(height: 1, color: Colors.white12),
                const SizedBox(height: 18),
                _BiodataRow(label: 'Nama', value: 'Rustaman Delvianova'),
                _BiodataRow(label: 'Profesi', value: 'Pelajar Mobile Developer'),
                _BiodataRow(label: 'Domisili', value: 'Garut'),
                _BiodataRow(label: 'Email', value: 'rustamandelvianova@gmail.com'),
                _BiodataRow(label: 'Telepon', value: '+62 813-1234-5678'),
                _BiodataRow(label: 'Skill', value: 'Flutter, Dart, UI/UX, API Integration'),
                const SizedBox(height: 26),
                Align(
                  alignment: Alignment.centerRight,
                  child: _GlassButton(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    onTap: () => Navigator.of(ctx).pop(),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.check_circle_outline, size: 18),
                        SizedBox(width: 8),
                        Text('TUTUP'),
                      ],
                    ),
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

class _BiodataRow extends StatelessWidget {
  final String label;
  final String value;
  const _BiodataRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.white70,
                letterSpacing: .5,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, height: 1.2),
            ),
          )
        ],
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('ROESTMN', style: Theme.of(context).textTheme.titleMedium?.copyWith(letterSpacing: 2, fontWeight: FontWeight.w600)),
        const Spacer(),
        _GlassButton(
          onTap: () async {
            final uri = Uri.parse('https://rus.my.id');
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri, mode: LaunchMode.externalApplication);
            }
          },
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: const [
              Icon(Icons.description, size: 16),
              SizedBox(width: 6),
              Text('CV'),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeroTitle extends StatelessWidget {
  final double maxWidth;
  const _HeroTitle({required this.maxWidth});

  TextStyle get base => const TextStyle(fontSize: 50, fontWeight: FontWeight.w800, height: 0.95, letterSpacing: -1);

  @override
  Widget build(BuildContext context) {
    final isSmall = maxWidth < 430;
    final size = isSmall ? 40.0 : 52.0;
    final style = base.copyWith(fontSize: size);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: style,
            children: const [
              TextSpan(text: 'HALO\n'),
              TextSpan(text: 'INI ADALAH,\n'),
              TextSpan(text: 'BIODATA SAYA\n'),
              TextSpan(text: 'ROESTMN'),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.white24, width: 1),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: const Text('RUSTAMAN DELVIANOVA', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1)),
                ),
                const SizedBox(height: 6),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF00C853),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: const Text('MOBILE DEVELOPER', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, letterSpacing: 1, color: Colors.black)),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _PhotoAndSocials extends StatelessWidget {
  final double maxWidth;
  const _PhotoAndSocials({required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    const double photoSize = 310.0;
    return Center(
      child: Transform.translate(
        offset: const Offset(0, -60),
        child: SizedBox(
          height: photoSize,
          width: photoSize * 0.72,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withOpacity(0.08),
                      Colors.white.withOpacity(0.02),
                    ],
                  ),
                  border: Border.all(color: Colors.white12, width: 1),
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      'assets/profile.png',
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: photoSize * 0.45,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black,
                            ],
                          ),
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
    );
  }
}

class _GlassButton extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  const _GlassButton({required this.child, this.onTap, this.padding = const EdgeInsets.all(12)});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: InkWell(
          onTap: onTap,
            child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white24, width: 1),
            ),
            child: DefaultTextStyle.merge(
              style: const TextStyle(fontWeight: FontWeight.w600, letterSpacing: 1),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}


class _RadialBackground extends StatelessWidget {
  const _RadialBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          colors: [Color(0xFF0F3D25), Color(0xFF020503)],
          radius: 1.2,
          center: Alignment(0, -0.3),
        ),
      ),
      child: CustomPaint(
        painter: _StarsPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _StarsPainter extends CustomPainter {
  final List<Offset> points;
  _StarsPainter() : points = List.generate(120, (i) => Offset(
        (i * 37 % 400).toDouble(),
        (i * 91 % 800).toDouble(),
      ));

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.12)..strokeCap = StrokeCap.round..strokeWidth = 1.2;
    for (final p in points) {
      final pos = Offset(p.dx / 400 * size.width, p.dy / 800 * size.height);
      canvas.drawPoints(PointMode.points, [pos], paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
