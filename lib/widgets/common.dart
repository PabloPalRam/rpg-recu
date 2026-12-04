import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Estructura común: cabecera, contenido desplazable y botón inferior.
class RpgScreenFrame extends StatelessWidget {
  const RpgScreenFrame({
    super.key,
    required this.step,
    required this.title,
    required this.subtitle,
    required this.children,
    required this.buttonText,
    required this.onContinue,
    this.onBack,
  });

  final int step;
  final String title;
  final String subtitle;
  final List<Widget> children;
  final String buttonText;
  final VoidCallback onContinue;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(
            child: CustomPaint(painter: JournalPaperPainter()),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 10),
                  child: Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.page,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.brass,
                            width: 1.2,
                          ),
                        ),
                        child: Image.asset('assets/images/rune.png'),
                      ),
                      const SizedBox(width: 10),
                      const Flexible(
                        fit: FlexFit.tight,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CUADERNO DEL CAMINANTE',
                              style: TextStyle(
                                color: AppColors.forest,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.1,
                              ),
                            ),
                            Text(
                              'Registro de vidas extraordinarias',
                              style: TextStyle(
                                color: AppColors.muted,
                                fontSize: 11,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                        decoration: const BoxDecoration(
                          border: Border(
                            left: BorderSide(color: AppColors.rule),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text(
                              'FOLIO',
                              style: TextStyle(
                                color: AppColors.oxblood,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                            Text(
                              '0$step / 03',
                              style: const TextStyle(
                                color: AppColors.ink,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: List.generate(
                      3,
                      (index) => Expanded(
                        child: Container(
                          height: 3,
                          margin: EdgeInsets.only(right: index == 2 ? 0 : 5),
                          color: index == step - 1
                              ? AppColors.oxblood
                              : index < step
                              ? AppColors.forest
                              : AppColors.rule,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(26, 20, 26, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ENTRADA 0$step  ·  CUADERNO DE VIAJE',
                        style: const TextStyle(
                          color: AppColors.oxblood,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.25,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        title,
                        style: const TextStyle(
                          color: AppColors.ink,
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                          height: 1.1,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Divider(height: 1, color: AppColors.rule),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(26, 4, 26, 24),
                    children: children,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.paper,
            border: Border(top: BorderSide(color: AppColors.rule)),
          ),
          padding: const EdgeInsets.fromLTRB(24, 9, 24, 12),
          child: Row(
            children: [
              if (onBack != null) ...[
                IconButton(
                  onPressed: onBack,
                  tooltip: 'Volver',
                  icon: const Icon(Icons.arrow_back),
                  style: IconButton.styleFrom(
                    foregroundColor: AppColors.forest,
                    backgroundColor: AppColors.page,
                    side: const BorderSide(color: AppColors.rule),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: FilledButton.icon(
                  onPressed: onContinue,
                  icon: Icon(
                    step == 3
                        ? Icons.check_circle_outline
                        : Icons.arrow_forward,
                  ),
                  label: Text(buttonText),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.oxblood,
                    foregroundColor: AppColors.page,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Título reutilizable para separar secciones de una pantalla.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.trailing});
  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 21, bottom: 9),
      child: Row(
        children: [
          Container(width: 15, height: 2, color: AppColors.oxblood),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: AppColors.forest,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.15,
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Panel claro que agrupa información relacionada.
class InfoPanel extends StatelessWidget {
  const InfoPanel({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.panel,
        border: const Border(
          left: BorderSide(color: AppColors.brass, width: 3),
          top: BorderSide(color: AppColors.rule),
          right: BorderSide(color: AppColors.rule),
          bottom: BorderSide(color: AppColors.rule),
        ),
      ),
      child: child,
    );
  }
}

/// Marcas tenues de margen, como las líneas de un cuaderno de campo.
class JournalPaperPainter extends CustomPainter {
  const JournalPaperPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(AppColors.paper, BlendMode.src);
    final rule = Paint()
      ..color = AppColors.rule.withValues(alpha: 0.55)
      ..strokeWidth = 0.7;
    canvas.drawLine(const Offset(14, 110), Offset(14, size.height - 18), rule);

    final ring = Paint()
      ..color = AppColors.brass.withValues(alpha: 0.42)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9;
    for (var y = 166.0; y < size.height - 90; y += 112) {
      canvas.drawCircle(Offset(14, y), 3.4, ring);
    }
  }

  @override
  bool shouldRepaint(covariant JournalPaperPainter oldDelegate) => false;
}
