import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';

const _colorOutlineVariant = Color(0xFFC3C5D7);

class TecnologiaIaVrCard extends StatefulWidget {
  final bool isDesktop;

  const TecnologiaIaVrCard({super.key, required this.isDesktop});

  @override
  State<TecnologiaIaVrCard> createState() => _TecnologiaIaVrCardState();
}

class _TecnologiaIaVrCardState extends State<TecnologiaIaVrCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: colorSurfaceContainer,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: _isHovered
                ? colorPrimary
                : _colorOutlineVariant.withValues(alpha: 0.6),
            width: _isHovered ? 1.5 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: colorPrimary.withValues(alpha: _isHovered ? 0.12 : 0.04),
              blurRadius: _isHovered ? 20 : 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        padding: const EdgeInsets.all(36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colorPrimary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.view_in_ar_outlined,
                        size: 32,
                        color: colorPrimary,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colorPrimary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'REALIDAD VIRTUAL & 3D',
                        style: labelSmStyle(
                          color: colorPrimary,
                        ).copyWith(fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Realidad Virtual y Simulación 3D',
                  style: headlineMdStyle(color: colorPrimary),
                ),
                const SizedBox(height: 12),
                Text(
                  'Desarrollo de entornos inmersivos y simuladores interactivos para capacitación técnica y gemelos digitales.',
                  style: bodyMdStyle(color: colorOnSurfaceVariant),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Column(
              children: [
                _buildBulletPoint(
                  boldPrefix: 'Simuladores Interactivos: ',
                  suffix: 'entrenamiento inmersivo seguro para operarios.',
                ),
                const SizedBox(height: 12),
                _buildBulletPoint(
                  boldPrefix: 'Gemelos Digitales (3D): ',
                  suffix: 'visualización en tiempo real de plantas y maquinaria.',
                ),
                const SizedBox(height: 12),
                _buildBulletPoint(
                  boldPrefix: 'Recorridos Virtuales: ',
                  suffix: 'supervisión remota de infraestructura industrial.',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBulletPoint({
    required String boldPrefix,
    required String suffix,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.check_circle, color: colorSecondary, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: bodyMdStyle(color: colorOnBackground).copyWith(fontSize: 13.5),
              children: [
                TextSpan(
                  text: boldPrefix,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: suffix),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
