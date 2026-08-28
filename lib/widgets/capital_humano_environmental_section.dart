import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';
import 'package:jocar_web/widgets/angle_divider_bottom_clipper.dart';
import 'package:jocar_web/widgets/environmental_list_item.dart';

class CapitalHumanoEnvironmentalSection extends StatelessWidget {
  final bool isDesktop;

  const CapitalHumanoEnvironmentalSection({super.key, required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    final Widget leftCol = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'SUSTENTABILIDAD CORPORATIVA',
          style: labelSmStyle(
            color: colorTertiaryContainer,
          ).copyWith(letterSpacing: 2.0),
        ),
        const SizedBox(height: 12),
        Text(
          'Medio Ambiente & Cumplimiento',
          style: headlineLgStyle(color: colorTertiaryContainer),
        ),
        const SizedBox(height: 40),

        // 3 items list
        const EnvironmentalListItem(
          icon: Icons.window,
          title: 'Inspecciones PROFEPA & PROESPA',
          description:
              'Atención y desahogo de inspecciones federales y estatales.',
        ),
        const SizedBox(height: 24),
        const EnvironmentalListItem(
          icon: Icons.gavel,
          title: 'Cumplimiento Legal SEMARNAT',
          description: 'Diagnóstico de cumplimiento legal y normativo SSMAA.',
        ),
        const SizedBox(height: 24),
        const EnvironmentalListItem(
          icon: Icons.description,
          title: 'Gestión COA & Autorizaciones',
          description:
              'Elaboración de COA Federal/Estatal y gestión de residuos.',
        ),
      ],
    );

    final Widget rightCol = Stack(
      alignment: Alignment.center,
      children: [
        // Subtle glow behind
        Positioned.fill(
          child: Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorTertiaryContainer.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(24),
            ),
          ),
        ),
        // Environmental lab image
        Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: colorTertiaryContainer.withValues(alpha: 0.2),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 1.0,
              child: Image.asset('assets/logistica.png', fit: BoxFit.cover),
            ),
          ),
        ),
        // Logos Overlay Card at bottom
        Positioned(
          bottom: 40,
          left: 24,
          right: 24,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.96),
              borderRadius: BorderRadius.circular(8),
              border: const Border(
                top: BorderSide(color: colorTertiaryContainer, width: 4),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildAgencyButton(
                  context: context,
                  label: 'PROFEPA',
                  title: 'Inspecciones y Auditorías PROFEPA',
                  subtitle: 'Procuraduría Federal de Protección al Ambiente',
                  services: [
                    'Atención y desahogo de visitas de inspección federal.',
                    'Diagnóstico del nivel de cumplimiento normativo ambiental.',
                    'Elaboración e implementación de medidas correctivas.',
                    'Prevención de sanciones y clausuras operativas.',
                  ],
                ),
                Container(
                  height: 24,
                  width: 1,
                  color: Colors.grey.withValues(alpha: 0.3),
                ),
                _buildAgencyButton(
                  context: context,
                  label: 'SEMARNAT',
                  title: 'Gestión y Trámites SEMARNAT',
                  subtitle: 'Secretaría de Medio Ambiente y Recursos Naturales',
                  services: [
                    'Elaboración y presentación de COA Federal (Cédula de Operación Anual).',
                    'Diagnóstico de cumplimiento legal-normativo SEMARNAT.',
                    'Planes de manejo y gestión de residuos peligrosos.',
                    'Asesoría técnica en autorizaciones de impacto ambiental.',
                  ],
                ),
                Container(
                  height: 24,
                  width: 1,
                  color: Colors.grey.withValues(alpha: 0.3),
                ),
                _buildAgencyButton(
                  context: context,
                  label: 'SSMAA',
                  title: 'Normatividad Estatal SSMAA & PROESPA',
                  subtitle:
                      'Secretaría de Sustentabilidad, Medio Ambiente y Agua',
                  services: [
                    'Atención de inspecciones estatales por parte de PROESPA.',
                    'Elaboración de COA Estatal y diagnóstico de cumplimiento legal.',
                    'Autorizaciones para generador y transportista de Residuos de Manejo Especial.',
                    'Registro y gestión de Centros de Acopio de Residuos.',
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );

    return ClipPath(
      clipper: const AngleDividerBottomClipper(),
      child: Container(
        color: colorSurfaceContainerHighest,
        padding: const EdgeInsets.only(top: 96, bottom: 96),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1280),
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(child: leftCol),
                      const SizedBox(width: 80),
                      Expanded(child: rightCol),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [leftCol, const SizedBox(height: 64), rightCol],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildAgencyButton({
    required BuildContext context,
    required String label,
    required String title,
    required String subtitle,
    required List<String> services,
  }) {
    return _AgencyInteractiveButton(
      label: label,
      onTap: () => _showAgencyDialog(
        context: context,
        label: label,
        title: title,
        subtitle: subtitle,
        services: services,
      ),
    );
  }

  void _showAgencyDialog({
    required BuildContext context,
    required String label,
    required String title,
    required String subtitle,
    required List<String> services,
  }) {
    showDialog(
      context: context,
      builder: (dialogCtx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: Colors.white,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Padding(
            padding: const EdgeInsets.all(28.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: colorTertiaryContainer.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: colorTertiaryContainer.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        label,
                        style: labelSmStyle(
                          color: colorTertiaryContainer,
                        ).copyWith(fontWeight: FontWeight.w900, fontSize: 13),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: headlineMdStyle(
                          color: colorPrimary,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, size: 20),
                      onPressed: () => Navigator.of(dialogCtx).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: labelSmStyle(
                    color: colorOnSurfaceVariant,
                  ).copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 20),
                const Divider(height: 1),
                const SizedBox(height: 20),
                Text(
                  'Servicios y Asesoría de JOCAR:',
                  style: bodyMdStyle(
                    color: colorTertiaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ...services.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_circle_outline,
                          color: colorTertiaryContainer,
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            item,
                            style: bodyMdStyle(
                              color: colorOnBackground,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(dialogCtx).pop(),
                      child: Text(
                        'Cerrar',
                        style: labelSmStyle(color: colorOnSurfaceVariant),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AgencyInteractiveButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _AgencyInteractiveButton({required this.label, required this.onTap});

  @override
  State<_AgencyInteractiveButton> createState() =>
      _AgencyInteractiveButtonState();
}

class _AgencyInteractiveButtonState extends State<_AgencyInteractiveButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: _isHovered
                ? colorTertiaryContainer.withValues(alpha: 0.12)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: labelSmStyle(color: colorTertiaryContainer).copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  decoration: _isHovered
                      ? TextDecoration.underline
                      : TextDecoration.none,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.info_outline,
                size: 14,
                color: colorTertiaryContainer.withValues(
                  alpha: _isHovered ? 1.0 : 0.6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
