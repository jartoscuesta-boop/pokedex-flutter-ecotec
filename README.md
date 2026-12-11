# Pokédex Ecotec



## 1. Información General del Proyecto



Pokédex Ecotec es una aplicación desarrollada en Flutter y Dart que consume la API pública de PokéAPI (https://pokeapi.co/api/v2) para consultar el catálogo de Pokémon, ver sus fichas técnicas, filtrar resultados y conservar una lista local de favoritos.



El proyecto forma parte de la Actividad Integradora 1 de la asignatura Desarrollo de Aplicaciones Móviles en la Universidad Tecnológica Ecotec, y está pensado para ejecutarse tanto en Web como en Android. El control de versiones se maneja en GitHub bajo el repositorio jartoscuesta-boop/pokedex-flutter-ecotec, con main como rama base y ramas feature/... para organizar el trabajo entre los integrantes del equipo.



### Desarrollador

- Desarrollador: Juan Carlos Artos Cuesta (@jartoscuesta-boop)

- Asignatura: Desarrollo de Aplicaciones Móviles — ActividadIntegradora_1

- Tecnologías principales: Flutter, Dart, HTTP (package:http), SharedPreferences (shared_preferences) y PokéAPI



### Fuente de datos

Los datos, medidas, estadísticas e ilustraciones de cada Pokémon se obtienen desde [PokéAPI](https://pokeapi.co/).



## 2. Arquitectura y Estructura del Proyecto



La aplicación sigue una organización modular basada en Dart Null Safety y Material 3, separando los modelos de datos, las capas de acceso a datos, la interfaz reutilizable y las pantallas principales:



```text

lib/

├── main.dart                         # Punto de entrada de la aplicación y configuración de tema

├── models/

│   └── pokemon.dart                  # Modelos PokemonItem y PokemonDetail con Null Safety

├── services/

│   ├── poke_api_service.dart         # Consumo HTTP asíncrono de PokéAPI con manejo de errores

│   ├── favorites_service.dart        # Persistencia local de favoritos mediante shared_preferences

│   └── theme_service.dart            # Persistencia local del tema claro/oscuro con shared_preferences

├── screens/

│   ├── home_screen.dart              # Catálogo en cuadrícula, búsqueda, filtro y cambio de tema

│   └── detail_screen.dart            # Ficha técnica con tipos, medidas y estadísticas base

└── widgets/

    └── pokemon_card.dart             # Tarjeta reutilizable de cada Pokémon en la lista

```



### Dependencias principales

- `http`: para realizar las peticiones REST hacia los endpoints de PokéAPI.

- `shared_preferences`: para guardar de forma local los identificadores de Pokémon favoritos y la preferencia de tema.



## 3. Funcionalidades Implementadas



- **Carga del catálogo inicial:** obtiene de manera asíncrona los primeros 151 Pokémon y los presenta en una cuadrícula de dos columnas con su número formateado (`#001`), nombre e ilustración oficial.

- **Búsqueda en la lista y consulta directa:** filtra al instante por nombre o número dentro de los Pokémon ya cargados, y permite consultar directamente en PokéAPI al presionar Enter para ubicar Pokémon fuera de ese rango inicial (como `#329 Vibrava`).

- **Vista de detalle:** muestra la imagen oficial, los tipos del Pokémon, su altura en metros, su peso en kilogramos y las barras de sus seis estadísticas base (`HP`, `Attack`, `Defense`, `Sp. Atk`, `Sp. Def` y `Speed`).

- **Favoritos persistentes:** permite marcar o quitar favoritos desde la tarjeta o desde la pantalla de detalle, conservando la selección en el dispositivo entre sesiones y habilitando un filtro rápido desde la barra superior.

- **Estados de carga, error y vacío:** informa al usuario mientras se consultan los datos, ante fallos de conexión o cuando una búsqueda no arroja resultados.



## 4. Instalación y Ejecución



### Requisitos previos

- Flutter SDK instalado y configurado en el entorno del sistema.

- Git para clonar y actualizar el repositorio.

- Google Chrome (para probar en Web) o un emulador/dispositivo Android configurado.



### Pasos para correr el proyecto



#### 4.1. Clonar el repositorio

```bash

git clone https://github.com/jartoscuesta-boop/pokedex-flutter-ecotec.git

cd pokedex-flutter-ecotec

```



#### 4.2. Entrar al directorio del proyecto Flutter y descargar las dependencias

```bash

cd lib

flutter pub get

```



#### 4.3. Ejecutar la aplicación según la plataforma

- En navegador Web (Chrome):

  ```bash

  flutter run -d chrome

  ```

- En Android:

  ```bash

  flutter run

  ```



## 5. Uso de Inteligencia Artificial como Guía de Desarrollo



Durante el desarrollo de la aplicación y la preparación del repositorio, se utilizó asistencia de inteligencia artificial como apoyo técnico y de revisión en tareas puntuales:



- Apoyo para estructurar la separación por capas (`models`, `services`, `screens`, `widgets`) y revisar la implementación de modelos con Null Safety.

- Guía para resolver detalles de integración con PokéAPI, como la consulta directa por ID o nombre cuando un Pokémon no está en el lote inicial, y el manejo de errores HTTP.

- Orientación para organizar el flujo de Git y GitHub con ramas `feature/...`, commits separados por archivo y la redacción clara de esta documentación.



Todo el código generado o sugerido fue revisado, ajustado y probado de forma manual en el entorno local del equipo antes de integrarse a la rama principal.



## Investigación: Tema claro/oscuro persistente



### Problema que resuelve

Al usar la aplicación en entornos con poca luz o durante sesiones prolongadas, una interfaz exclusivamente clara puede resultar incómoda a la vista. Si el usuario cambia a modo oscuro pero la aplicación olvida esa elección al cerrarse o reiniciarse, debe volver a configurar el tema cada vez que abre el programa. Implementar un tema claro/oscuro persistente permite cambiar entre ambos modos mediante un `Switch` visible y conservar la preferencia guardada en el dispositivo entre sesiones.



### Instalación y configuración

El proyecto ya contaba con el paquete `shared_preferences` en `pubspec.yaml`, por lo que no fue necesario añadir dependencias nuevas:



1. Se verificó `shared_preferences` en `pubspec.yaml` y se ejecutó `flutter pub get`.

2. Se creó el servicio `lib/services/theme_service.dart` para leer y escribir la clave booleana del tema en almacenamiento local.

3. En `lib/main.dart`, se configuraron `theme` (con `Brightness.light`) y `darkTheme` (con `Brightness.dark`) dentro de `MaterialApp` usando Material 3 y `ColorScheme.fromSeed(seedColor: Colors.red)`.

4. En `lib/screens/home_screen.dart`, se incorporó un `Switch` en la barra superior conectado al estado del tema para alternar entre modo claro y modo oscuro al instante.



### Fragmento de código explicado



```dart

final ValueNotifier<bool> themeNotifier = ValueNotifier<bool>(false);

final ThemeService _themeService = ThemeService();



Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  themeNotifier.value = await _themeService.loadIsDarkMode();

  runApp(const PokedexEcotecApp());

}

```



- `WidgetsFlutterBinding.ensureInitialized()` garantiza que el enlace entre Flutter y la plataforma nativa o el navegador esté inicializado antes de ejecutar código asíncrono previo a `runApp`.

- `_themeService.loadIsDarkMode()` consulta `SharedPreferences` antes de mostrar la primera pantalla, asignando el valor guardado a `themeNotifier.value` (o `false` si es la primera vez que se abre).

- Al cambiar el `Switch`, `toggleAppTheme` actualiza `themeNotifier.value` para que `ValueListenableBuilder` reconstruya `MaterialApp` con el nuevo `ThemeMode` y guarda el estado en disco mediante `saveIsDarkMode`.



### Dificultades encontradas

- **Evitar el parpadeo inicial del tema:** Cargar la preferencia dentro de `initState` de una pantalla podía hacer que la app arrancara primero en tema claro y luego cambiara; leer el valor antes de `runApp` evita ese salto visual al abrir.

- **Consistencia de colores en modo oscuro:** Algunos widgets o bordes definidos con colores fijos pensados para fondo claro pueden perder contraste en modo oscuro, por lo que conviene apoyarse en `ColorScheme` de Material 3 y en el `Theme.of(context)` activo.

- **Coordinación del estado sin reconstruir toda la pantalla de catálogo:** Usar `ValueNotifier` y `ValueListenableBuilder` alrededor de `MaterialApp` y del `Switch` permitió actualizar el tema sin tener que recargar la lista de Pokémon ni perder la búsqueda actual.



### Fuentes consultadas

- Documentación oficial de Flutter — *Themes* (`docs.flutter.dev/cookbook/design/themes`)

- Documentación oficial de Flutter — *Store key-value data on disk* (`docs.flutter.dev/cookbook/persistence/key-value`)

- Página oficial del paquete `shared_preferences` en `pub.dev` (`pub.dev/packages/shared_preferences`)



### Declaración de uso de inteligencia artificial

Se utilizó asistencia de inteligencia artificial como guía de apoyo para estructurar la separación entre `ThemeService`, `main.dart` y `HomeScreen`, revisar el flujo de lectura previa al arranque y redactar esta sección técnica. Todo el código fue revisado, integrado y probado de forma manual en el proyecto antes de confirmarlo en el repositorio.