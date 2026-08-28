import 'dart:async';
import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';
import 'package:jocar_web/widgets/angle_divider_top_clipper.dart';

class CapitalHumanoHeroSection extends StatefulWidget {
  final bool isDesktop;
  final ScrollController scrollController;

  const CapitalHumanoHeroSection({
    super.key,
    required this.isDesktop,
    required this.scrollController,
  });

  @override
  State<CapitalHumanoHeroSection> createState() =>
      _CapitalHumanoHeroSectionState();
}

class _CapitalHumanoHeroSectionState extends State<CapitalHumanoHeroSection> {
  int _currentImageIndex = 0;
  Timer? _timer;

  final List<String> _photos = const [
    'assets/capital_humano_5.jpg',
    'assets/capital_humano_4.jpg',
    'assets/capital_humano_3.jpg',
    'assets/capital_humano_1.jpg',
    'assets/capital_humano_2.jpg',
  ];

  final List<String> _captions = const [
    'Equipos Certificados y Casos de Éxito',
    'Capacitación Técnica en Aula y Habilidades',
    'Operación Práctica y Seguridad en Montacargas',
    'Entrenamiento en Alturas y Plataformas Genie',
    'Seguridad e Higiene en Mantenimiento Industrial',
  ];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (mounted) {
        setState(() {
          _currentImageIndex = (_currentImageIndex + 1) % _photos.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _buildCutButton({
    required String text,
    required VoidCallback onPressed,
    Color? bgColor,
    Color? textColor,
    BorderSide border = BorderSide.none,
    IconData? icon,
    double verticalPadding = 16,
    double horizontalPadding = 24,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor ?? colorPrimary,
        elevation: (bgColor == Colors.transparent || bgColor == null) ? 0 : 4,
        padding: EdgeInsets.symmetric(
          vertical: verticalPadding,
          horizontal: horizontalPadding,
        ),
        shape: const BeveledRectangleBorder(
          borderRadius: BorderRadius.only(bottomRight: Radius.circular(12)),
        ),
        side: border,
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: labelSmStyle(
              color: textColor ?? Colors.white,
            ).copyWith(fontWeight: FontWeight.bold),
          ),
          if (icon != null) ...[
            const SizedBox(width: 8),
            Icon(icon, size: 16, color: textColor ?? Colors.white),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget leftContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: colorSecondaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'TRANSFORMACIÓN ORGANIZACIONAL',
            style: labelSmStyle(
              color: colorOnSecondaryContainer,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Desarrollo de Capital Humano',
          style: displayLgStyle(
            color: Colors.white,
            fontSize: widget.isDesktop ? 54.0 : 34.0,
          ),
        ),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: Text(
            'Impulsamos el potencial de su organización a través de programas integrales de capacitación, asesoría para certificación y cumplimiento normativo. Transformamos el talento en resultados estratégicos.',
            style: bodyLgStyle(
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
        ),
        const SizedBox(height: 40),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildCutButton(
              text: 'Optimiza tu equipo humano',
              bgColor: Colors.white,
              textColor: colorPrimary,
              onPressed: () {
                widget.scrollController.animateTo(
                  widget.scrollController.position.maxScrollExtent -
                      600,
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeInOut,
                );
              },
            ),
            _buildCutButton(
              text: 'Asesoría en Certificaciones',
              bgColor: Colors.transparent,
              textColor: colorSecondaryContainer,
              border: const BorderSide(
                color: colorSecondaryContainer,
                width: 2,
              ),
              onPressed: () {
                widget.scrollController.animateTo(
                  600,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
            ),
          ],
        ),
      ],
    );

    return ClipPath(
      clipper: const AngleDividerTopClipper(),
      child: Container(
        color: colorPrimary,
        child: Stack(
          children: [
            // 1. Background Carousel with Smooth Cross-Fade and High Opacity
            Positioned.fill(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 1200),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                child: Image.asset(
                  _photos[_currentImageIndex],
                  key: ValueKey<int>(_currentImageIndex),
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),

            // 2. High-Visibility Gradient Overlay: Solid blue on left for text, completely clear on right for vivid photos
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      colorPrimary.withValues(alpha: 0.96),
                      colorPrimary.withValues(alpha: 0.82),
                      colorPrimary.withValues(alpha: 0.30),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.38, 0.72, 1.0],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),
            ),

            // 3. Foreground Content
            Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 1280),
                padding: EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: widget.isDesktop ? 100.0 : 60.0,
                ),
                child: Row(
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: widget.isDesktop ? 680 : double.infinity,
                      ),
                      child: leftContent,
                    ),
                  ],
                ),
              ),
            ),

            // 4. Photo Caption Badge at Bottom-Right
            if (widget.isDesktop)
              Positioned(
                right: 32,
                bottom: 28,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.verified,
                        color: colorSecondaryContainer,
                        size: 14,
                      ),
                      const SizedBox(width: 8),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        child: Text(
                          _captions[_currentImageIndex],
                          key: ValueKey<int>(_currentImageIndex),
                          style: labelSmStyle(
                            color: Colors.white,
                          ).copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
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
}
