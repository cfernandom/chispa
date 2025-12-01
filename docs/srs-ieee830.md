# Especificación de Requisitos de Software
## Chispa v0.1.0

**Estándar:** IEEE 830-1998 (adaptado)
**Fecha:** 29 de noviembre de 2025
**Autor:** Crithian F. Moreno, 
**Estado:** MVP en validación

---

# 1. Introducción

## 1.1 Propósito

Este documento especifica los requisitos de software para Chispa v0.1.0, una aplicación móvil para capturar intenciones personales en momentos de inspiración.

**Audiencia:** El desarrollador (yo mismo), futuros colaboradores, y referencia educativa.

## 1.2 Alcance

**Chispa** es una aplicación móvil que permite:
- Capturar intenciones ("chispas") con fricción mínima
- Visualizar intenciones pendientes
- Marcar intenciones como completadas

**No incluye en esta versión:**
- Sincronización entre dispositivos
- Notificaciones
- Categorización
- Análisis de patrones

**Beneficios esperados:**
- Reducir la pérdida de intenciones por falta de captura inmediata
- Crear conciencia sobre patrones de comportamiento personal

## 1.3 Definiciones y acrónimos

| Término    | Definición                                                        |
| ---------- | ----------------------------------------------------------------- |
| Chispa     | Una intención o deseo capturado por el usuario                    |
| Estado     | Condición actual de una chispa: pendiente, completada, descartada |
| Dogfooding | Práctica de usar el propio producto para validarlo                |
| MVP        | Minimum Viable Product - versión mínima funcional                 |

## 1.4 Referencias

- IEEE 830-1998: Recommended Practice for Software Requirements Specifications
- Material Design 3: Sistema de diseño de Google
- Flutter Documentation: Framework de desarrollo

## 1.5 Visión general

- **Sección 2:** Descripción general del producto y contexto
- **Sección 3:** Requisitos específicos funcionales y no funcionales

---

# 2. Descripción General

## 2.1 Perspectiva del producto

Chispa es un producto nuevo e independiente. No reemplaza ni se integra con sistemas existentes en esta versión.

### Contexto del sistema
```
┌─────────────────────────────────────────┐
│              USUARIO                    │
│  (agotado, en cama, con el celular)     │
└─────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────┐
│           CHISPA (móvil)                │
│  ┌─────────────────────────────────┐    │
│  │      Capa de presentación       │    │
│  │   (Flutter - UI/Screens)        │    │
│  └─────────────────────────────────┘    │
│                  │                      │
│  ┌─────────────────────────────────┐    │
│  │      Capa de servicios          │    │
│  │   (Lógica de negocio)           │    │
│  └─────────────────────────────────┘    │
│                  │                      │
│  ┌─────────────────────────────────┐    │
│  │      Capa de datos              │    │
│  │   (SQLite local)                │    │
│  └─────────────────────────────────┘    │
└─────────────────────────────────────────┘
```

## 2.2 Funciones del producto

| ID | Función | Descripción |
|----|---------|-------------|
| F1 | Capturar chispa | Registrar texto libre como nueva intención |
| F2 | Listar pendientes | Mostrar chispas en estado pendiente |
| F3 | Completar chispa | Cambiar estado de pendiente a completada |
| F4 | Persistir datos | Mantener datos entre sesiones |

## 2.3 Características del usuario

### Usuario primario: El creador (yo)

| Característica | Valor |
|----------------|-------|
| Edad | 28 años |
| Experiencia técnica | Alta (desarrollador) |
| Contexto de uso | Noches después del trabajo, fines de semana |
| Estado emocional típico | Agotado, baja energía para decidir |
| Dispositivo | Android / iOS |
| Frecuencia esperada | 1-3 veces por día |

### Escenario de uso típico

> Son las 10pm. Estoy acostado en la cama, agotado después del trabajo. Mientras hago scroll en el celular, pienso "debería aprender Go". Sin Chispa, ese pensamiento se pierde. Con Chispa, abro la app, escribo "Aprender Go" en 5 segundos, y lo cierro. El sábado en la mañana, veo mis chispas pendientes y decido actuar.

## 2.4 Restricciones

