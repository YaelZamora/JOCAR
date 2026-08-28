import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';

class ConocerCard extends StatefulWidget {
  final bool isDesktopLayout;

  const ConocerCard({super.key, required this.isDesktopLayout});

  @override
  State<ConocerCard> createState() => _ConocerCardState();
}

class _ConocerCardState extends State<ConocerCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final Widget leftContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.account_balance, color: colorPrimary, size: 20),
            const SizedBox(width: 8),
            Text(
              'ESTÁNDARES DE COMPETENCIA',
              style: labelSmStyle(color: colorPrimary),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text('RED CONOCER', style: headlineMdStyle(color: colorPrimary)),
        const SizedBox(height: 16),
        Text(
          'Evaluación y certificación de competencias laborales basadas en estándares nacionales.',
          style: bodyMdStyle(color: colorOnSurfaceVariant),
        ),
      ],
    );

    final Widget rightContent = GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: widget.isDesktopLayout ? 2 : 1,
      childAspectRatio: widget.isDesktopLayout ? 3.6 : 5.0,
      mainAxisSpacing: 16,
      crossAxisSpacing: 24,
      children: [
        _buildConocerStandard(
          code: 'EC0217.01',
          title: 'Formación presencial grupal',
        ),
        _buildConocerStandard(
          code: 'EC0076',
          title: 'Evaluación de competencias',
        ),
        _buildConocerStandard(
          code: 'EC0301',
          title: 'Diseño de cursos de formación',
        ),
        _buildConocerStandard(
          code: 'EC0603',
          title: 'Comunicación digital',
        ),
        _buildConocerStandard(
          code: 'EC0204',
          title: 'Sesiones de Coaching',
        ),
        _buildConocerStandard(
          code: 'EC0366',
          title: 'Desarrollo de cursos en línea',
        ),
        _buildConocerStandard(
          code: 'EC0586.01',
          title: 'Instalación de sistemas fotovoltaicos',
          tooltip:
              'Avala instalación en residencias, comercios e industria, desde cálculos y protecciones hasta montaje.',
        ),
        _buildConocerStandard(
          code: 'EC1181',
          title: 'Supervisión de sistemas fotovoltaicos (SFVI)',
          tooltip:
              'Supervisión de SFVI: revisión de diseño, seguridad, componentes mecánico-eléctricos y entrega.',
        ),
      ],
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: colorSurfaceContainerLow,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: colorPrimary.withValues(alpha: 0.1),
            width: 1,
          ),
          boxShadow: [
            if (_isHovered)
              BoxShadow(
                color: colorPrimary.withValues(alpha: 0.05),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
          ],
        ),
        padding: const EdgeInsets.all(32),
        child: widget.isDesktopLayout
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 4, child: leftContent),
                  const SizedBox(width: 48),
                  Expanded(flex: 8, child: rightContent),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  leftContent,
                  const SizedBox(height: 32),
                  rightContent,
                ],
              ),
      ),
    );
  }

  Widget _buildConocerStandard({
    required String code,
    required String title,
    String? tooltip,
  }) {
    final Widget cardItem = Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: const Border(
          left: BorderSide(color: colorSecondary, width: 3),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            code,
            style: labelSmStyle(
              color: colorPrimary,
            ).copyWith(fontWeight: FontWeight.w800, fontSize: 12),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: bodyMdStyle(
              color: colorOnBackground,
              fontWeight: FontWeight.w600,
            ).copyWith(fontSize: 13.0),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );

    if (tooltip != null) {
      return Tooltip(
        message: tooltip,
        padding: const EdgeInsets.all(12),
        textStyle: bodyMdStyle(color: Colors.white, fontSize: 12),
        decoration: BoxDecoration(
          color: colorPrimary,
          borderRadius: BorderRadius.circular(6),
        ),
        child: cardItem,
      );
    }

    return cardItem;
  }
}
