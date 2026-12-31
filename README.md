# App Móvil de Gestión de Inventarios (`inventarios_app`)

Aplicación móvil desarrollada en **Flutter + Material 3** que consume la API RESTful `api-inventarios` desplegada en Render para gestionar categorías, productos y movimientos de bodega (`ENTRADA` y `SALIDA`) con control de roles (`ADMIN` y `BODEGUERO`).

## Cómo ejecutar el proyecto

1. Instalar dependencias:
   ```bash
   flutter pub get
   ```
2. Ejecutar pruebas:
   ```bash
   flutter test
   ```
3. Ejecutar la aplicación:
   ```bash
   flutter run
   ```

## Preguntas de la Tarea 1

1. **¿Qué ventajas ofrece Flutter para el desarrollo multiplataforma?**
   Permite compilar a código nativo de alto rendimiento para Android, iOS, Web y escritorio desde una única base de código en Dart, manteniendo una interfaz consistente mediante su propio motor de renderizado y Hot Reload instantáneo.
2. **¿Cuál es la diferencia entre un `StatelessWidget` y un `StatefulWidget`?**
   Un `StatelessWidget` es inmutable y su interfaz depende únicamente de los parámetros que recibe al construirse; un `StatefulWidget` mantiene un objeto `State` mutable que puede cambiar durante el ciclo de vida del widget y redibujar la pantalla mediante `setState`.
3. **¿Para qué sirve `pubspec.yaml`?**
   Es el archivo de configuración principal del proyecto Flutter/Dart donde se definen el nombre, la versión, el rango del SDK, las dependencias externas (paquetes), las dependencias de desarrollo y los recursos estáticos (imágenes, fuentes).
4. **¿Qué es Material 3 y cómo se activa en Flutter?**
   Material 3 (Material You) es el sistema de diseño moderno de Google con esquinas redondeadas, tipografía renovada y paletas dinámicas generadas desde un color semilla (`ColorScheme.fromSeed`). Se activa en `ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(...))`.
5. **¿Por qué se separa la configuración del tema en un archivo `app_theme.dart`?**
   Para centralizar colores, tipografías y estilos de componentes en un solo lugar, facilitando el mantenimiento, la consistencia visual en toda la app y el soporte limpio para modo claro y modo oscuro.