| Tipo | Restricción |
|------|-------------|
| Técnica | Desarrollo en Flutter para compatibilidad iOS/Android |
| Técnica | Almacenamiento local únicamente (SQLite) |
| Temporal | MVP funcional en 1 semana |
| Económica | Presupuesto de desarrollo: $0 |
| Diseño | Interfaz minimalista, sin elementos motivacionales |

## 2.5 Suposiciones y dependencias

### Suposiciones

- El usuario tiene un smartphone con Android 6+ o iOS 12+
- El usuario puede leer y escribir en español
- El usuario abrirá la app por iniciativa propia (sin recordatorios en v0.1.0)
- La inspiración ocurre en momentos de baja energía

### Dependencias

| Dependencia | Versión | Propósito |
|-------------|---------|-----------|
| Flutter SDK | 3.x | Framework de desarrollo |
| sqflite | 2.3.0 | Acceso a SQLite |
| path | 1.8.3 | Manejo de rutas de archivo |

---

# 3. Requisitos Específicos

## 3.1 Requisitos funcionales

### RF-001: Capturar chispa

| Campo | Valor |
|-------|-------|
| ID | RF-001 |
| Nombre | Capturar chispa |
| Prioridad | Alta |
| Descripción | El sistema debe permitir al usuario registrar una nueva chispa ingresando texto libre |

**Entradas:**
- Texto de la chispa (string, requerido, 1-500 caracteres)

**Proceso:**
1. Usuario ingresa texto en campo de entrada
2. Usuario presiona botón "Guardar" o tecla Enter
3. Sistema valida que el texto no esté vacío
4. Sistema crea registro en base de datos con:
   - texto: valor ingresado
   - creada_en: timestamp actual
5. Sistema crea registro en historial_estado con:
   - estado_id: 1 (pendiente)
   - fecha_cambio: timestamp actual
6. Sistema limpia el campo de entrada
7. Sistema muestra confirmación visual

**Salidas:**
- Confirmación visual (SnackBar "Chispa guardada")
- Campo de entrada limpio

**Excepciones:**
- Si texto vacío: no ejecutar guardado, sin mensaje de error

---

### RF-002: Listar chispas pendientes

| Campo | Valor |
|-------|-------|
| ID | RF-002 |
| Nombre | Listar chispas pendientes |
| Prioridad | Alta |
| Descripción | El sistema debe mostrar todas las chispas cuyo estado actual sea "pendiente" |

**Entradas:**
- Ninguna (carga automática)

**Proceso:**
1. Sistema consulta chispas con estado actual = pendiente
2. Sistema ordena por fecha de creación descendente (más reciente primero)
3. Sistema renderiza lista de cards

**Salidas:**
- Lista de chispas pendientes, cada una mostrando:
  - Texto de la chispa
  - Indicador visual de estado (círculo vacío)

**Excepciones:**
- Si no hay chispas pendientes: mostrar estado vacío con mensaje e ícono

---

### RF-003: Completar chispa

| Campo       | Valor                                                                              |
| ----------- | ---------------------------------------------------------------------------------- |
| ID          | RF-003                                                                             |
| Nombre      | Completar chispa                                                                   |
| Prioridad   | Alta                                                                               |
| Descripción | El sistema debe permitir cambiar el estado de una chispa de pendiente a completada |

**Entradas:**
- ID de la chispa a completar

**Proceso (swipe):**
1. Usuario desliza card hacia la derecha
2. Sistema muestra fondo verde con ícono check
3. Al completar el swipe, sistema registra nuevo estado
4. Sistema recarga lista de pendientes

**Proceso (tap):**
1. Usuario toca el círculo indicador
2. Sistema registra nuevo estado
3. Sistema recarga lista de pendientes

**Salidas:**
- Chispa desaparece de lista de pendientes
- Registro en historial_estado con estado_id = 2 (completada)

---

### RF-004: Navegación entre pantallas

| Campo | Valor |
|-------|-------|
| ID | RF-004 |
| Nombre | Navegación |
| Prioridad | Alta |
| Descripción | El sistema debe permitir navegar entre pantalla de captura y lista de pendientes |

**Flujos:**

| Desde | Hacia | Acción |
|-------|-------|--------|
| Capturar | Lista | Tap en "Ver chispas pendientes" |
| Lista | Capturar | Tap en FAB (+) |
| Lista | Capturar | Botón back del sistema |

---

## 3.2 Requisitos de interfaz

### 3.2.1 Interfaz de usuario

