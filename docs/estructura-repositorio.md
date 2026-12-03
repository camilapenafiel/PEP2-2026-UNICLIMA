# Mapa y criterios de organización del repositorio

Este documento describe la estructura que existe actualmente. Se prioriza conservar el proyecto clonable y evitar mover o duplicar archivos de código.

## Código ejecutable

### `PROYECTO_PR_BD_PE/`

Es la ubicación real del proyecto C# Windows Forms. Contiene:

- `CapaDatos/`: acceso a SQL Server y consultas de datos.
- `CapaEntidades/`: clases que representan entidades/datos.
- `CapaNegocio/`: lógica de negocio y pronóstico.
- `Form*.cs`, `Form*.Designer.cs`, `Form*.resx`: formularios, diseño y recursos asociados.
- `Rep*.rdlc`: definiciones de reportes.
- `DataSetClima.*`, `Properties/`, `Resources/`, `Utils/`: archivos de soporte que forman parte del proyecto.

**No mover ni borrar estos archivos como parte de una limpieza de carpetas.** Los archivos Designer, RESX, RDLC, XSD y recursos pueden ser dependencias del proyecto.

### `PROYECTO_PR_BD_PE.slnx`

Solución situada en la raíz que referencia el proyecto C# anterior. Es necesaria para abrir la solución de forma directa.

### `src/`

Actualmente contiene solo subcarpetas con archivos `.gitkeep`; no hay código fuente real dentro. La aplicación no está duplicada allí. Se conserva por ahora para no hacer cambios estructurales destructivos. No colocar una segunda copia de los formularios en esta ruta.

## Base de datos

### `database/scripts/`

Debe contener scripts SQL reproducibles para crear la estructura de la base de datos (tablas, claves primarias, claves foráneas, índices y, si corresponde, vistas y objetos propios del proyecto).

### `database/consultas/`

Debe contener consultas SQL de uso frecuente, diagnóstico o reportes que no estén guardadas como procedimientos almacenados.

**Estado revisado:** estas dos carpetas solo contienen archivos `.gitkeep`; no se encontró un script SQL de creación, un backup ni una copia de base de datos versionada en el árbol actual del repositorio. El archivo `.gitignore` excluye extensiones de archivos de datos de SQL Server como `.mdf`, `.ldf` y `.ndf`.

No subir bases de datos con credenciales, datos personales o datos reales sensibles. Para que otra persona pueda reconstruir la base, se debe preparar y probar un script de esquema sin contraseñas.

## Documentación

### `docs/`

- `probabilidad-estadistica.md`: documentación del componente de Probabilidad y Estadística.
- `planificacion/gantt/`: cronograma y diagrama de Gantt.
- `proyecto/`: informe general del proyecto.
- `presentacion/`: archivos de presentaciones.
- `tecnica/`: espacios previstos para arquitectura, base de datos, hardware, interfaz y UML.
- `analisis/` y `requisitos/`: espacios previstos para análisis y requisitos.

Varias subcarpetas técnicas y de documentación todavía solo contienen `.gitkeep`. No representan documentos duplicados: son marcadores para conservar directorios vacíos en Git.

### `Evidencias/`

Contiene siete capturas y un README que las describe. Mantener las capturas junto a su índice.

### `EQUIPO/`

Contiene archivos de texto con los integrantes y responsabilidades declaradas. Actualizar estos archivos cuando el equipo acuerde cambios; no atribuir tareas sin evidencia.

## Recursos y pruebas

- `PROYECTO_PR_BD_PE/Resources/`: recursos que están dentro del proyecto C# y pueden ser usados por la aplicación.
- `resources/images/` y `resources/diagrams/`: actualmente son directorios vacíos de referencia. No copiar aquí los recursos del proyecto sin comprobar antes si se necesitan compartir fuera de la aplicación.
- `tests/hardware/`, `tests/integracion/`, `tests/software/`: actualmente contienen marcadores de carpeta, no pruebas automatizadas.

## Presentaciones

En `docs/presentacion/` hay tres PDF con nombres/fechas diferentes. Se conservan todos por ahora porque el repositorio no indica cuál es la versión aprobada. El equipo debe identificar la versión final y, si desea conservar las anteriores, renombrarlas o moverlas a una subcarpeta `historico/` sin eliminar archivos.

## Reglas para mantener el orden

1. No duplicar el proyecto C# en otra carpeta.
2. No mover ni eliminar formularios, archivos Designer/RESX, RDLC, XSD, recursos o la solución.
3. Guardar scripts de estructura en `database/scripts/` y consultas independientes en `database/consultas/`.
4. Guardar documentación explicativa en `docs/`, no copias del código fuente.
5. Mantener capturas en `Evidencias/` y explicar su contenido en su README.
6. No subir contraseñas, cadenas de conexión privadas, archivos de usuario de Visual Studio ni bases de datos reales con información sensible.
