# Guion breve para entender y defender la aplicación

La idea de esta guía es poder explicar el proyecto con palabras propias, sin memorizar el código.

## Preparar la demostración

En VS Code, abre la carpeta del proyecto. En la terminal integrada ejecuta:

```powershell
flutter --version
flutter pub get
flutter run
```

`flutter --version` muestra la versión instalada. `flutter version` no es un comando válido. Antes de `flutter run`, inicia el Pixel 8 desde Android Studio; después selecciona el dispositivo si Flutter lo pregunta.

## Recorrido de ejemplo

1. **Identidad y raza:** escribe `Aria`, añade una frase de biografía y selecciona Elfo. La tarjeta cambia de aspecto y muestra el bono de la raza.
2. **Clase y atributos:** selecciona Arquero. Deja el reparto en Estándar, activa “Reparto equilibrado” para ver cómo se distribuyen los seis puntos, y mueve un deslizador para probar el límite. El Switch enseña u oculta la vista previa de bonos.
3. **Ficha final:** comprueba que aparecen los datos y los valores calculados. Elfo y Arquero aportan cada uno +1 a Destreza. Si la base de Destreza está en 10, la ficha muestra 12.
4. **Volver a editar:** vuelve a la pantalla anterior y confirma que los datos continúan ahí.
5. **Finalizar y crear otro:** pulsa `Finalizar personaje`; en el aviso, `Cerrar` mantiene la ficha y `Crear otro` vuelve al formulario inicial vacío.

## Cómo está organizado

- `main.dart` inicia Flutter y crea un único `CharacterData` vacío.
- `character_data.dart` guarda las selecciones y aplica las reglas de puntos y bonos.
- `game_data.dart` lee los JSON con `rootBundle.loadString` y los convierte a listas con `jsonDecode`.
- Cada pantalla recibe el mismo `CharacterData`. `Navigator.push` avanza pasando esa instancia; `Navigator.pop` vuelve a la pantalla anterior.
- `common.dart` reúne el marco común, la cabecera, el scroll y el botón inferior.
- `attributes.dart` contiene el deslizador que se reutiliza para los tres atributos.

## Respuestas cortas para las preguntas habituales

**¿Por qué usas `StatefulWidget`?**  
Porque la selección de tarjetas y los controles cambian durante el uso. `setState()` le pide a Flutter que vuelva a dibujar la parte que cambió.

**¿De dónde salen razas y clases?**  
De `assets/data/razas.json` y `assets/data/clases.json`. `loadOptions()` los lee como texto y `jsonDecode()` los convierte en datos que la pantalla puede recorrer.

**¿Cómo impides gastar puntos de más?**  
El modelo suma lo que cada atributo supera el valor base 8. Para un atributo calcula cuánto queda después de contar los otros dos y limita el nuevo valor a ese máximo.

**¿Cómo se calcula el valor final?**  
Valor asignado + bonificador de raza + bonificador de clase. Los bonos no gastan puntos del presupuesto.

**¿Por qué se conservan los datos al volver?**  
Las pantallas reciben la misma instancia de `CharacterData`; no se crea un personaje nuevo al navegar.

**¿Para qué sirve el Switch?**  
Activa o desactiva la vista previa de bonificadores junto a los deslizadores. El cálculo de la ficha sigue usando los bonos.

**¿Qué ocurre si cambio de Heroica a Estándar y ya gasté más de seis puntos?**  
`setCampaign()` reduce el exceso hasta respetar el presupuesto nuevo.

## Modificación breve para enseñar Dart en directo

Como ejercicio de lectura, cambia temporalmente el valor de `AppColors.green` en `lib/theme/app_theme.dart`. Explica que el tema y los widgets que usan ese color comparten la constante. Guarda el archivo para ver el cambio y luego restaura el color verde.

La modificación que exige el enunciado debe documentarse además sobre el código inicial real de Nowa, con capturas antes/después; este ejercicio no reemplaza esa evidencia.
