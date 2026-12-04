/// Modelo: guarda los datos y las reglas del personaje.
/// La misma instancia se pasa entre pantallas para conservar las elecciones.
class CharacterData {
  static const int baseValue = 8;

  String name = '';
  String biography = '';
  Map<String, dynamic>? race;
  Map<String, dynamic>? characterClass;

  final Map<String, int> physical = {
    'fuerza': baseValue,
    'destreza': baseValue,
    'constitucion': baseValue,
  };

  int pointBudget = 6;
  String campaign = 'Estándar';
  bool balanced = false;
  bool showBonuses = true;

  /// Cuántos puntos quedan en el presupuesto actual.
  int pointsAvailable() => pointBudget - pointsUsed;

  /// Suma los puntos asignados por encima del valor inicial (8).
  int get pointsUsed =>
      physical.values.fold(0, (total, value) => total + value - baseValue);

  /// Cambia un atributo respetando el presupuesto.
  void setAttribute(String ability, int requestedValue) {
    final otherPoints = pointsUsed - (physical[ability]! - baseValue);
    final maximum = baseValue + pointBudget - otherPoints;
    physical[ability] = requestedValue.clamp(baseValue, maximum);
  }

  /// Cambia la campaña. Si el presupuesto baja, quita puntos sobrantes.
  void setCampaign(String name, int budget) {
    campaign = name;
    pointBudget = budget;
    // El reparto equilibrado es un ajuste puntual; cambiar de campaña no lo
    // vuelve a aplicar sobre los tres atributos sin que el usuario lo pida.
    balanced = false;
    while (pointsUsed > pointBudget) {
      final ability = physical.keys.reduce(
        (a, b) => physical[a]! >= physical[b]! ? a : b,
      );
      if (physical[ability] == baseValue) break;
      physical[ability] = physical[ability]! - 1;
    }
  }

  /// Reparte el presupuesto de la forma más igualada posible.
  void setBalancedValues() {
    final each = pointBudget ~/ physical.length;
    var extra = pointBudget % physical.length;
    for (final ability in physical.keys) {
      physical[ability] = baseValue + each + (extra > 0 ? 1 : 0);
      if (extra > 0) extra--;
    }
  }

  /// Busca el bonificador en el JSON de raza o clase.
  int _bonus(Map<String, dynamic>? option, String ability) {
    final bonuses = option?['bonificadores'] as Map<String, dynamic>?;
    return (bonuses?[ability] as num?)?.toInt() ?? 0;
  }

  /// Calcula el valor que aparecerá en la ficha: base + raza + clase.
  int finalValue(String ability) {
    return physical[ability]! +
        _bonus(race, ability) +
        _bonus(characterClass, ability);
  }

  int totalBonus(String ability) =>
      _bonus(race, ability) + _bonus(characterClass, ability);
}
