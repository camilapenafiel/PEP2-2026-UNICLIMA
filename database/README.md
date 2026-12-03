# Base de datos de UNICLIMA METRICS

Esta carpeta está destinada a los archivos necesarios para preparar o consultar la base de datos de UNICLIMA en SQL Server.

## Organización

- `scripts/`: scripts reproducibles de creación y actualización de estructura (tablas, claves, relaciones, índices y vistas).
- `consultas/`: consultas SQL de consulta, verificación y reportes.

## Estado actual

En la revisión del repositorio, ambas carpetas contienen únicamente archivos `.gitkeep`. **No se encontró un archivo `.sql` de creación, un backup `.bak` ni una copia de base de datos versionada.**

Esto significa que clonar el repositorio no basta para crear la base de datos. El equipo debe exportar desde SQL Server un script de esquema, revisarlo para quitar rutas locales, contraseñas y datos privados, y probarlo en una base vacía antes de incorporarlo.

## Qué incorporar

1. Un script de esquema con tablas, claves primarias, claves foráneas, índices y vistas necesarias.
2. Scripts adicionales solo si son necesarios para configurar datos de demostración no sensibles.
3. Consultas SQL usadas por el proyecto, cuando sean útiles para mantenimiento o diagnóstico.

No guardar aquí archivos de base de datos reales con información sensible ni credenciales. No inventar scripts a partir de la estructura esperada: deben generarse desde la base de datos real y probarse.
