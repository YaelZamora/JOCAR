import 'package:flutter/material.dart';
import 'package:jocar_web/constants.dart';
import 'package:jocar_web/widgets/faded_collage_image.dart';
import 'package:jocar_web/widgets/geometric_clipper.dart';
import 'package:jocar_web/widgets/tech_grid_painter.dart';
import 'package:jocar_web/widgets/tech_network_painter.dart';
import 'package:jocar_web/widgets/cut_corner_button.dart';

/// The Hero section of the JOCAR website landing page.
/// It features a centered brand logo, an asymmetric split layout
/// with copy and call-to-action beveled buttons on the left, and a faded
/// robotic automation arm visual on the right.
class HeroSection extends StatelessWidget {
  final bool isDesktop;
  final ScrollController? scrollController;

  const HeroSection({
    super.key,
    required this.isDesktop,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    // Taller height parameters to comfortably accommodate logo, copy, buttons, and graphics
    final double height = isDesktop ? 720.0 : 620.0;

    return Container(
      height: height,
      color: colorSurface,
      child: ClipPath(
        clipper: const GeometricClipper(),
        child: Container(
          color: colorSurface,
          child: Stack(
            children: [
              // 1. Technical Grid Background
              Positioned.fill(
                child: CustomPaint(painter: const TechGridPainter()),
              ),

              // 2. Blueprint Background Graphic (Subtle watermark left)
              Positioned(
                left: 0,
                top: 0,
                width: isDesktop ? 500 : 250,
                height: height * 0.7,
                child: const FadedCollageImage(
                  assetPath: 'assets/planos.png',
                  fadeRight: 0.9,
                  fadeBottom: 0.8,
                  opacity: 0.2,
                ),
              ),

              // 3. Robotic Arm Background Graphic (Right side)
              Positioned(
                right: 0,
                top: isDesktop ? 40 : 120,
                bottom: 0,
                width: isDesktop ? height * 1.15 : 360,
                child: const FadedCollageImage(
                  assetPath: 'assets/automatizacion.png',
                  fadeLeft: 0.9,
                  fadeTop: 0.25,
                  fadeBottom: 0.2,
                  opacity: 0.8,
                ),
              ),

              // 4. Background Constellation Network Overlay
              Positioned.fill(
                child: CustomPaint(painter: const TechNetworkPainter()),
              ),

              // 5. Giant Watermark text "JOCAR" in the background
              /*LayoutBuilder(
                builder: (context, constraints) {
                  final double w = constraints.maxWidth;
                  final double h = constraints.maxHeight;
                  return Positioned(
                    left: w * 0.05,
                    bottom: h * 0.05,
                    child: IgnorePointer(
                      child: Text(
                        'JOCAR',
                        style: TextStyle(
                          fontSize: isDesktop ? 220 : 110,
                          fontWeight: FontWeight.w900,
                          letterSpacing: isDesktop ? -15 : -8,
                          color: colorPrimary.withValues(alpha: 0.02),
                          height: 0.8,
                        ),
                      ),
                    ),
                  );
                },
              ),*/

              // 6. Foreground Content (Centered top logo, responsive split copy)
              Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1280),
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 32),

                      // Centered Logo & Branding
                      Center(
                        child: Image.asset(
                          'assets/logo.png',
                          width: isDesktop ? 550.0 : 280.0,
                          fit: BoxFit.contain,
                        ),
                      ),

                      // Asymmetric column structure for text/buttons
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            if (isDesktop) {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    flex: 6,
                                    child: _buildTextContent(context, true),
                                  ),
                                  const Spacer(
                                    flex: 5,
                                  ), // Spacer where the faded robotic arm is visible
                                ],
                              );
                            } else {
                              return SingleChildScrollView(
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 24.0),
                                  child: _buildTextContent(context, false),
                                ),
                              );
                            }
                          },
                        ),
                      ),

                      // Bottom spacing of 50px to prevent buttons from clipping into the slanted bottom edge
                      const SizedBox(height: 50),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextContent(BuildContext context, bool isDesktop) {
    return Column(
      crossAxisAlignment: isDesktop
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Heading with circuit icon
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: isDesktop
              ? MainAxisAlignment.start
              : MainAxisAlignment.center,
          children: [
            CustomPaint(
              size: const Size(40, 40),
              painter: const CircuitIconPainter(),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: RichText(
                textAlign: isDesktop ? TextAlign.start : TextAlign.center,
                text: TextSpan(
                  style: displayLgStyle(
                    fontSize: isDesktop ? 36.0 : 22.0,
                    fontWeight: FontWeight.w800,
                    color: colorPrimary,
                  ),
                  children: [
                    const TextSpan(text: 'Sistemas Integrales para la\n'),
                    TextSpan(
                      text: 'Excelencia Industrial',
                      style: TextStyle(color: tertiary),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Paragraph description
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 580),
          child: Text(
            'Desde 2010, impulsamos el desarrollo de Capital Humano e Ingeniería de alto impacto en Aguascalientes para el mundo.',
            textAlign: isDesktop ? TextAlign.start : TextAlign.center,
            style: bodyLgStyle(
              color: colorOnSurfaceVariant,
              fontSize: isDesktop ? 18.0 : 15.0,
            ),
          ),
        ),

        const SizedBox(height: 40),

        // Buttons Wrap
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: isDesktop ? WrapAlignment.start : WrapAlignment.center,
          children: [
            CutCornerButton(
              text: 'SOLUCIONES INTEGRALES',
              icon: Icons.arrow_forward,
              verticalPadding: 16,
              horizontalPadding: 28,
              onPressed: () {
                if (scrollController != null) {
                  scrollController!.animateTo(
                    isDesktop
                        ? 1250.0
                        : 1550.0, // Approx offset to reach services section
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeInOut,
                  );
                }
              },
            ),
            CutCornerButton(
              text: 'NUESTRA MISIÓN',
              isSecondaryBorder: true,
              verticalPadding: 16,
              horizontalPadding: 28,
              onPressed: () {
                if (scrollController != null) {
                  scrollController!.animateTo(
                    isDesktop
                        ? 680.0
                        : 600.0, // Approx offset to reach identity/mission section
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                  );
                }
              },
            ),
          ],
        ),
      ],
    );
  }
}

/// Custom painter to draw the teal circuit icon in the heading.
class CircuitIconPainter extends CustomPainter {
  const CircuitIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paintLine = Paint()
      ..color =
          const Color(0xFF00A89F) // teal
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final paintDot = Paint()
      ..color =
          const Color(0xFF00A89F) // teal
      ..style = PaintingStyle.fill;

    final paintDotWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final double w = size.width;
    final double h = size.height;

    // Draw main vertical lines
    final path = Path()
      ..moveTo(w * 0.15, h * 0.1)
      ..lineTo(w * 0.15, h * 0.8)
      ..lineTo(w * 0.35, h * 0.95);
    canvas.drawPath(path, paintLine);

    // Branch 1 (top): goes right, bends up
    final path1 = Path()
      ..moveTo(w * 0.15, h * 0.3)
      ..lineTo(w * 0.55, h * 0.3)
      ..lineTo(w * 0.70, h * 0.15)
      ..lineTo(w * 0.85, h * 0.15);
    canvas.drawPath(path1, paintLine);
    canvas.drawCircle(Offset(w * 0.85, h * 0.15), 4.5, paintDot);
    canvas.drawCircle(Offset(w * 0.85, h * 0.15), 2.0, paintDotWhite);

    // Branch 2 (middle): straight right
    final path2 = Path()
      ..moveTo(w * 0.15, h * 0.52)
      ..lineTo(w * 0.85, h * 0.52);
    canvas.drawPath(path2, paintLine);
    canvas.drawCircle(Offset(w * 0.85, h * 0.52), 4.5, paintDot);
    canvas.drawCircle(Offset(w * 0.85, h * 0.52), 2.0, paintDotWhite);

    // Branch 3 (bottom): goes right, bends down
    final path3 = Path()
      ..moveTo(w * 0.15, h * 0.74)
      ..lineTo(w * 0.55, h * 0.74)
      ..lineTo(w * 0.70, h * 0.85)
      ..lineTo(w * 0.85, h * 0.85);
    canvas.drawPath(path3, paintLine);
    canvas.drawCircle(Offset(w * 0.85, h * 0.85), 4.5, paintDot);
    canvas.drawCircle(Offset(w * 0.85, h * 0.85), 2.0, paintDotWhite);

    // Connector nodes on the main line
    canvas.drawCircle(Offset(w * 0.15, h * 0.3), 3.0, paintDot);
    canvas.drawCircle(Offset(w * 0.15, h * 0.52), 3.0, paintDot);
    canvas.drawCircle(Offset(w * 0.15, h * 0.74), 3.0, paintDot);
  }

  @override
  bool shouldRepaint(covariant CircuitIconPainter oldDelegate) => false;
}
