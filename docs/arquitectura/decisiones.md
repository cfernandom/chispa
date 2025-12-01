# Decisiones de Arquitectura - Chispa

## 2025-11-29: Modelo de datos

**Contexto:** Necesitamos almacenar chispas con categorías y estados.

**Decisión:** SQLite local con relaciones normalizadas.

**Alternativas consideradas:**
- SharedPreferences (muy simple, no escala)
- Backend remoto (innecesario para MVP)

**Consecuencias:**
- Podemos hacer queries complejas
- Migración a Postgres será trivial si escalamos