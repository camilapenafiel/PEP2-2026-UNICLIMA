# Base de datos de UNICLIMA METRICS

Esta carpeta contiene los scripts SQL necesarios para documentar y reconstruir la estructura de la base de datos en Microsoft SQL Server.

## Organización

- `scripts/01_estructura_uniclima.sql`: creación de la base de datos y de su estructura.
- `consultas/`: consultas SQL de verificación, diagnóstico y reportes.

## Script de estructura

El script `scripts/01_estructura_uniclima.sql` se preparó a partir del archivo de estructura exportado desde SQL Server.

Incluye:
- 14 tablas.
- 1 vista (`dbo.VistaClima`).
- Claves primarias, claves foráneas y restricciones CHECK/DEFAULT.

No incluye:
- Registros de mediciones ni datos de usuarios.
- Contraseñas ni credenciales de conexión.
- Procedimientos almacenados propios de la aplicación: la consulta de objetos de la base encontró únicamente siete procedimientos auxiliares para diagramas de SQL Server (`sp_*diagram`).

## Cómo ejecutar

1. Abrir SQL Server Management Studio (SSMS).
2. Conectarse a una instancia de SQL Server con permisos para crear bases de datos.
3. Abrir `scripts/01_estructura_uniclima.sql`.
4. Revisar que la base `db_acf741_uniclimadb` no exista ya en esa instancia, o utilizar una instancia de pruebas limpia.
5. Ejecutar el script completo.

El script conserva el nombre de base de datos esperado por la aplicación y evita rutas físicas específicas de una computadora. SQL Server asigna las rutas MDF/LDF según la configuración de la instancia.

**Importante:** este script crea la estructura vacía; no restaura el historial de mediciones, usuarios ni otros registros de la base original. Para que la aplicación funcione con datos reales, se requiere una copia de datos autorizada o datos de demostración seguros, además de configurar una cadena de conexión válida en el equipo donde se ejecute.

No ejecutar el script sobre una base que ya tenga estas tablas: las instrucciones CREATE TABLE no están diseñadas como migración ni como actualización repetible.

## Seguridad

No guardar contraseñas, cadenas de conexión privadas, respuestas de seguridad ni datos personales reales en el repositorio. No subir archivos MDF/LDF/BAK con datos sensibles sin autorización.
