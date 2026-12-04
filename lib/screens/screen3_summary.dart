import 'package:flutter/material.dart';

import '../models/character_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

/// Pantalla 3: resume los datos y los atributos con bonificadores.
class Screen3Summary extends StatelessWidget {
  const Screen3Summary({
    super.key,
    required this.character,
    required this.onCreateAnother,
  });
  final CharacterData character;
  final VoidCallback onCreateAnother;

  @override
  Widget build(BuildContext context) {
    final race = character.race!;
    final characterClass = character.characterClass!;
    return RpgScreenFrame(
      step: 3,
      title: 'Ficha del personaje',
      subtitle: 'Una página para recordar quién partió hacia lo desconocido.',
      buttonText: 'Finalizar personaje',
      onBack: () => Navigator.pop(context),
      onContinue: () => _showFinishDialog(context),
      children: [
        InfoPanel(
          child: Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: AppColors.selected,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.brass),
                ),
                child: Icon(
                  _raceIcon(race['id'] as String),
                  color: AppColors.forest,
                  size: 30,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'APUNTADO EN EL CAMINO',
                      style: TextStyle(
                        color: AppColors.oxblood,
                        fontSize: 9,
                        letterSpacing: 1.1,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      character.name,
                      style: const TextStyle(
                        color: AppColors.ink,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${race['nombre']} · ${characterClass['nombre']}',
                      style: const TextStyle(color: AppColors.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (character.biography.trim().isNotEmpty) ...[
          const SectionTitle('BIOGRAFÍA'),
          InfoPanel(child: Text(character.biography)),
        ],
        const SectionTitle('LO QUE LLEVA CONSIGO'),
        InfoPanel(
          child: Column(
            children: [
              for (final ability in character.physical.keys) ...[
                _attributeRow(ability),
                if (ability != character.physical.keys.last)
                  const Divider(height: 20),
              ],
            ],
          ),
        ),
        const SectionTitle('ORIGEN Y OFICIO'),
        _optionPanel('Raza', race),
        const SizedBox(height: 10),
        _optionPanel('Clase', characterClass),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: InfoPanel(
            child: Row(
              children: [
                const Icon(
                  Icons.tips_and_updates_outlined,
                  color: AppColors.forest,
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text('Tus datos se mantienen al volver para editar.'),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  tooltip: 'Editar',
                  icon: const Icon(Icons.edit_outlined),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showFinishDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.page,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: const BorderSide(color: AppColors.brass),
        ),
        icon: const Icon(Icons.check_circle_outline, color: AppColors.forest),
        title: const Text('Personaje listo'),
        content: Text(
          '${character.name} ya puede partir. La ficha queda aquí para '
          'consultarla o volver a editarla.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              onCreateAnother();
            },
            child: const Text('Crear otro'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  Widget _attributeRow(String ability) {
    final base = character.physical[ability]!;
    final finalValue = character.finalValue(ability);
    return Row(
      children: [
        Expanded(
          child: Text(
            _abilityName(ability),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        Text('$base', style: const TextStyle(color: AppColors.muted)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Icon(Icons.arrow_forward, size: 16, color: AppColors.muted),
        ),
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.forest,
            shape: BoxShape.circle,
          ),
          child: Text(
            '$finalValue',
            style: const TextStyle(
              color: AppColors.page,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      ],
    );
  }

  Widget _optionPanel(String label, Map<String, dynamic> option) {
    final bonuses = option['bonificadores'] as Map<String, dynamic>;
    final bonusText = bonuses.entries
        .where((item) => (item.value as num) > 0)
        .map((item) => '+${item.value} ${_abilityName(item.key)}')
        .join(' · ');
    return InfoPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: AppColors.oxblood,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            option['nombre'] as String,
            style: const TextStyle(
              color: AppColors.forest,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          Text(
            option['descripcion'] as String,
            style: const TextStyle(color: AppColors.muted),
          ),
          if (bonusText.isNotEmpty)
            Text(
              'Bonificador: $bonusText',
              style: const TextStyle(
                color: AppColors.forest,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }

  IconData _raceIcon(String id) => switch (id) {
    'elfo' => Icons.auto_awesome,
    'enano' => Icons.shield,
    'orco' => Icons.local_fire_department,
    _ => Icons.person,
  };

  String _abilityName(String ability) => switch (ability) {
    'fuerza' => 'Fuerza',
    'destreza' => 'Destreza',
    'constitucion' => 'Constitución',
    'inteligencia' => 'Inteligencia',
    'sabiduria' => 'Sabiduría',
    'carisma' => 'Carisma',
    _ => ability,
  };
}
