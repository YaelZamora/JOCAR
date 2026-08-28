import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';

const _colorOutlineVariant = Color(0xFFC3C5D7);

class TecnologiaIaAiAgentsCard extends StatefulWidget {
  final bool isDesktop;

  const TecnologiaIaAiAgentsCard({super.key, required this.isDesktop});

  @override
  State<TecnologiaIaAiAgentsCard> createState() =>
      _TecnologiaIaAiAgentsCardState();
}

class _TecnologiaIaAiAgentsCardState extends State<TecnologiaIaAiAgentsCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: _isHovered
                ? colorSecondary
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
                        Icons.smart_toy_outlined,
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
                        color: colorSecondaryContainer.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'INTELIGENCIA ARTIFICIAL',
                        style: labelSmStyle(
                          color: colorSecondary,
                        ).copyWith(fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Automatización con Agentes de IA',
                  style: headlineMdStyle(color: colorPrimary),
                ),
                const SizedBox(height: 12),
                Text(
                  'Desplegamos agentes autónomos y flujos cognitivos que ejecutan tareas complejas de forma ininterrumpida.',
                  style: bodyMdStyle(color: colorOnSurfaceVariant),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Column(
              children: [
                _buildBulletPoint(
                  boldPrefix: 'Agentes Autónomos: ',
                  suffix: 'orquestación inteligente de procesos de inicio a fin.',
                ),
                const SizedBox(height: 12),
                _buildBulletPoint(
                  boldPrefix: 'Integración LLMs: ',
                  suffix: 'asistentes conversacionales y análisis documental.',
                ),
                const SizedBox(height: 12),
                _buildBulletPoint(
                  boldPrefix: 'RPA + IA Cognitiva: ',
                  suffix: 'automatización de decisiones y extracción de datos.',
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
