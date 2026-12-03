# UNICLIMA METRICS

Sistema IoT de monitoreo meteorológico local, análisis estadístico y pronóstico para el campus de la Universidad Privada Franz Tamayo (UNIFRANZ).

## 1. Problema y propósito

Las aplicaciones meteorológicas generales pueden no representar las condiciones de un punto específico del campus. UNICLIMA METRICS busca recopilar mediciones ambientales locales mediante una estación IoT, almacenarlas y presentarlas para su consulta, análisis y uso didáctico.

## 2. Objetivo

Integrar hardware basado en ESP32, sensores ambientales, comunicación Wi-Fi/HTTP, almacenamiento en Microsoft SQL Server y una aplicación de escritorio en C# Windows Forms para consultar mediciones, revisar históricos, generar análisis, pronósticos y reportes.

## 3. Usuarios

- **Administrador:** gestión de usuarios, estaciones y funciones administrativas.
- **Investigador / usuario de consulta:** consulta de información climática, históricos, estadísticas y reportes.
- **Comunidad universitaria:** consulta de condiciones ambientales locales y pronósticos.

## 4. Funcionalidades documentadas en el código

- **Monitoreo:** pantalla principal y consulta de condiciones por estación.
- **Históricos y métricas:** gráficas y resumen estadístico en `Form4Metricas`.
- **Pronóstico:** clase `CN_Pronostico` con ML.NET y `ForecastBySsa`.
- **Reportes:** informes RDLC y módulos de gestión de usuarios/perfil.

El alcance real de cada variable debe interpretarse según su conexión efectiva con los sensores y la base de datos. La documentación estadística explica las limitaciones actualmente identificadas.

## 5. Tecnologías

- C# y Windows Forms sobre .NET.
- Microsoft SQL Server.
- ML.NET (series temporales).
- LiveCharts2 / SkiaSharp.
- Reportes RDLC.
- ESP32 y sensores ambientales.

## 6. Integrantes

- **Camila Raquel Choque Peñafiel** — Líder.
- **José Carlos Trujillo Soliz** — Diseño y desarrollo de interfaz de usuario; apoyo en integración, pruebas y documentación.

Las responsabilidades individuales se registran en [EQUIPO](EQUIPO/).

## 7. Estructura real del repositorio

La aplicación C# que se puede abrir y compilar está en `PROYECTO_PR_BD_PE/`. La carpeta `src/` contiene actualmente directorios de referencia vacíos; no contiene una segunda copia del código.

Consulta el [mapa detallado de carpetas](docs/estructura-repositorio.md).

| Ruta | Contenido |
|---|---|
| `PROYECTO_PR_BD_PE/` | Proyecto C# real: formularios, capas de datos/negocio/entidades, reportes RDLC, recursos y configuración. |
| `PROYECTO_PR_BD_PE.slnx` | Solución de Visual Studio que referencia el proyecto C#. |
| `database/` | Espacio destinado a scripts SQL reproducibles; revisar su [README](database/README.md). |
| `docs/` | Documentación técnica, estadística, planificación e informes. |
| `Evidencias/` | Capturas de pantalla y su índice descriptivo. |
| `EQUIPO/` | Archivos de identificación y responsabilidades de integrantes. |
| `tests/` | Espacios de organización para pruebas; actualmente contienen marcadores de carpeta. |
| `resources/` | Espacios de referencia para recursos compartidos; los recursos usados por la aplicación están en el proyecto C#. |
| `.github/` | Configuración y plantillas de GitHub. |

## 8. Probabilidad y Estadística

El componente estadístico está documentado en [docs/probabilidad-estadistica.md](docs/probabilidad-estadistica.md). Allí se describen el tipo de estudio, población, muestra operativa, fuente de datos, técnicas descriptivas, frecuencias empíricas, pronóstico y limitaciones de la implementación.

## 9. Clonar y abrir el proyecto

1. Clonar el repositorio:
   ```bash
   git clone https://github.com/camilapenafiel/PEP2-2026-UNICLIMA.git
   ```
2. Abrir `PROYECTO_PR_BD_PE.slnx` con una versión de Visual Studio compatible con el SDK de .NET indicado en el archivo `PROYECTO_PR_BD_PE/PROYECTO_PR_BD_PE.csproj`.
3. Restaurar los paquetes NuGet.
4. Configurar una cadena de conexión propia y autorizada para SQL Server. **No compartir ni subir contraseñas, tokens ni cadenas de conexión con credenciales.**
5. Preparar la base de datos siguiendo los scripts SQL que el equipo incorpore en `database/scripts/`. Actualmente esa carpeta todavía no contiene un script de creación.
6. Ejecutar la aplicación desde Visual Studio.

> La clonación descarga el código y los archivos versionados, pero no crea automáticamente una base de datos remota ni proporciona credenciales de acceso.

## 10. Estado del proyecto

El README anterior reportaba un avance aproximado del 80 %. Ese porcentaje debe actualizarse por el equipo con base en pruebas y tareas verificadas antes de cada entrega. El estado funcional, las pruebas pendientes y las evidencias deben mantenerse sincronizados con el código actual.

## 11. Evidencias y planificación

- [Capturas del sistema](Evidencias/README.md)
- [Diagrama de Gantt](docs/planificacion/gantt/Diagrama_Gantt_UNICLIMA.pdf)
- [Documentación estadística](docs/probabilidad-estadistica.md)
- [Mapa del repositorio](docs/estructura-repositorio.md)
