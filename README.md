# App Móvil de Gestión de Inventarios (`inventarios_app`)

Aplicación móvil multiplataforma desarrollada en **Flutter + Material 3** siguiendo la arquitectura de **Diseño Atómico (Atomic Design)** y gestión de estado reactiva con **Provider**, conectada a la API RESTful `api-inventarios` desplegada en Render.

## Conexión con el Backend en Producción

* **API Base URL:** `https://api-inventarios-4dua.onrender.com`
* **Health Check:** `https://api-inventarios-4dua.onrender.com/health`
* **Documentación Swagger:** `https://api-inventarios-4dua.onrender.com/docs`

## Credenciales Iniciales de Prueba

* **Administrador (`ADMIN`):** `admin@inventarios.com` / `Admin1234!` (acceso total: crear, editar y eliminar categorías/productos y registrar movimientos).
* **Bodeguero (`BODEGUERO`):** Registrable desde la pantalla de registro de la app (consulta de inventario y registro de entradas/salidas de stock).

## Estructura del Proyecto (Atomic Design)

* `lib/core/` — Tema Material 3 (`app_theme.dart`), configuración de API, cliente HTTP `Dio` con interceptor JWT y `GoRouter`.
* `lib/models/` — Modelos de dominio (`Usuario`, `Categoria`, `Producto`, `Movimiento`).
* `lib/services/` — Servicios REST para autenticación, categorías, productos y movimientos.
* `lib/providers/` — Gestión reactiva de estado con `ChangeNotifier` (`AuthProvider`, `InventarioProvider`).
* `lib/ui/` — Componentes organizados por niveles (`atoms/`, `molecules/`, `organisms/`, `templates/`, `pages/`).

## Cómo ejecutar el proyecto

1. Instalar dependencias: `flutter pub get`
2. Ejecutar pruebas unitarias y de widgets: `flutter test`
3. Ejecutar la aplicación: `flutter run`
4. Generar APK de lanzamiento: `flutter build apk --release`

## Flujo de Validación y Roles

* **Control de acceso por rol:** El menú de creación, edición y eliminación de productos y categorías se habilita únicamente cuando `usuario.rol == 'ADMIN'`.
* **Trazabilidad de movimientos:** Todo usuario autenticado (`ADMIN` o `BODEGUERO`) puede registrar entradas y salidas de inventario con actualización inmediata del stock.

## Equipo de Desarrollo

* **Desarrollo Frontend Móvil (Flutter):** Stefania (`0957499593-eng`)
* **Integración API, Seguridad y CI/CD:** Kristel (`krissmo`)
