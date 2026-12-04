# Creador de personajes RPG

Proyecto Flutter local para crear un personaje en tres pantallas: identidad y raza, clase y atributos, y ficha final, según el enunciado de esta práctica.

## Ejecutar en local

1. Abre esta carpeta en Visual Studio Code.
2. Abre **Terminal → New Terminal**.
3. Para comprobar que Flutter está disponible, ejecuta `flutter --version` (el comando no es `flutter version`).
4. Ejecuta `flutter pub get`.
5. En Android Studio, inicia un emulador.
6. Ejecuta `flutter run` en la terminal de VS Code.

## Organización del código

- `lib/main.dart`: arranque, tema y primera pantalla.
- `lib/models/character_data.dart`: datos del personaje y reglas de puntos.
- `lib/data/game_data.dart`: lectura de las listas JSON.
- `lib/screens/`: una pantalla por archivo.
- `lib/widgets/`: componentes visuales reutilizables.
- `lib/theme/app_theme.dart`: colores y tema Material.
- `assets/data`: JSON incluidos en la aplicación.
- `assets/images/rune.png`: emblema local mostrado con `Image.asset`.
- `docs/`: comparativa de editores, guía de código y guion de defensa.

## Funciones incluidas

- Razas y clases cargadas desde JSON.
- Reparto de 6 o 9 puntos entre fuerza, destreza y constitución.
- Bonificadores de raza y clase aplicados en la ficha final.
- Datos conservados al volver atrás para editar.
- Confirmación al finalizar y opción para crear otro personaje desde cero.

Los tres atributos empiezan en 8. Cada punto añadido consume un punto del presupuesto; los bonos de raza y clase se aplican al final y no consumen puntos.
