import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';

const _colorOutlineVariant = Color(0xFFC3C5D7);

class TecnologiaIaSoftwareCard extends StatefulWidget {
  final bool isDesktop;

  const TecnologiaIaSoftwareCard({super.key, required this.isDesktop});

  @override
  State<TecnologiaIaSoftwareCard> createState() =>
      _TecnologiaIaSoftwareCardState();
}

class _TecnologiaIaSoftwareCardState extends State<TecnologiaIaSoftwareCard> {
  bool _isSoftwareHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isSoftwareHovered = true),
      onExit: (_) => setState(() => _isSoftwareHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: widget.isDesktop ? 450 : null,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: _isSoftwareHovered
                ? colorPrimary
                : _colorOutlineVariant.withValues(alpha: 0.6),
            width: _isSoftwareHovered ? 1.5 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: _isSoftwareHovered ? 0.08 : 0.03),
              blurRadius: _isSoftwareHovered ? 20 : 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        padding: const EdgeInsets.all(40),
        child: _buildSoftwareContent(),
      ),
    );
  }

  Widget _buildSoftwareContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.developer_mode,
              size: 48,
              color: colorPrimary,
            ),
            const SizedBox(height: 24),
            Text(
              'Desarrollo de Software',
              style: headlineLgStyle(color: colorOnBackground),
            ),
            const SizedBox(height: 12),
            Text(
              'Construimos soluciones digitales a la medida de los procesos críticos de su empresa.',
              style: bodyMdStyle(color: colorOnSurfaceVariant),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Column(
          children: [
            _buildBulletPoint(
              boldPrefix: 'Sistemas ERP y CRM ',
              suffix: 'personalizados para control total operativo.',
            ),
            const SizedBox(height: 16),
            _buildBulletPoint(
              boldPrefix: 'Herramientas a medida ',
              suffix: 'para optimización de inventarios y logística.',
            ),
            const SizedBox(height: 16),
            _buildBulletPoint(
              boldPrefix: 'Centralización de flujos ',
              suffix: 'de trabajo internos automatizados.',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBulletPoint({required String boldPrefix, required String suffix}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.check_circle,
          color: colorSecondary,
          size: 20,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: bodyMdStyle(color: colorOnBackground),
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
