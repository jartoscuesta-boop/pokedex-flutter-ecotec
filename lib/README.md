# Pokédex Ecotec



## 1. Información General del Proyecto



Pokédex Ecotec es una aplicación desarrollada en Flutter y Dart que consume la API pública de PokéAPI (https://pokeapi.co/api/v2) para consultar el catálogo de Pokémon, ver sus fichas técnicas, filtrar resultados y conservar una lista local de favoritos.



El proyecto forma parte de la Actividad Integradora 1 de la asignatura Desarrollo de Aplicaciones Móviles en la Universidad Tecnológica Ecotec, y está pensado para ejecutarse tanto en Web como en Android. El control de versiones se maneja en GitHub bajo el repositorio jartoscuesta-boop/pokedex-flutter-ecotec, con main como rama base y ramas feature/... para organizar el trabajo entre los integrantes del equipo.



### Desarrollador

- Desarrollador: Juan Carlos Artos Cuesta (@jartoscuesta-boop)

- Asignatura: Desarrollo de Aplicaciones Móviles — ActividadIntegradora_1

- Tecnologías principales: Flutter, Dart, HTTP (package:http), SharedPreferences (shared_preferences) y PokéAPI



### Fuente de datos

Los datos, medidas, estadísticas e ilustraciones de cada Pokémon se obtienen desde PokéAPI (https://pokeapi.co/).



## 2. Arquitectura y Estructura del Proyecto



La aplicación sigue una organización modular basada en Dart Null Safety y Material 3, separando los modelos de datos, las capas de acceso a datos, la interfaz reutilizable y las pantallas principales:



lib/

├── main.dart                         # Punto de entrada de la aplicación y configuración de tema

├── models/

│   └── pokemon.dart                  # Modelos PokemonItem y PokemonDetail con Null Safety

├── services/

│   ├── poke_api_service.dart         # Consumo HTTP asíncrono de PokéAPI con manejo de errores

│   └── favorites_service.dart        # Persistencia local de favoritos mediante shared_preferences

├── screens/

│   ├── home_screen.dart              # Catálogo en cuadrícula, búsqueda y filtro de favoritos

│   └── detail_screen.dart            # Ficha técnica con tipos, medidas y estadísticas base

└── widgets/

    └── pokemon_card.dart             # Tarjeta reutilizable de cada Pokémon en la lista



### Dependencias principales

- http: para realizar las peticiones REST hacia los endpoints de PokéAPI.

- shared_preferences: para guardar de forma local los identificadores de Pokémon favoritos.



## 3. Funcionalidades Implementadas



- Carga del catálogo inicial: obtiene de manera asíncrona los primeros 151 Pokémon y los presenta en una cuadrícula de dos columnas con su número formateado (#001), nombre e ilustración oficial.

- Búsqueda en la lista y consulta directa: filtra al instante por nombre o número dentro de los Pokémon ya cargados, y permite consultar directamente en PokéAPI al presionar Enter para ubicar Pokémon fuera de ese rango inicial (como #329 Vibrava).

- Vista de detalle: muestra la imagen oficial, los tipos del Pokémon, su altura en metros, su peso en kilogramos y las barras de sus seis estadísticas base (HP, Attack, Defense, Sp. Atk, Sp. Def y Speed).

- Favoritos persistentes: permite marcar o quitar favoritos desde la tarjeta o desde la pantalla de detalle, conservando la selección en el dispositivo entre sesiones y habilitando un filtro rápido desde la barra superior.

- Estados de carga, error y vacío: informa al usuario mientras se consultan los datos, ante fallos de conexión o cuando una búsqueda no arroja resultados.



## 4. Instalación y Ejecución



### Requisitos previos

- Flutter SDK instalado y configurado en el entorno del sistema.

- Git para clonar y actualizar el repositorio.

- Google Chrome (para probar en Web) o un emulador/dispositivo Android configurado.



### Pasos para correr el proyecto



#### 4.1. Clonar el repositorio

git clone https://github.com/jartoscuesta-boop/pokedex-flutter-ecotec.git

cd pokedex-flutter-ecotec



#### 4.2. Entrar al directorio del proyecto Flutter y descargar las dependencias

cd lib

flutter pub get



#### 4.3. Ejecutar la aplicación según la plataforma

- En navegador Web (Chrome):

  flutter run -d chrome

- En Android:

  flutter run



## 5. Uso de Inteligencia Artificial como Guía de Desarrollo



Durante el desarrollo de la aplicación y la preparación del repositorio, se utilizó asistencia de inteligencia artificial como apoyo técnico y de revisión en tareas puntuales:



- Apoyo para estructurar la separación por capas (models, services, screens, widgets) y revisar la implementación de modelos con Null Safety.

- Guía para resolver detalles de integración con PokéAPI, como la consulta directa por ID o nombre cuando un Pokémon no está en el lote inicial, y el manejo de errores HTTP.

- Orientación para organizar el flujo de Git y GitHub con ramas feature/..., commits separados por archivo y la redacción clara de esta documentación.



Todo el código generado o sugerido fue revisado, ajustado y probado de forma manual en el entorno local del equipo antes de integrarse a la rama principal.