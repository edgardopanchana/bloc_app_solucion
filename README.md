# bloc_app_solucion

Aplicación Flutter de ejemplo que obtiene la fecha/hora actual y muestra el resultado con un **SnackBar**. El estado y la lógica de negocio están centralizados con el patrón **BLoC**, usando el paquete `bloc` para la lógica pura y `flutter_bloc` para enlazar ese BLoC con la interfaz.

## Dependencias relevantes

| Paquete        | Rol |
|----------------|-----|
| [`bloc`](https://pub.dev/packages/bloc) | Define `Bloc<Event, State>`, manejo de eventos con `on<Event>()` y emisión de estados con `Emitter`. No depende de Flutter. |
| [`flutter_bloc`](https://pub.dev/packages/flutter_bloc) | Integración con Flutter: `BlocProvider`, `BlocListener`, `context.read`, etc. |

## Estructura del proyecto

```
lib/
├── main.dart                 # Punto de entrada; crea el BLoC y envuelve la app
├── bloc/
│   └── date_bloc.dart       # Eventos, estados y DateBloc (paquete bloc)
├── screens/
│   ├── home_screen.dart     # Pantalla principal
│   └── details_screen.dart  # Pantalla secundaria (mismo BLoC vía árbol de widgets)
├── services/
│   └── app_service.dart     # Servicio que devuelve DateTime.now() como String
└── widgets/
    └── snack_bar_widget.dart
```

## BLoC: eventos y estados (`bloc`)

En `lib/bloc/date_bloc.dart` el flujo sigue el contrato clásico **Event → State**:

- **Eventos** (`DateEvent`): desencadenan la lógica. Solo hay `DateRequested` (“el usuario pidió la fecha”).
- **Estados** (`DateState`): representan la UI en cada momento:
  - `DateInitial`: estado inicial.
  - `DateLoadInProgress`: carga en curso (útil si más adelante añades un indicador en pantalla).
  - `DateLoadSuccess`: éxito; lleva el `String` de la fecha.
  - `DateLoadFailure`: error al obtener la fecha.

`DateBloc` extiende `Bloc<DateEvent, DateState>` del paquete **bloc**:

- En el constructor se registra el manejador: `on<DateRequested>(_onDateRequested)`.
- `_onDateRequested` usa el **`Emitter<DateState>`** para ir sustituyendo el estado actual (`emit(...)`), sin acoplar nada a widgets.
- La dependencia **`AppService`** se inyecta por constructor: el BLoC no construye el servicio; solo lo usa (facilita pruebas y cambios).

Esto mantiene la **lógica reactiva y testeable** fuera de `build()` y fuera de `setState`.

## Flutter BLoC: conectar el BLoC con la UI (`flutter_bloc`)

### `BlocProvider` en `main.dart`

Al arrancar la app se crea **una sola instancia** de `DateBloc(AppService())` y se coloca **encima** de `MaterialApp`:

- Cualquier ruta o pantalla descendiente puede acceder al mismo BLoC.
- Así `HomeScreen` y `DetailsScreen` comparten el mismo estado y los mismos eventos.

### `context.read<DateBloc>()` y `.add(...)`

En los botones “Get Date” se dispara el evento sin obtener el BLoC manualmente desde arriba:

```dart
context.read<DateBloc>().add(DateRequested());
```

`read` obtiene la instancia proporcionada por el `BlocProvider` más cercano y encola el evento en el BLoC.

### `BlocListener` en las pantallas

Tanto `HomeScreen` como `DetailsScreen` envuelven el `Scaffold` en un **`BlocListener<DateBloc, DateState>`**:

- El **listener** se ejecuta cuando cambia el estado (después del frame), ideal para **efectos secundarios**: mostrar un `SnackBar`, navegación puntual, diálogos, etc.
- Aquí, ante `DateLoadSuccess` o `DateLoadFailure` se llama a `showSnackBar(...)`.

**Nota:** esta app **no** usa `BlocBuilder`; la UI estática no depende del estado salvo para los efectos del listener. Si quisieras mostrar la fecha en un `Text` en la pantalla, añadirías un `BlocBuilder` (o `BlocConsumer` si combinas rebuild + efectos).

## Flujo resumido

1. El usuario pulsa “Get Date”.
2. Se hace `add(DateRequested())` sobre el `DateBloc`.
3. El BLoC emite `DateLoadInProgress`, luego llama a `appService.execute()` y emite `DateLoadSuccess` o `DateLoadFailure`.
4. `BlocListener` reacciona al nuevo estado y muestra el `SnackBar`.

## Servicio (`AppService`)

`AppService.execute()` devuelve `DateTime.now().toString()`. Es una capa delgada para simular **datos o lógica externa** que el BLoC orquesta.

## Cómo ejecutar el proyecto

Requisitos: Flutter SDK compatible con el `sdk` de `pubspec.yaml`.

```bash
cd bloc_app_solucion
flutter pub get
flutter run
```

Pruebas:

```bash
flutter test
```

*(El archivo de prueba por defecto puede no coincidir con la UI actual de esta app; conviene actualizar los tests si los usas en CI.)*

## Lectura recomendada

- [Documentación de bloc](https://bloclibrary.dev/)
- Diferencia práctica: **bloc** = núcleo del patrón; **flutter_bloc** = widgets y acceso por `context` para apps Flutter.
