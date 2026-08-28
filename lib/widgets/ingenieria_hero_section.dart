import 'dart:async';
import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';
import 'package:jocar_web/widgets/angle_divider_top_clipper.dart';
import 'package:jocar_web/widgets/cut_corner_button.dart';

class IngenieriaHeroSection extends StatefulWidget {
  final bool isDesktop;
  final ScrollController scrollController;

  const IngenieriaHeroSection({
    super.key,
    required this.isDesktop,
    required this.scrollController,
  });

  @override
  State<IngenieriaHeroSection> createState() => _IngenieriaHeroSectionState();
}

class _IngenieriaHeroSectionState extends State<IngenieriaHeroSection> {
  int _currentImageIndex = 0;
  Timer? _carouselTimer;

  final List<String> _carouselImages = const [
    'assets/ingenieria_2.jpg',
    'assets/ingenieria_1.jpg',
    'assets/ingenieria_3.jpg',
    'assets/ingenieria_4.jpg',
  ];

  final List<String> _captions = const [
    'Estructuras Metálicas, Soldadura y Ensamble Industrial',
    'Diagnóstico Eléctrico y Centros de Carga',
    'Supervisión de Inversores Fotovoltaicos y Tableros',
    'Instalación de Protecciones y Sistemas Solares',
  ];

  @override
  void initState() {
    super.initState();
    _startCarousel();
  }

  void _startCarousel() {
    _carouselTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (mounted) {
        setState(() {
          _currentImageIndex =
              (_currentImageIndex + 1) % _carouselImages.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _carouselTimer?.cancel();
    super.dispose();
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
            'SERVICIOS INDUSTRIALES',
            style: labelSmStyle(
              color: colorOnSecondaryContainer,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Servicios de Ingeniería',
          style: displayLgStyle(
            color: Colors.white,
            fontSize: widget.isDesktop ? 54.0 : 34.0,
          ),
        ),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Text(
            'Soluciones integrales de infraestructura, mantenimiento y diseño técnico para plantas industriales y entornos corporativos de alta demanda.',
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
            CutCornerButton(
              text: 'Consultar Proyecto',
              isSecondaryContainer: true,
              horizontalPadding: 32,
              verticalPadding: 18,
              onPressed: () {
                widget.scrollController.animateTo(
                  widget.scrollController.position.maxScrollExtent,
                  duration: const Duration(milliseconds: 1000),
                  curve: Curves.easeInOut,
                );
              },
            ),
            CutCornerButton(
              text: 'Ver Portafolio',
              isSecondaryBorder: true,
              horizontalPadding: 32,
              verticalPadding: 18,
              onPressed: () {
                widget.scrollController.animateTo(
                  widget.isDesktop ? 550 : 650,
                  duration: const Duration(milliseconds: 800),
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
                  _carouselImages[_currentImageIndex],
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
                        Icons.camera_alt_outlined,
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