| Requisito | Especificación |
|-----------|----------------|
| Plataforma | Móvil (Android, iOS) |
| Orientación | Vertical únicamente |
| Tema | Claro (sin modo oscuro en v0.1.0) |
| Fuente | Inter (fallback: sistema) |
| Idioma | Español |

### 3.2.2 Interfaz de hardware

| Requisito | Especificación |
|-----------|----------------|
| Pantalla táctil | Requerida |
| Teclado virtual | Requerido para input |
| Almacenamiento | Mínimo 50MB disponibles |

### 3.2.3 Interfaz de software

| Componente | Requisito |
|------------|-----------|
| Android | API 23+ (Android 6.0) |
| iOS | 12.0+ |
| Base de datos | SQLite (embebido) |

---

## 3.3 Requisitos de rendimiento

| Métrica | Requisito |
|---------|-----------|
| Tiempo de arranque | < 2 segundos en frío |
| Tiempo de guardado | < 500ms |
| Tiempo de carga de lista | < 1 segundo para 100 chispas |
| Tamaño del APK | < 20MB|
| Uso de memoria | < 100MB en ejecución |

---

## 3.4 Restricciones de diseño

### 3.4.1 Arquitectura

| Decisión | Justificación |
|----------|---------------|
| Estructura por features | Escalabilidad y cohesión |
| Servicios como capa de abstracción | Desacoplamiento de UI y datos |
| SQLite local | Sin dependencia de red, privacidad total |
| Estado inferido (no almacenado) | Consistencia garantizada |

### 3.4.2 Base de datos

| Tabla | Propósito |
|-------|-----------|
| chispa | Entidad principal |
| estado | Catálogo de estados posibles |
| historial_estado | Auditoría de cambios de estado |
| categoria | Catálogo de categorías (futuro) |
| chispa_categoria | Relación muchos-a-muchos (futuro) |

---

## 3.5 Atributos de calidad

### 3.5.1 Usabilidad

| Atributo | Requisito |
|----------|-----------|
| Tiempo de aprendizaje | < 30 segundos |
| Acciones para capturar | Máximo 3 (abrir, escribir, guardar) |
| Acciones para completar | Máximo 1 (swipe o tap) |
| Feedback visual | Inmediato en todas las acciones |

### 3.5.2 Confiabilidad

| Atributo | Requisito |
|----------|-----------|
| Pérdida de datos | 0% una vez guardado |
| Disponibilidad | 100% (funciona offline) |
| Recuperación | Datos persisten tras cierre forzado |

### 3.5.3 Mantenibilidad

| Atributo | Requisito |
|----------|-----------|
| Estructura de código | Por features |
| Documentación | README + SRS |
| Versionado | Git con tags semánticos |

### 3.5.4 Portabilidad

| Atributo | Requisito |
|----------|-----------|
| Plataformas | Android + iOS desde mismo código |
| Migración de datos | Exportable a Postgres (futuro) |

---

# Apéndice A: Casos de prueba derivados

| ID | Requisito | Caso de prueba |
|----|-----------|----------------|
| TC-001 | RF-001 | Capturar chispa con texto válido → debe aparecer en lista |
| TC-002 | RF-001 | Intentar guardar con texto vacío → no debe crear registro |
| TC-003 | RF-002 | Abrir lista sin chispas → debe mostrar estado vacío |
| TC-004 | RF-002 | Abrir lista con 3 chispas → debe mostrar 3 cards |
| TC-005 | RF-003 | Swipe derecho en chispa → debe desaparecer de lista |
| TC-006 | RF-003 | Tap en círculo → debe desaparecer de lista |
| TC-007 | RF-004 | Tap en "Ver pendientes" → debe navegar a lista |
| TC-008 | RF-004 | Tap en FAB → debe navegar a captura |

---

# Apéndice B: Historial de cambios

| Versión | Fecha | Cambios |
|---------|-------|---------|
| 0.1.0 | 30-11-2025 | Versión inicial - MVP brutal |

---

# Apéndice C: Aprobaciones

| Rol | Nombre | Fecha |
|-----|--------|-------|
| Desarrollador | Cristhian F. Moreno | 30 de Noviembre de 2025 |
| Arquitecto | Cristhian F. Moreno | 30 de Noviembre de 2025 |
| Product Owner | Cristhian F. Moreno | 30 de Noviembre de 2025 |

