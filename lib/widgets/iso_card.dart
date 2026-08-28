import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';

class IsoCard extends StatefulWidget {
  const IsoCard({super.key});

  @override
  State<IsoCard> createState() => _IsoCardState();
}

class _IsoCardState extends State<IsoCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: colorPrimary,
          borderRadius: BorderRadius.circular(4),
          boxShadow: [
            BoxShadow(
              color: colorPrimary.withValues(alpha: _isHovered ? 0.35 : 0.2),
              blurRadius: _isHovered ? 24 : 12,
              offset: _isHovered ? const Offset(4, 8) : const Offset(4, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.verified_user_outlined,
                      color: colorSecondaryContainer,
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Asesoría en Normas ISO',
                      style: headlineMdStyle(color: Colors.white).copyWith(
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Acompañamiento y preparación integral para certificar procesos en estándares internacionales.',
                  style: bodyMdStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 13.5,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Column(
              children: [
                _buildIsoItem(
                  icon: Icons.verified_outlined,
                  code: 'ISO 9001:2015',
                  name: 'Gestión de la Calidad',
                ),
                const SizedBox(height: 10),
                _buildIsoItem(
                  icon: Icons.eco_outlined,
                  code: 'ISO 14001:2015',
                  name: 'Gestión Ambiental',
                ),
                const SizedBox(height: 10),
                _buildIsoItem(
                  icon: Icons.health_and_safety_outlined,
                  code: 'ISO 45001:2018',
                  name: 'Seguridad y Salud en el Trabajo',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIsoItem({
    required IconData icon,
    required String code,
    required String name,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: colorSecondaryContainer,
            size: 20,
          ),
          const SizedBox(width: 10),
          Text(
            code,
            style: bodyMdStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 1,
            height: 14,
            color: Colors.white.withValues(alpha: 0.3),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              name,
              style: labelSmStyle(
                color: Colors.white.withValues(alpha: 0.8),
                fontSize: 12,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
