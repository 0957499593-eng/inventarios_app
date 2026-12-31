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


Preguntas de la Tarea 2 (Diseño Atómico)
1. ¿Qué es el Diseño Atómico (Atomic Design) y cuáles son sus 5 niveles? Es una metodología creada por Brad Frost para construir interfaces modulares divididas en cinco niveles jerárquicos: Átomos (piezas mínimas), Moléculas (grupos simples de átomos), Organismos(secciones complejas de interfaz), Plantillas / Templates (estructura de layout sin datos reales) y Páginas / Pages (pantallas completas conectadas al estado y datos reales).
2. ¿Por qué los átomos y moléculas NO deben acceder directamente a Providers ni a servicios HTTP? Para mantenerlos puros, predecibles y 100% reutilizables: si solo reciben datos y callbacks por constructor, se pueden probar fácilmente con Widget tests y reutilizar en cualquier pantalla sin acoplarse a la lógica de negocio.
3. ¿Qué función cumple el archivo barril lib/ui/ui.dart? Centraliza las exportaciones (export) de todos los componentes de la capa de presentación para que las pantallas puedan importarlos con una sola línea (import '../ui/ui.dart';) en lugar de decenas de imports individuales. 
4. ¿Cuándo conviene crear un átomo propio en lugar de usar un widget nativo de Flutter directamente? Cuando un elemento (como un botón principal, un campo de texto o una etiqueta de estado de stock) se repite en varias pantallas y necesita mantener reglas uniformes de bordes, colores, tamaños y estados de carga.
5. ¿Cómo facilita el Diseño Atómico la colaboración en equipo? Permite dividir el trabajo por componentes aislados con contratos claros (props y callbacks), evitando conflictos en los mismos archivos y asegurando coherencia visual en toda la aplicación. EOF
flutter analyze
flutter test
git add .
git commit -m "feat: estructura atomic design, 6 atomos, galeria y tests"
git push -u origin tarea-02-atomos
