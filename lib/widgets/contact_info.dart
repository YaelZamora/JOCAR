import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';

class ContactInfo extends StatelessWidget {
  const ContactInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CONECTA CON NUESTROS EXPERTOS',
          style: headlineLgStyle(color: colorPrimary),
        ),
        const SizedBox(height: 24),
        Text(
          'Estamos en Aguascalientes, el corazón industrial de México. Permítenos ayudarte a escalar tu operación con soluciones integrales.',
          style: bodyLgStyle(color: colorOnSurfaceVariant),
        ),
        const SizedBox(height: 40),

        // Info List
        _buildContactDetailItem(
          icon: Icons.location_on_outlined,
          title: 'UBICACIÓN',
          subtitle: 'Aguascalientes, México',
        ),
        const SizedBox(height: 24),
        _buildContactDetailItem(
          icon: Icons.business_outlined,
          title: 'DIRECCIÓN GENERAL',
          subtitle: 'direccion@grupojocar.com.mx',
        ),
        const SizedBox(height: 24),
        _buildContactDetailItem(
          icon: Icons.memory_outlined,
          title: 'TECNOLOGÍA E INTELIGENCIA ARTIFICIAL',
          subtitle: 'tecnologia.ia@grupojocar.com.mx',
        ),
        const SizedBox(height: 24),
        _buildContactDetailItem(
          icon: Icons.school_outlined,
          title: 'CAPACITACIÓN Y CAPITAL HUMANO',
          subtitle: 'capacitacion@grupojocar.com.mx',
        ),
      ],
    );
  }

  Widget _buildContactDetailItem({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: colorPrimary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: colorPrimary, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: labelSmStyle(
                  color: colorPrimary,
                ).copyWith(fontWeight: FontWeight.w700, letterSpacing: 0.8),
              ),
              const SizedBox(height: 4),
              SelectableText(
                subtitle,
                style: bodyMdStyle(
                  color: colorOnBackground,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
