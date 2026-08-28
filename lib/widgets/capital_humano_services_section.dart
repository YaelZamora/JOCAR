import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';
import 'package:jocar_web/widgets/geometric_bg_painter.dart';
import 'package:jocar_web/widgets/training_card.dart';
import 'package:jocar_web/widgets/iso_card.dart';
import 'package:jocar_web/widgets/conocer_card.dart';

class CapitalHumanoServicesSection extends StatelessWidget {
  final bool isDesktop;

  const CapitalHumanoServicesSection({super.key, required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: colorBackground,
      child: CustomPaint(
        painter: const GeometricBgPainter(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 80.0),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 1280),
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Section Title
                  Column(
                    children: [
                      Text(
                        'Ejes de Servicio Integral',
                        style: headlineLgStyle(color: colorPrimary),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Container(height: 6, width: 96, color: colorSecondary),
                    ],
                  ),
                  const SizedBox(height: 64),

                  // Bento Layout
                  if (isDesktop) ...[
                    // Row 1: Training (7/12) + ISO Asesoría (5/12)
                    const SizedBox(
                      height: 330,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(flex: 7, child: TrainingCard()),
                          SizedBox(width: 24),
                          Expanded(flex: 5, child: IsoCard()),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Row 2: RED CONOCER
                    const ConocerCard(isDesktopLayout: true),
                  ] else ...[
                    // Vertical Stack for Mobile
                    const TrainingCard(),
                    const SizedBox(height: 24),
                    const IsoCard(),
                    const SizedBox(height: 24),
                    const ConocerCard(isDesktopLayout: false),
                  ],
                  const SizedBox(height: 48),

                  // Training Field Evidence Gallery
                  _buildTrainingGallery(isDesktop),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrainingGallery(bool isDesktop) {
    final List<Map<String, String>> items = [
      {
        'image': 'assets/capital_humano_4.jpg',
        'title': 'Capacitación en Aula',
        'desc': 'Formación grupal interactiva',
      },
      {
        'image': 'assets/capital_humano_3.jpg',
        'title': 'Manejo de Montacargas',
        'desc': 'Entrenamiento operativo y seguridad',
      },
      {
        'image': 'assets/capital_humano_1.jpg',
        'title': 'Trabajo en Alturas',
        'desc': 'Operación en plataformas móviles',
      },
      {
        'image': 'assets/capital_humano_2.jpg',
        'title': 'Seguridad en Instalaciones',
        'desc': 'Mantenimiento y normas STPS',
      },
      {
        'image': 'assets/capital_humano_5.jpg',
        'title': 'Casos de Éxito',
        'desc': 'Equipos humanos certificados',
      },
    ];

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: colorPrimary.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.photo_library_outlined,
                  color: colorSecondary, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Capacitaciones y Casos de Éxito en Campo',
                  style: headlineMdStyle(color: colorPrimary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Registros fotográficos reales de programas impartidos para empresas líderes.',
            style: bodyMdStyle(color: colorOnSurfaceVariant),
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              final double cardWidth = isDesktop
                  ? (constraints.maxWidth - (items.length - 1) * 16) / items.length
                  : (constraints.maxWidth - 16) / 2;

              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: items.map((item) {
                  return SizedBox(
                    width: isDesktop ? cardWidth : (constraints.maxWidth > 500 ? (constraints.maxWidth - 16) / 2 : double.infinity),
                    child: _GalleryItem(
                      image: item['image']!,
                      title: item['title']!,
                      desc: item['desc']!,
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _GalleryItem extends StatefulWidget {
  final String image;
  final String title;
  final String desc;

  const _GalleryItem({
    required this.image,
    required this.title,
    required this.desc,
  });

  @override
  State<_GalleryItem> createState() => _GalleryItemState();
}

class _GalleryItemState extends State<_GalleryItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: _isHovered ? colorSecondary : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: [
            if (_isHovered)
              BoxShadow(
                color: colorSecondary.withValues(alpha: 0.15),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 140,
                child: Image.asset(
                  widget.image,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                color: colorSurfaceContainerLow,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: labelSmStyle(
                        color: colorPrimary,
                      ).copyWith(fontWeight: FontWeight.bold, fontSize: 11.5),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.desc,
                      style: bodyMdStyle(
                        color: colorOnSurfaceVariant,
                      ).copyWith(fontSize: 10.5),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
