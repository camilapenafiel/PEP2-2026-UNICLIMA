/*
    UNICLIMA - Script de estructura de base de datos
    Preparado a partir de UNICLIMA_estructura.sql entregado por el equipo.

    - Crea la base solo si no existe.
    - Conserva el nombre original esperado por la aplicación: db_acf741_uniclimadb.
    - No contiene datos (INSERT), contraseñas ni registros de usuarios/mediciones.
    - Incluye 14 tablas, 1 vista y sus claves/restricciones exportadas.
    - No incluye procedimientos propios: la consulta de sys.procedures solo
      encontró los siete procedimientos auxiliares de diagramas de SQL Server.
    - No fija rutas locales de archivos MDF/LDF; SQL Server usa sus rutas predeterminadas.

    Ejecutar en SSMS con permisos para crear bases de datos.
    Este script está destinado a una instancia limpia donde aún no existan estos objetos.
*/
USE [master];
GO

IF DB_ID(N'db_acf741_uniclimadb') IS NULL
BEGIN
    CREATE DATABASE [db_acf741_uniclimadb];
END;
GO

USE [db_acf741_uniclimadb];
GO

/****** Objeto: Table [dbo].[variables_meteorologicas] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[variables_meteorologicas](
    [id_variable] [int] IDENTITY(1,1) NOT NULL,
    [nombre] [varchar](100) NOT NULL,
    [id_unidad] [int] NOT NULL,
 CONSTRAINT [PK_variables_meteorologicas] PRIMARY KEY CLUSTERED
(
    [id_variable] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: Table [dbo].[mediciones] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[mediciones](
    [id_medicion] [int] IDENTITY(1,1) NOT NULL,
    [fecha_hora] [datetime] NOT NULL,
    [valor] [decimal](10, 2) NOT NULL,
    [id_sensor] [int] NOT NULL,
    [id_variable] [int] NOT NULL,
 CONSTRAINT [PK_mediciones] PRIMARY KEY CLUSTERED
(
    [id_medicion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: View [dbo].[VistaClima] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[VistaClima] AS
SELECT
    m.fecha_hora AS Fecha,
    v.nombre AS Variable,
    m.valor AS Valor
FROM mediciones m
INNER JOIN variables_meteorologicas v ON m.id_variable = v.id_variable;
GO

/****** Objeto: Table [dbo].[alertas_meteorologicas] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[alertas_meteorologicas](
    [id_alerta] [int] IDENTITY(1,1) NOT NULL,
    [fecha_hora] [datetime] NOT NULL,
    [id_usuario] [int] NULL,
    [id_tipo_alerta] [int] NOT NULL,
    [id_estacion] [int] NOT NULL,
    [tipo] [varchar](30) NULL,
    [mensaje] [nvarchar](400) NULL,
    [valor] [decimal](10, 2) NULL,
 CONSTRAINT [PK_alertas_meteorologicas] PRIMARY KEY CLUSTERED
(
    [id_alerta] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: Table [dbo].[condiciones_climaticas] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[condiciones_climaticas](
    [id_condicion] [int] IDENTITY(1,1) NOT NULL,
    [nombre] [varchar](100) NOT NULL,
 CONSTRAINT [PK_condiciones_climaticas] PRIMARY KEY CLUSTERED
(
    [id_condicion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: Table [dbo].[detalles_pronostico] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[detalles_pronostico](
    [id_detalle] [int] IDENTITY(1,1) NOT NULL,
    [valor_predicho] [decimal](10, 2) NOT NULL,
    [id_variable] [int] NOT NULL,
    [id_pronostico] [int] NOT NULL,
 CONSTRAINT [PK_detalles_pronostico] PRIMARY KEY CLUSTERED
(
    [id_detalle] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: Table [dbo].[estaciones_meteorologicas] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[estaciones_meteorologicas](
    [id_estacion] [int] IDENTITY(1,1) NOT NULL,
    [nombre] [varchar](100) NOT NULL,
    [id_ubicacion] [int] NOT NULL,
    [estado] [varchar](10) NOT NULL,
 CONSTRAINT [PK_estaciones_meteorologicas] PRIMARY KEY CLUSTERED
(
    [id_estacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: Table [dbo].[modelo_prediccion] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[modelo_prediccion](
    [id_modelo] [int] IDENTITY(1,1) NOT NULL,
    [algoritmo] [varchar](100) NOT NULL,
 CONSTRAINT [PK_modelo_prediccion] PRIMARY KEY CLUSTERED
(
    [id_modelo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: Table [dbo].[pronosticos] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[pronosticos](
    [id_pronostico] [int] IDENTITY(1,1) NOT NULL,
    [fecha_objetivo] [datetime] NOT NULL,
    [id_modelo] [int] NOT NULL,
    [id_estacion] [int] NOT NULL,
    [id_condicion] [int] NOT NULL,
 CONSTRAINT [PK_pronosticos] PRIMARY KEY CLUSTERED
(
    [id_pronostico] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: Table [dbo].[sensores] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[sensores](
    [id_sensor] [int] IDENTITY(1,1) NOT NULL,
    [id_estacion] [int] NOT NULL,
    [modelo] [varchar](100) NULL,
    [estado] [varchar](50) NULL,
 CONSTRAINT [PK_sensores] PRIMARY KEY CLUSTERED
(
    [id_sensor] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: Table [dbo].[sensores_variables] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[sensores_variables](
    [id_sensor] [int] NOT NULL,
    [id_variable] [int] NOT NULL,
 CONSTRAINT [PK_sensores_variables] PRIMARY KEY CLUSTERED
(
    [id_sensor] ASC,
    [id_variable] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: Table [dbo].[tipos_alerta] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tipos_alerta](
    [id_tipo_alerta] [int] IDENTITY(1,1) NOT NULL,
    [nivel_severidad] [varchar](50) NOT NULL,
 CONSTRAINT [PK_tipos_alerta] PRIMARY KEY CLUSTERED
(
    [id_tipo_alerta] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: Table [dbo].[ubicaciones] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ubicaciones](
    [id_ubicacion] [int] IDENTITY(1,1) NOT NULL,
    [ciudad] [varchar](100) NOT NULL,
    [coordenadas] [varchar](100) NULL,
 CONSTRAINT [PK_ubicaciones] PRIMARY KEY CLUSTERED
(
    [id_ubicacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: Table [dbo].[unidades_medida] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[unidades_medida](
    [id_unidad] [int] IDENTITY(1,1) NOT NULL,
    [simbolo] [varchar](20) NOT NULL,
 CONSTRAINT [PK_unidades_medida] PRIMARY KEY CLUSTERED
(
    [id_unidad] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Objeto: Table [dbo].[Usuarios] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Usuarios](
    [id_usuario] [int] IDENTITY(1,1) NOT NULL,
    [contraseña] [nvarchar](255) NOT NULL,
    [nombre] [nvarchar](100) NULL,
    [apellido] [nvarchar](100) NULL,
    [fecha_nacimiento] [date] NULL,
    [correo] [nvarchar](150) NULL,
    [telefono] [nvarchar](20) NULL,
    [rol] [nvarchar](50) NULL,
    [nickname] [varchar](50) NULL,
    [pregunta_seguridad] [varchar](100) NULL,
    [respuesta_seguridad] [varchar](255) NULL,
 CONSTRAINT [PK_Usuarios] PRIMARY KEY CLUSTERED
(
    [id_usuario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[estaciones_meteorologicas] ADD CONSTRAINT [DF_estaciones_estado] DEFAULT ('ACTIVO') FOR [estado]
GO
ALTER TABLE [dbo].[alertas_meteorologicas] WITH CHECK ADD CONSTRAINT [FK_alertas_estacion] FOREIGN KEY([id_estacion])
REFERENCES [dbo].[estaciones_meteorologicas] ([id_estacion])
GO
ALTER TABLE [dbo].[alertas_meteorologicas] CHECK CONSTRAINT [FK_alertas_estacion]
GO
ALTER TABLE [dbo].[alertas_meteorologicas] WITH CHECK ADD CONSTRAINT [FK_alertas_tipo] FOREIGN KEY([id_tipo_alerta])
REFERENCES [dbo].[tipos_alerta] ([id_tipo_alerta])
GO
ALTER TABLE [dbo].[alertas_meteorologicas] CHECK CONSTRAINT [FK_alertas_tipo]
GO
ALTER TABLE [dbo].[alertas_meteorologicas] WITH CHECK ADD CONSTRAINT [FK_alertas_usuario] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[Usuarios] ([id_usuario])
GO
ALTER TABLE [dbo].[alertas_meteorologicas] CHECK CONSTRAINT [FK_alertas_usuario]
GO
ALTER TABLE [dbo].[detalles_pronostico] WITH CHECK ADD CONSTRAINT [FK_detalles_pronostico] FOREIGN KEY([id_pronostico])
REFERENCES [dbo].[pronosticos] ([id_pronostico])
GO
ALTER TABLE [dbo].[detalles_pronostico] CHECK CONSTRAINT [FK_detalles_pronostico]
GO
ALTER TABLE [dbo].[detalles_pronostico] WITH CHECK ADD CONSTRAINT [FK_detalles_variable] FOREIGN KEY([id_variable])
REFERENCES [dbo].[variables_meteorologicas] ([id_variable])
GO
ALTER TABLE [dbo].[detalles_pronostico] CHECK CONSTRAINT [FK_detalles_variable]
GO
ALTER TABLE [dbo].[estaciones_meteorologicas] WITH CHECK ADD CONSTRAINT [FK_estaciones_ubicacion] FOREIGN KEY([id_ubicacion])
REFERENCES [dbo].[ubicaciones] ([id_ubicacion])
GO
ALTER TABLE [dbo].[estaciones_meteorologicas] CHECK CONSTRAINT [FK_estaciones_ubicacion]
GO
ALTER TABLE [dbo].[mediciones] WITH CHECK ADD CONSTRAINT [FK_mediciones_sensor] FOREIGN KEY([id_sensor])
REFERENCES [dbo].[sensores] ([id_sensor])
GO
ALTER TABLE [dbo].[mediciones] CHECK CONSTRAINT [FK_mediciones_sensor]
GO
ALTER TABLE [dbo].[mediciones] WITH CHECK ADD CONSTRAINT [FK_mediciones_variable] FOREIGN KEY([id_variable])
REFERENCES [dbo].[variables_meteorologicas] ([id_variable])
GO
ALTER TABLE [dbo].[mediciones] CHECK CONSTRAINT [FK_mediciones_variable]
GO
ALTER TABLE [dbo].[pronosticos] WITH CHECK ADD CONSTRAINT [FK_pronosticos_condicion] FOREIGN KEY([id_condicion])
REFERENCES [dbo].[condiciones_climaticas] ([id_condicion])
GO
ALTER TABLE [dbo].[pronosticos] CHECK CONSTRAINT [FK_pronosticos_condicion]
GO
ALTER TABLE [dbo].[pronosticos] WITH CHECK ADD CONSTRAINT [FK_pronosticos_estacion] FOREIGN KEY([id_estacion])
REFERENCES [dbo].[estaciones_meteorologicas] ([id_estacion])
GO
ALTER TABLE [dbo].[pronosticos] CHECK CONSTRAINT [FK_pronosticos_estacion]
GO
ALTER TABLE [dbo].[pronosticos] WITH CHECK ADD CONSTRAINT [FK_pronosticos_modelo] FOREIGN KEY([id_modelo])
REFERENCES [dbo].[modelo_prediccion] ([id_modelo])
GO
ALTER TABLE [dbo].[pronosticos] CHECK CONSTRAINT [FK_pronosticos_modelo]
GO
ALTER TABLE [dbo].[sensores] WITH CHECK ADD CONSTRAINT [FK_sensores_estacion] FOREIGN KEY([id_estacion])
REFERENCES [dbo].[estaciones_meteorologicas] ([id_estacion])
GO
ALTER TABLE [dbo].[sensores] CHECK CONSTRAINT [FK_sensores_estacion]
GO
ALTER TABLE [dbo].[sensores_variables] WITH CHECK ADD CONSTRAINT [FK_sensores_var_sensor] FOREIGN KEY([id_sensor])
REFERENCES [dbo].[sensores] ([id_sensor])
GO
ALTER TABLE [dbo].[sensores_variables] CHECK CONSTRAINT [FK_sensores_var_sensor]
GO
ALTER TABLE [dbo].[sensores_variables] WITH CHECK ADD CONSTRAINT [FK_sensores_var_variable] FOREIGN KEY([id_variable])
REFERENCES [dbo].[variables_meteorologicas] ([id_variable])
GO
ALTER TABLE [dbo].[sensores_variables] CHECK CONSTRAINT [FK_sensores_var_variable]
GO
ALTER TABLE [dbo].[variables_meteorologicas] WITH CHECK ADD CONSTRAINT [FK_variables_unidad] FOREIGN KEY([id_unidad])
REFERENCES [dbo].[unidades_medida] ([id_unidad])
GO
ALTER TABLE [dbo].[variables_meteorologicas] CHECK CONSTRAINT [FK_variables_unidad]
GO
ALTER TABLE [dbo].[estaciones_meteorologicas] WITH CHECK ADD CONSTRAINT [CK_estaciones_estado] CHECK (([estado]='INACTIVO' OR [estado]='ACTIVO'))
GO
ALTER TABLE [dbo].[estaciones_meteorologicas] CHECK CONSTRAINT [CK_estaciones_estado]
GO
ALTER TABLE [dbo].[tipos_alerta] WITH CHECK ADD CONSTRAINT [CHK_Nivel_Severidad] CHECK (([nivel_severidad]='Extrema' OR [nivel_severidad]='Grave' OR [nivel_severidad]='Moderada' OR [nivel_severidad]='Leve'))
GO
ALTER TABLE [dbo].[tipos_alerta] CHECK CONSTRAINT [CHK_Nivel_Severidad]
GO

ALTER DATABASE [db_acf741_uniclimadb] SET READ_WRITE
GO
