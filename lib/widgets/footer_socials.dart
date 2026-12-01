import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';
import 'package:url_launcher/link.dart';

class FooterSocials extends StatelessWidget {
  const FooterSocials({super.key});

  // Agrega aquí los enlaces directos a las redes sociales:
  static const String facebookUrl =
      'https://www.facebook.com/share/1J7mWG4Dhj/'; // ej. 'https://www.facebook.com/...'
  static const String instagramUrl =
      'https://www.instagram.com/sistemasintegralesjocar/'; // ej. 'https://www.instagram.com/...'

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'SÍGUENOS',
          style: labelSmStyle(color: Colors.white).copyWith(letterSpacing: 1.5),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            _buildSocialIconButton(
              icon: Icons.facebook,
              url: facebookUrl,
              tooltip: 'Facebook',
            ),
            const SizedBox(width: 16),
            _buildSocialIconButton(
              icon: Icons.camera,
              url: instagramUrl,
              tooltip: 'Instagram',
            ),
          ],
        ),
      ],
    );
  }

  Uri? _parseUrl(String rawUrl) {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) return null;
    final normalized =
        trimmed.startsWith('http://') || trimmed.startsWith('https://')
        ? trimmed
        : 'https://$trimmed';
    return Uri.tryParse(normalized);
  }

  Widget _buildSocialIconButton({
    required IconData icon,
    required String url,
    required String tooltip,
  }) {
    final uri = _parseUrl(url);

    return Tooltip(
      message: tooltip,
      child: Link(
        uri: uri,
        target: LinkTarget.blank,
        builder: (context, followLink) {
          return MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: followLink,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.2),
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Icon(icon, color: Colors.white, size: 20),
              ),
            ),
          );
        },
      ),
    );
  }
}
