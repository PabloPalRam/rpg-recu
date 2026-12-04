# Guía para entender el creador de personajes

Esta guía sigue el orden de archivos de esta práctica y explica cada pieza con ejemplos cortos.

## Orden para leer el proyecto

1. `lib/main.dart`: inicia Flutter, aplica el tema y crea el personaje vacío.
2. `lib/models/character_data.dart`: guarda datos y reglas de puntos.
3. `lib/data/game_data.dart`: lee los archivos JSON.
4. `lib/screens/screen1_identity.dart`: nombre, biografía y raza.
5. `lib/screens/screen2_class.dart`: clase y atributos.
6. `lib/screens/screen3_summary.dart`: ficha final.
7. `lib/widgets/common.dart` y `lib/widgets/attributes.dart`: partes de interfaz que se reutilizan.
8. `lib/theme/app_theme.dart`: colores y tema Material.

## Cómo pasan los datos

```text
main.dart
  └─ CharacterData vacío
      └─ pantalla 1: identidad y raza
          └─ pantalla 2: clase y atributos
              └─ pantalla 3: ficha final
```

El modelo se crea una sola vez. Cada pantalla recibe esa misma instancia en su constructor. `Navigator.push` abre la siguiente pantalla; al volver atrás, los datos siguen guardados en `CharacterData`.

En la ficha final, `Finalizar personaje` muestra una confirmación de que el personaje está listo. `Cerrar` deja la ficha visible. `Crear otro` inicia una ficha vacía desde la pantalla 1; la pantalla 1 pasa esa acción a través de la pantalla 2 hasta el diálogo final. La flecha de volver sigue disponible para regresar a editar sin perder los datos.

## Cómo se leen los JSON

`loadOptions('razas')` lee `assets/data/razas.json`. `rootBundle.loadString` devuelve el contenido como texto y `jsonDecode` lo convierte en una lista de mapas Dart. La pantalla recorre esa lista para crear tarjetas de raza. La clase se carga del mismo modo.

## Regla del presupuesto

Cada atributo empieza en 8. El modo Estándar permite gastar 6 puntos; el Heroico permite 9. Si Fuerza sube de 8 a 11, consume 3 puntos. `pointsAvailable()` resta lo gastado al presupuesto. `setAttribute()` limita el deslizador para que no se puedan gastar puntos de más.

Al mover un deslizador, solo cambia el atributo de esa tarjeta. El número grande es su valor asignado. El valor pequeño marcado como `tope` puede cambiar en las otras tarjetas porque muestra hasta dónde podrían subir con los puntos que quedan; no es el valor actual de esas características. Una edición manual desactiva `Reparto equilibrado`. Cambiar de campaña tampoco vuelve a distribuir los tres atributos: si el presupuesto baja y se habían gastado demasiados puntos, `setCampaign()` recorta el exceso empezando por el atributo más alto.

Los bonificadores de raza y clase se suman en la ficha final. No consumen puntos de reparto. Por ejemplo, Fuerza 10 con +1 de raza y +1 de clase se muestra como 12.

## Palabras que verás en el código

- `StatefulWidget`: pantalla cuyo aspecto cambia cuando el usuario interactúa.
- `setState`: avisa a Flutter para que vuelva a dibujar la pantalla.
- `onChanged`: función que se ejecuta cuando cambia un campo o control.
- `Navigator.push`: abre otra pantalla encima de la actual.
- `Navigator.pop`: cierra la pantalla y vuelve a la anterior.
- `Future` y `await`: esperan a que termine la lectura de un archivo.
- `Map<String, dynamic>`: pares de clave y valor, útiles para leer los JSON.
- `TextEditingController`: conecta un `TextField` con el texto guardado.
- `Flexible`: deja que una parte de una fila use el espacio disponible sin salirse de la pantalla. En `common.dart` se usa para el bloque del título junto al emblema.

## Ejecutar desde VS Code

Abre la terminal desde la carpeta del proyecto y ejecuta. Para consultar la versión, el comando correcto es `flutter --version` (no `flutter version`):

```powershell
flutter pub get
flutter --version
flutter run
flutter analyze
```

`flutter run` inicia la app en el emulador seleccionado. `flutter analyze` revisa el código y muestra posibles problemas.
