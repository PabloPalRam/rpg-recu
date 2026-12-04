import 'package:flutter/material.dart';

import '../data/game_data.dart';
import '../models/character_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'screen2_class.dart';

/// Pantalla 1: recoge nombre, biografía y raza.
class Screen1Identity extends StatefulWidget {
  const Screen1Identity({super.key, required this.character});
  final CharacterData character;

  @override
  State<Screen1Identity> createState() => _Screen1IdentityState();
}

class _Screen1IdentityState extends State<Screen1Identity> {
  late final TextEditingController _nameController;
  late final TextEditingController _biographyController;
  List<dynamic> _races = [];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.character.name);
    _biographyController = TextEditingController(
      text: widget.character.biography,
    );
    _loadRaces();
  }

  Future<void> _loadRaces() async {
    final races = await loadOptions('razas');
    if (!mounted) return;
    setState(() => _races = races);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _biographyController.dispose();
    super.dispose();
  }

  void _continue() {
    final character = widget.character;
    if (character.name.trim().isEmpty || character.race == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Escribe un nombre y elige una raza para continuar.'),
        ),
      );
      return;
    }

    // Navigator.push abre la pantalla 2 y le pasa el mismo personaje.
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => Screen2Class(
          character: character,
          onCreateAnother: _createAnotherCharacter,
        ),
      ),
    );
  }

  void _createAnotherCharacter() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) => Screen1Identity(character: CharacterData()),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return RpgScreenFrame(
      step: 1,
      title: 'Identidad y raza',
      subtitle: 'Toda historia empieza con un nombre y un lugar al que volver.',
      buttonText: 'Seguir el rastro',
      onContinue: _continue,
      children: [
        const SectionTitle('NOMBRE Y MEMORIA'),
        TextField(
          controller: _nameController,
          maxLength: 24,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Nombre de quien parte',
            hintText: 'Ej. Elowen de la Bruma',
          ),
          onChanged: (value) => widget.character.name = value,
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _biographyController,
          minLines: 3,
          maxLines: 4,
          decoration: const InputDecoration(
            labelText: 'Una nota sobre su pasado',
            hintText: '¿Qué dejó atrás? ¿Qué persigue?',
          ),
          onChanged: (value) => widget.character.biography = value,
        ),
        const SectionTitle('SU LUGAR DE ORIGEN'),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth < 500
                ? constraints.maxWidth
                : (constraints.maxWidth - 12) / 2;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final race in _races)
                  RaceCard(
                    race: race,
                    width: width,
                    selected: widget.character.race?['id'] == race['id'],
                    onTap: () => setState(() => widget.character.race = race),
                  ),
              ],
            );
          },
        ),
        if (widget.character.race != null) ...[
          const SizedBox(height: 14),
          InfoPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Has elegido: ${widget.character.race!['nombre']}',
                  style: const TextStyle(
                    color: AppColors.forest,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(widget.character.race!['descripcion'] as String),
                _bonusText(widget.character.race!),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _bonusText(Map<String, dynamic> option) {
    final bonuses = option['bonificadores'] as Map<String, dynamic>;
    final positive = bonuses.entries
        .where((entry) => (entry.value as num) > 0)
        .toList();
    if (positive.isEmpty) return const SizedBox.shrink();
    final text = positive
        .map((entry) => '+${entry.value} ${_abilityName(entry.key)}')
        .join(' · ');
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Text(
        'Bonificador: $text',
        style: const TextStyle(
          color: AppColors.forest,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Tarjeta de raza. GestureDetector hace que tocar cualquier parte la seleccione.
class RaceCard extends StatelessWidget {
  const RaceCard({
    super.key,
    required this.race,
    required this.width,
    required this.selected,
    required this.onTap,
  });
  final Map<String, dynamic> race;
  final double width;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final icons = <String, IconData>{
      'humano': Icons.person,
      'elfo': Icons.auto_awesome,
      'enano': Icons.shield,
      'orco': Icons.local_fire_department,
    };

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: selected ? AppColors.forest : AppColors.panel,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: selected ? AppColors.oxblood : AppColors.rule,
            width: selected ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: selected ? AppColors.page : AppColors.selected,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.rule),
                  ),
                  child: Icon(
                    icons[race['id']] ?? Icons.person,
                    color: AppColors.forest,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        race['nombre'] as String,
                        style: TextStyle(
                          color: selected ? AppColors.page : AppColors.ink,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        race['descripcion'] as String,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: selected
                              ? AppColors.page.withValues(alpha: 0.78)
                              : AppColors.muted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (selected)
              const Positioned(
                right: 0,
                top: 0,
                child: Icon(Icons.bookmark, color: AppColors.brass, size: 17),
              ),
          ],
        ),
      ),
    );
  }
}

String _abilityName(String key) => switch (key) {
  'fuerza' => 'Fuerza',
  'destreza' => 'Destreza',
  'constitucion' => 'Constitución',
  'inteligencia' => 'Inteligencia',
  'sabiduria' => 'Sabiduría',
  'carisma' => 'Carisma',
  _ => key,
};
