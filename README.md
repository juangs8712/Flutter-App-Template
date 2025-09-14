# template_app

## Resumen del Proyecto

**template_app** es una aplicación base desarrollada en Flutter, diseñada como plantilla para proyectos móviles multiplataforma. Su propósito es proporcionar una estructura sólida y escalable para el desarrollo rápido de aplicaciones, integrando autenticación, gestión de estado, internacionalización y persistencia de datos.

### Propósito
- Servir como punto de partida para nuevas aplicaciones móviles.
- Facilitar la integración de funcionalidades comunes como autenticación, navegación y almacenamiento local.
- Promover buenas prácticas de arquitectura y organización de código en Flutter.

### Tecnologías Utilizadas
- **Flutter**: Framework principal para desarrollo multiplataforma (iOS, Android, Web, Desktop).
- **Firebase**: Autenticación y servicios backend (firebase_auth, firebase_core).
- **Hive**: Base de datos local NoSQL para persistencia rápida y eficiente.
- **Bloc**: Gestión de estado reactiva y desacoplada.
- **GoRouter**: Navegación declarativa y manejo de rutas.
- **get_it**: Inyección de dependencias.
- **Intl**: Internacionalización y soporte multilenguaje.
- **Otros paquetes**: cached_network_image, flutter_local_notifications, formz, pinput, smart_auth, entre otros.

### Arquitectura Principal
- **Presentación**: Organizada en módulos por características (feature-based), usando BLoC para la gestión de estado y listeners globales para manejo de mensajes y errores.
- **Dominio**: Interfaces y casos de uso para la lógica de negocio y reglas de aplicación.
- **Infraestructura**: Implementaciones concretas de repositorios, servicios HTTP y fuentes de datos (Firebase, Hive).
- **DI (Inyección de Dependencias)**: Centralizada con get_it y MultiBlocProvider para facilitar el testeo y la escalabilidad.
- **Navegación**: Configurada con GoRouter, soportando rutas protegidas y layouts personalizados.
- **Internacionalización**: Integrada con flutter_localizations e Intl para soporte multilenguaje.

### Estructura de Carpetas
- `lib/core/` - Utilidades y componentes base.
- `lib/domain/` - Modelos, repositorios y casos de uso.
- `lib/infrastructure/` - Implementaciones de servicios y repositorios.
- `lib/presentation/` - Vistas, widgets, BLoCs y rutas.
- `assets/` - Imágenes, íconos y recursos estáticos.
- `test/` - Pruebas unitarias y de widgets.

## Módulo de Autenticación

El módulo de autenticación está diseñado para mantener separadas las lógicas de autenticación, facilitando la escalabilidad y el mantenimiento. Utiliza el patrón BLoC para gestionar el estado y los eventos de autenticación de manera reactiva y desacoplada.

### Estructura de BLoCs
- **AuthBloc**: Gestiona el estado global de autenticación del usuario, validando el JWT, controlando el login/logout y notificando cambios de estado. Se comunica con el repositorio de autenticación y expone el estado de autenticación a toda la app.
- **EmailAuthBloc**: Encargado de la autenticación por correo electrónico. Administra el formulario de login/registro, valida los campos y ejecuta los casos de uso para iniciar sesión o registrar usuarios mediante email y contraseña. Mantiene el estado del formulario y los mensajes de error/success.
- **FBPhoneAuthBloc**: Especializado en la autenticación por teléfono usando Firebase. Gestiona el envío de SMS, la validación del OTP y el estado de autenticación por teléfono. Permite actualizar los campos del formulario, manejar el flujo de verificación y validar el usuario autenticado vía Firebase.

Cada BLoC implementa su propio conjunto de eventos y estados, permitiendo que las vistas interactúen de forma clara y específica con cada tipo de autenticación. Además, se utilizan mixins para el manejo global de mensajes y notificaciones de estado.

Esta separación asegura que cada método de autenticación evolucione de forma independiente, facilitando la extensión futura (por ejemplo, agregar autenticación por redes sociales) sin afectar la lógica existente.
---
Este proyecto está listo para ser extendido y adaptado a diferentes necesidades, manteniendo una arquitectura limpia y modular.
