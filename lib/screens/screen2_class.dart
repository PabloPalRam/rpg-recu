import 'package:flutter/material.dart';

import '../data/game_data.dart';
import '../models/character_data.dart';
import '../theme/app_theme.dart';
import '../widgets/attributes.dart';
import '../widgets/common.dart';
import 'screen3_summary.dart';

/// Pantalla 2: elige clase y reparte los puntos físicos.
class Screen2Class extends StatefulWidget {
  const Screen2Class({
    super.key,
    required this.character,
    required this.onCreateAnother,
  });
  final CharacterData character;
  final VoidCallback onCreateAnother;

  @override
  State<Screen2Class> createState() => _Screen2ClassState();
}

class _Screen2ClassState extends State<Screen2Class> {
  List<dynamic> _classes = [];

  @override
  void initState() {
    super.initState();
    _loadClasses();
  }

  Future<void> _loadClasses() async {
    final classes = await loadOptions('clases');
    if (!mounted) return;
    setState(() => _classes = classes);
  }

  /// Callback de los deslizadores: recibe el nombre y el nuevo valor.
  void _updateAbility(String ability, double value) {
    setState(() {
      widget.character.balanced = false;
      widget.character.setAttribute(ability, value.round());
    });
  }

  void _continue() {
    if (widget.character.characterClass == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Elige una clase para continuar.')),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => Screen3Summary(
          character: widget.character,
          onCreateAnother: widget.onCreateAnother,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final character = widget.character;
    return RpgScreenFrame(
      step: 2,
      title: 'Clase y atributos',
      subtitle: 'Un oficio deja huella en la manera de sobrevivir.',
      buttonText: 'Abrir la ficha',
      onBack: () => Navigator.pop(context),
      onContinue: _continue,
      children: [
        const SectionTitle('EL OFICIO QUE APRENDIÓ'),
        DropdownButtonFormField<String>(
          initialValue: character.characterClass?['id'] as String?,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'Clase del personaje'),
          hint: const Text('Selecciona una clase'),
          items: [
            for (final option in _classes)
              DropdownMenuItem<String>(
                value: option['id'] as String,
                child: Text(option['nombre'] as String),
              ),
          ],
          onChanged: (id) {
            if (id == null) return;
            setState(
              () => character.characterClass = _classes.firstWhere(
                (item) => item['id'] == id,
              ),
            );
          },
        ),
        if (character.characterClass != null) ...[
          const SizedBox(height: 12),
          InfoPanel(
            child: Text(character.characterClass!['descripcion'] as String),
          ),
        ],
        const SectionTitle('FUERZA PARA LA TRAVESÍA'),
        InfoPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.toll_outlined, color: AppColors.brass),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '${character.pointsUsed} usados de ${character.pointBudget}',
                    ),
                  ),
                  Text(
                    '${character.pointsAvailable()} libres',
                    style: const TextStyle(
                      color: AppColors.forest,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'El número grande es el valor asignado. El tope de los otros '
                'deslizadores puede variar para respetar el presupuesto.',
                style: TextStyle(color: AppColors.muted, fontSize: 12),
              ),
            ],
          ),
        ),
        CheckboxListTile(
          value: character.balanced,
          contentPadding: EdgeInsets.zero,
          title: const Text('Reparto equilibrado'),
          subtitle: const Text(
            'Reparte por igual; luego puedes ajustar cada atributo.',
          ),
          onChanged: (value) => setState(() {
            character.balanced = value ?? false;
            if (character.balanced) character.setBalancedValues();
          }),
        ),
        SwitchListTile.adaptive(
          value: character.showBonuses,
          contentPadding: EdgeInsets.zero,
          title: const Text('Mostrar bonificadores'),
          subtitle: const Text('Previsualiza los bonos de raza y clase.'),
          onChanged: (value) => setState(() => character.showBonuses = value),
        ),
        for (final ability in character.physical.keys)
          AbilitySlider(
            name: _abilityName(ability),
            value: character.physical[ability]!,
            maximum: _maximumFor(ability),
            bonus: character.showBonuses ? character.totalBonus(ability) : 0,
            onChanged: (value) => _updateAbility(ability, value),
          ),
        const SectionTitle('RITMO DE LA CAMPAÑA'),
        RadioGroup<String>(
          groupValue: character.campaign,
          onChanged: (value) {
            if (value == 'Estándar') {
              setState(() => character.setCampaign('Estándar', 6));
            }
            if (value == 'Heroica') {
              setState(() => character.setCampaign('Heroica', 9));
            }
          },
          child: Column(
            children: const [
              RadioListTile<String>(
                value: 'Estándar',
                title: Text('Estándar · 6 puntos'),
                contentPadding: EdgeInsets.zero,
              ),
              RadioListTile<String>(
                value: 'Heroica',
                title: Text('Heroica · 9 puntos'),
                contentPadding: EdgeInsets.zero,
              ),
            ],
          ),
        ),
      ],
    );
  }

  int _maximumFor(String ability) {
    final current = widget.character.physical[ability]!;
    final otherPoints =
        widget.character.pointsUsed - (current - CharacterData.baseValue);
    return CharacterData.baseValue + widget.character.pointBudget - otherPoints;
  }
}

String _abilityName(String ability) => switch (ability) {
  'fuerza' => 'Fuerza',
  'destreza' => 'Destreza',
  'constitucion' => 'Constitución',
  _ => ability,
};
