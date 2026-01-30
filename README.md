# University App (Prueba Técnica)

Esta aplicación fue desarrollada como prueba técnica para el rol de FrontEnd Engineer. Implementa una **Clean Architecture** robusta y utiliza las últimas tecnologías del ecosistema Flutter para demostrar ingeniería de software de alto nivel.

## 🚀 Tecnologías Implementadas

### Core Architecture
*   **Clean Architecture**: Separación estricta de responsabilidades (Domain, Data, Presentation, Application).
*   **Flutter Riverpod**: Gestión de estado reactiva e Inyección de Dependencias (DI).
*   **GoRouter**: Enrutamiento declarativo y escalable.

### UI/UX
*   **Diseño Moderno**: Paleta de colores inspirada en **Dribbble** (Diferentes Shots).
*   **Animaciones**: Transiciones suaves entre Lista y Grilla usando `AnimatedSwitcher`.
*   **UX Pulida**:
    *   **Infinite Scroll Manual**: Implementado sin librerías externas.
    *   **Gradient Scrim**: Visibilidad garantizada de iconos sobre imágenes.
    *   **Feedback Visual**: Shimmer Loading y Snackbars de confirmación.

### Funcionalidades Clave
1.  **Lista de Universidades**:
    *   Consumo de API REST (Dio).
    *   Toggle para alternar entre `ListView` y `GridView`.
    *   Paginación dinámica (Infinite Scroll) cada 20 ítems.
2.  **Detalle de Universidad**:
    *   **Image Picker**: Carga de fotos desde Cámara o Galería.
    *   **Validación Lógica**: Validación de números en tiempo real con manejo de estado explícito.
    *   **URL Launcher**: Apertura de sitios web oficiales en el navegador externo.
    *   **Localización**: Textos 100% en Español.

---

## Cómo Correr la App

### Prerrequisitos
*   Flutter SDK (3.x o superior)
*   Dart SDK

### Pasos
1.  **Clonar el repositorio**:
    
    git clone https://github.com/tu-usuario/university_app.git
    cd university_app
    

2.  **Instalar dependencias**:
    
    flutter pub get
    

3.  **Ejecutar la aplicación**:
    
    flutter run
    

### Ejecutar Tests
Para verificar la integridad del proyecto ("Prueba de Humo"):

flutter test

---

## Estructura del Proyecto

```
lib/
├── core/
│   ├── di/             # Inyección de Dependencias (Riverpod)
│   ├── router/         # Configuración de Rutas (GoRouter)
│   └── theme/          # Sistema de Diseño (Colores/Fuentes)
├── features/
│   └── universities/
│       ├── data/       # Repositorios, DTOs, DataSources
│       ├── domain/     # Entidades y Casos de Uso
│       └── presentation/ # Widgets, Screens, Providers (Notifiers)
└── main.dart           # Punto de entrada
```

---

## Notas del Desarrollador 

*   **Manejo de Errores**: Se implementó manejo de excepciones en la capa de datos (`UniversitiesRemoteDatasource`) y se propagan limpiamente a la UI.
*   **Optimización**: Uso de `const` constructors donde es posible para mejorar el rendimiento de reconstrucción de widgets.
*   **Escalabilidad**: El uso de **GoRouter** y **Clean Architecture** permite que la app crezca con nuevas funcionalidades sin convertirse en código espagueti.
