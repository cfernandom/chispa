# Chispa 💡

> Captura tus intenciones antes de que se apaguen.

Chispa es una app móvil minimalista para capturar momentos de inspiración cuando la energía es baja pero las ideas aparecen.

![Estado](https://img.shields.io/badge/estado-v0.1.0_MVP-blue)
![Plataforma](https://img.shields.io/badge/plataforma-Android_|_iOS-green)
![Stack](https://img.shields.io/badge/stack-Flutter_|_SQLite-orange)

---

## El problema

Son las 10pm. Estás agotado en la cama después del trabajo. Mientras haces scroll en el celular, piensas: *"Debería aprender Go"* o *"Mañana quiero salir a caminar"*.

Ese pensamiento tiene dos destinos:
1. **Se pierde** — Lo olvidas en 30 segundos
2. **Se captura** — Pero las apps de tareas tienen demasiada fricción

Chispa resuelve el segundo problema. Fricción cero. Abre, escribe, cierra. 5 segundos.

---

## La solución
```
┌─────────────────────────────────────────┐
│                                         │
│       ¿Qué quieres hacer?               │
│                                         │
│       [Aprender Go____________]         │
│                                         │
│            [ Guardar ]                  │
│                                         │
└─────────────────────────────────────────┘
```

Sin categorías obligatorias. Sin fechas límite. Sin culpa.

Solo captura la chispa antes de que se apague.

---

## Filosofía

| Principio | Implementación |
|-----------|----------------|
| Fricción cero | La app abre directo al input |
| Sin juicio | No hay rachas, no hay "fallaste" |
| Silencio respetuoso | Sin notificaciones intrusivas, sin textos motivacionales |
| Completar es celebrar | Un swipe y listo |

---

## Estado actual

**Versión:** 0.1.0 (MVP en validación)

| Feature | Estado |
|---------|--------|
| Capturar chispa | ✅ Funciona |
| Ver pendientes | ✅ Funciona |
| Completar (swipe/tap) | ✅ Funciona |
| Persistencia local | ✅ Funciona |
| Categorías | 🔨 Construido, UI oculta |
| Historial de estados | 🔨 Construido, UI oculta |
| Notificaciones | 📋 Planificado |
| Sincronización | 📋 Planificado |

### Demo 

<img src="docs/assets/chispa-demo-v0.1.0.gif" alt="Demostración de la aplicación" width="300" />

---

## Stack técnico

| Capa | Tecnología | Justificación |
|------|------------|---------------|
| Framework | Flutter 3.38 | Multiplataforma desde un solo código |
| Lenguaje | Dart | Tipado fuerte, async nativo |
| Base de datos | SQLite (sqflite) | Local, sin dependencia de red, privacidad total |
| Estado | setState | Suficiente para MVP, migrar a Riverpod si escala |

---

## Arquitectura

### Estructura por features
```ini
lib/
  core/                          # Código compartido
    database/
      database_service.dart      # Singleton, conexión SQLite
    theme/
      app_theme.dart             # Sistema de diseño
    widgets/                     # Componentes reutilizables
  
  features/                      # Dominios aislados
    chispa/
      models/
      services/
      screens/
    categoria/
      models/
      services/
    estado/
      models/
      services/
  
  main.dart
```

### Modelo de datos
```
┌─────────────┐       ┌──────────────────┐       ┌─────────────┐
│   Chispa    │       │ HistorialEstado  │       │   Estado    │
├─────────────┤       ├──────────────────┤       ├─────────────┤
│ id          │──────<│ chispa_id        │       │ id          │
│ texto       │       │ estado_id        │>──────│ nombre      │
│ creada_en   │       │ fecha_cambio     │       └─────────────┘
└─────────────┘       └──────────────────┘       

┌─────────────┐       ┌──────────────────┐       ┌─────────────┐
│   Chispa    │       │ ChispaCategoria  │       │  Categoria  │
├─────────────┤       ├──────────────────┤       ├─────────────┤
│ id          │──────<│ chispa_id        │       │ id          │
│             │       │ categoria_id     │>──────│ nombre      │
└─────────────┘       └──────────────────┘       └─────────────┘
```

### Decisiones clave

| Decisión | Justificación |
|----------|---------------|
| Estado inferido, no almacenado | El estado actual se obtiene del último registro en historial. Garantiza consistencia. |
| Relación muchos-a-muchos para categorías | Una chispa puede ser "personal" y "salud" al mismo tiempo |
| SQLite sobre SharedPreferences | Permite queries complejas y migración futura a Postgres |
| Servicios como capa de abstracción | La UI nunca toca la base de datos directamente |

---

## Instalación

### Prerrequisitos

- Flutter SDK 3.x
- Android Studio / Xcode
- Dispositivo físico o emulador

### Clonar y ejecutar
```bash
# Clonar
git clone https://github.com/cfernandom/chispa.git
cd chispa

# Instalar dependencias
flutter pub get

# Ejecutar en modo debug
flutter run

# Compilar APK para Android
flutter build apk --release

# Compilar para iOS
flutter build ios --release
```

### Ubicación del APK
```
build/app/outputs/flutter-apk/app-release.apk
```

---

## Sistema de diseño

### Colores

| Token | Hex | Uso |
|-------|-----|-----|
| background | `#FAFAFA` | Fondo general |
| surface | `#FFFFFF` | Cards, modales |
| textPrimary | `#2D2D2D` | Texto principal |
| textSecondary | `#757575` | Texto secundario |
| success | `#4CAF50` | Completar |
| accent | `#1976D2` | Enlaces, chips |

### Espaciado

Sistema de 8px: `4, 8, 16, 24, 32, 48`

### Tipografía

Familia: Inter
- Título: 24px / 600
- Body: 18px / 400
- Secondary: 14px / 400

---

## Roadmap

### v0.1.0 — MVP brutal ✅
- [x] Capturar chispa
- [x] Ver pendientes
- [x] Completar

### v0.2.0 — Validación (según resultados de dogfooding)
- [ ] Notificación diaria configurable
- [ ] Ver chispas completadas

### v0.3.0 — Organización
- [ ] Activar categorías en UI
- [ ] Vista agrupada por categoría
- [ ] Filtros por estado

### v1.0.0 — Lanzamiento público
- [ ] Onboarding
- [ ] Configuración de hora de recordatorio
- [ ] Estadísticas básicas
- [ ] Play Store / App Store

### Futuro
- [ ] Sincronización entre dispositivos
- [ ] Versión web
- [ ] API pública

---

## Documentación

| Documento | Descripción |
|-----------|-------------|
| [SRS IEEE 830](docs/srs-ieee830.md) | Especificación formal de requisitos |
| [Decisiones de arquitectura](docs/arquitectura/decisiones.md) | ADRs del proyecto |
| [Sistema de diseño](docs/diseño/sistema-diseño.md) | Tokens y componentes |

---

## Validación

Este proyecto sigue la metodología de **dogfooding**: usar tu propio producto para validarlo.

### Protocolo actual (v0.1.0)

- **Duración:** 7 días
- **Hipótesis:** ¿La fricción cero para capturar es suficiente sin recordatorios externos?
- **Métricas:** Chispas capturadas, completadas, días de uso

### Resultados

_Pendiente de completar después del período de prueba._

---

## Contribuir

Este es un proyecto personal en fase de validación. Por ahora no acepto contribuciones externas, pero las issues con feedback son bienvenidas.

---

## Contexto

Chispa nace de un problema real: las mejores intenciones llegan en los peores momentos. Cuando estás agotado, las apps de productividad tradicionales piden demasiado. Fechas, proyectos, prioridades.

Chispa no pide nada. Solo escucha.

Este proyecto es parte de mi camino para convertirme en arquitecto de software, documentado públicamente como caso de estudio.

---

## Licencia

MIT © Cristhian F. Moreno 2025

---

## Contacto

- GitHub: [@cfernandom](https://github.com/cfernandom)
- Twitter: [@fernan2197](https://x.com/fernan2197)

---

<p align="center">
  <i>Construido con ❤️ y café a las 2am</i>
</p>
