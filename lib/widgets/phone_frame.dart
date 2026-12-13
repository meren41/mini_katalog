import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Uygulama web'de (Chrome) veya Windows'ta açıldığında, ekranı bir telefon
/// çerçevesi içinde gösterir. Android/iOS cihazlarda çerçeve kullanılmaz.
class PhoneFrame extends StatelessWidget {
  final Widget child;

  const PhoneFrame({super.key, required this.child});

  /// Çerçevenin gösterilip gösterilmeyeceği.
  static bool get enabled =>
      kIsWeb || defaultTargetPlatform == TargetPlatform.windows;

  // Ekran boyutu (iPhone 14 / Pixel 7 civarı).
  static const Size _screen = Size(390, 844);
  static const double _bezel = 12;
  static const double _statusBar = 44;

  @override
  Widget build(BuildContext context) {
    final outer = MediaQuery.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ColoredBox(
      color: isDark ? const Color(0xFF26272B) : const Color(0xFFE9EBEF),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          // Pencere küçükse telefonu orantılı olarak küçült.
          child: FittedBox(
            child: Container(
              width: _screen.width + _bezel * 2,
              height: _screen.height + _bezel * 2,
              padding: const EdgeInsets.all(_bezel),
              decoration: BoxDecoration(
                color: const Color(0xFF111111),
                borderRadius: BorderRadius.circular(56),
                // Karanlık modda çerçeve arka planda kaybolmasın.
                border: Border.all(
                  color: isDark ? const Color(0xFF4A4B52) : Colors.transparent,
                  width: 2,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 40,
                    offset: Offset(0, 20),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(44),
                child: Stack(
                  children: [
                    // Uygulama, telefon boyutunda bir ekranmış gibi çizilir.
                    MediaQuery(
                      data: outer.copyWith(
                        size: _screen,
                        padding: const EdgeInsets.only(
                          top: _statusBar,
                          bottom: 20,
                        ),
                        viewPadding: const EdgeInsets.only(
                          top: _statusBar,
                          bottom: 20,
                        ),
                      ),
                      child: child,
                    ),
                    const Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: _statusBar,
                      child: _StatusBar(),
                    ),
                    // Alttaki ana ekran çubuğu.
                    Positioned(
                      bottom: 8,
                      left: 0,
                      right: 0,
                      child: IgnorePointer(
                        child: Center(
                          child: Container(
                            width: 130,
                            height: 5,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.onSurface,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Saat, kamera çentiği ve sinyal/pil ikonlarından oluşan durum çubuğu.
class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface;
    return IgnorePointer(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Row(
          children: [
            Text(
              '9:41',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: color,
                decoration: TextDecoration.none,
              ),
            ),
            const Spacer(),
            Container(
              width: 110,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            const Spacer(),
            Icon(Icons.signal_cellular_alt, size: 16, color: color),
            const SizedBox(width: 4),
            Icon(Icons.wifi, size: 16, color: color),
            const SizedBox(width: 4),
            Icon(Icons.battery_full, size: 18, color: color),
          ],
        ),
      ),
    );
  }
}
