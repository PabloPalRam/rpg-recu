import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Un control reutilizable para repartir puntos en un atributo.
class AbilitySlider extends StatelessWidget {
  const AbilitySlider({
    super.key,
    required this.name,
    required this.value,
    required this.maximum,
    required this.bonus,
    required this.onChanged,
  });

  final String name;
  final int value;
  final int maximum;
  final int bonus;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final icon = switch (name) {
      'Fuerza' => Icons.fitness_center_outlined,
      'Destreza' => Icons.directions_run_outlined,
      'Constitución' => Icons.shield_outlined,
      _ => Icons.stars_outlined,
    };

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
        decoration: BoxDecoration(
          color: AppColors.panel,
          border: const Border(
            left: BorderSide(color: AppColors.brass, width: 3),
            top: BorderSide(color: AppColors.rule),
            right: BorderSide(color: AppColors.rule),
            bottom: BorderSide(color: AppColors.rule),
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.forest, size: 19),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                if (bonus > 0)
                  Text(
                    '+$bonus · BONO',
                    style: const TextStyle(
                      color: AppColors.oxblood,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$value',
                      style: const TextStyle(
                        color: AppColors.oxblood,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        height: 1,
                      ),
                    ),
                    const Text(
                      'asignado',
                      style: TextStyle(color: AppColors.muted, fontSize: 9),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                const Column(
                  children: [
                    Text('8', style: TextStyle(color: AppColors.muted)),
                    Text(
                      'base',
                      style: TextStyle(color: AppColors.muted, fontSize: 9),
                    ),
                  ],
                ),
                Expanded(
                  child: Slider(
                    min: 8,
                    max: maximum.toDouble(),
                    divisions: maximum > 8 ? maximum - 8 : null,
                    value: value.toDouble().clamp(8, maximum.toDouble()),
                    onChanged: onChanged,
                  ),
                ),
                Column(
                  children: [
                    Text(
                      '$maximum',
                      style: const TextStyle(color: AppColors.muted),
                    ),
                    const Text(
                      'tope',
                      style: TextStyle(color: AppColors.muted, fontSize: 9),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
