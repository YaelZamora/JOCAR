import 'dart:async';
import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';

class IngenieriaCompromisoSection extends StatefulWidget {
  final bool isDesktop;
  final ScrollController scrollController;

  const IngenieriaCompromisoSection({
    super.key,
    required this.isDesktop,
    required this.scrollController,
  });

  @override
  State<IngenieriaCompromisoSection> createState() =>
      _IngenieriaCompromisoSectionState();
}

class _IngenieriaCompromisoSectionState
    extends State<IngenieriaCompromisoSection> {
  int _selectedImageIndex = 0;
  Timer? _timer;
  bool _isImageHovered = false;
  bool _isLinkHovered = false;

  final List<String> _photos = const [
    'assets/ingenieria_2.jpg',
    'assets/ingenieria_1.jpg',
    'assets/ingenieria_3.jpg',
    'assets/ingenieria_4.jpg',
  ];

  final List<String> _captions = const [
    'Estructuras y Soldadura Industrial',
    'Inspección Eléctrica y Centros de Carga',
    'Supervisión de Inversores y Tableros',
    'Instalación y Conexión de Sistemas Fotovoltaicos',
  ];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (mounted && !_isImageHovered) {
        setState(() {
          _selectedImageIndex = (_selectedImageIndex + 1) % _photos.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Left column: Interactive Image Showcase
    final Widget imageColumn = MouseRegion(
      onEnter: (_) => setState(() => _isImageHovered = true),
      onExit: (_) => setState(() => _isImageHovered = false),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              // Background offset colored container
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                left: _isImageHovered ? 0 : -14,
                top: _isImageHovered ? 0 : 14,
                right: _isImageHovered ? 0 : 14,
                bottom: _isImageHovered ? 0 : -14,
                child: Container(
                  decoration: BoxDecoration(
                    color: colorPrimary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              // Main image container
              Container(
                height: widget.isDesktop ? 380 : 280,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: colorPrimary.withValues(alpha: 0.15),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Stack(
                    children: [
                      // Animated crossfade image
                      Positioned.fill(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 600),
                          switchInCurve: Curves.easeInOut,
                          switchOutCurve: Curves.easeInOut,
                          transitionBuilder:
                              (Widget child, Animation<double> animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                          child: Image.asset(
                            _photos[_selectedImageIndex],
                            key: ValueKey<int>(_selectedImageIndex),
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                      ),
                      // Gradient overlay for bottom caption
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: 70,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.8),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Caption
                      Positioned(
                        left: 16,
                        right: 16,
                        bottom: 12,
                        child: Text(
                          _captions[_selectedImageIndex],
                          style: labelSmStyle(
                            color: Colors.white,
                          ).copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      // Top Badge
                      Positioned(
                        top: 12,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: colorPrimary.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.engineering,
                                color: Colors.white,
                                size: 14,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'PROYECTO EN CAMPO',
                                style: labelSmStyle(
                                  color: Colors.white,
                                ).copyWith(fontSize: 10, letterSpacing: 0.8),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Thumbnails row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_photos.length, (index) {
              final isSelected = index == _selectedImageIndex;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedImageIndex = index;
                  });
                },
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: isSelected ? 56 : 48,
                    height: isSelected ? 42 : 36,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: isSelected ? colorSecondary : Colors.transparent,
                        width: 2,
                      ),
                      boxShadow: [
                        if (isSelected)
                          BoxShadow(
                            color: colorSecondary.withValues(alpha: 0.3),
                            blurRadius: 8,
                          ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: Image.asset(
                        _photos[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );

    // Right column: Content, Stats & Link
    final Widget contentColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Compromiso con la Excelencia Industrial',
          style: headlineLgStyle(color: colorPrimary).copyWith(
            fontSize: widget.isDesktop ? 32 : 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Nuestros procesos están diseñados para minimizar el tiempo de inactividad de su empresa. Integramos diagnóstico digital con mano de obra altamente calificada y ejecución precisa en campo.',
          style: bodyLgStyle(color: colorOnSurfaceVariant),
        ),
        const SizedBox(height: 40),

        // Stats row (2 columns)
        Row(
          children: [
            Expanded(
              child: _buildStatItem('15+', 'Años de Experiencia'),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: _buildStatItem('500+', 'Proyectos Exitosos'),
            ),
          ],
        ),
        const SizedBox(height: 48),

        // Text Link with hover effect
        MouseRegion(
          onEnter: (_) => setState(() => _isLinkHovered = true),
          onExit: (_) => setState(() => _isLinkHovered = false),
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () {
              // Scroll to Contact form
              widget.scrollController.animateTo(
                widget.scrollController.position.maxScrollExtent,
                duration: const Duration(milliseconds: 1000),
                curve: Curves.easeInOut,
              );
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Conocer más sobre nuestros estándares',
                  style: bodyMdStyle(color: colorPrimary).copyWith(
                    fontWeight: FontWeight.bold,
                    decoration: _isLinkHovered
                        ? TextDecoration.underline
                        : TextDecoration.none,
                  ),
                ),
                const SizedBox(width: 8),
                AnimatedSlide(
                  offset: _isLinkHovered ? const Offset(0.3, 0) : Offset.zero,
                  duration: const Duration(milliseconds: 200),
                  child: const Icon(
                    Icons.arrow_forward,
                    color: colorPrimary,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 80.0),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1280),
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: widget.isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 5, child: imageColumn),
                    const SizedBox(width: 64),
                    Expanded(flex: 6, child: contentColumn),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    imageColumn,
                    const SizedBox(height: 48),
                    contentColumn,
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String val, String desc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          val,
          style: displayLgStyle(color: colorPrimary).copyWith(
            fontSize: 44,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          desc.toUpperCase(),
          style: labelSmStyle(
            color: colorOnSurfaceVariant.withValues(alpha: 0.6),
          ).copyWith(letterSpacing: 1.2),
        ),
      ],
    );
  }
}

