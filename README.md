RetailPro — Proyecto de Análisis de Datos
Proyecto académico desarrollado en el marco de Coderhouse para practicar el proceso de análisis de datos aplicado a un comercio minorista.
Objetivo
Organizar y consultar información de ventas para explorar el desempeño comercial, incluyendo facturación, productos, clientes y períodos de venta. El brief inicial de RetailPro plantea comparar ingresos y rentabilidad entre categorías y observar su evolución temporal.
Herramientas
SQL Server: motor de base de datos y consultas en T-SQL.
SQL Server Management Studio (SSMS): entorno para ejecutar y revisar scripts SQL.
GitHub: almacenamiento y versionado de los archivos del proyecto.
Power BI y Power Query: herramientas previstas en las etapas de transformación, modelado y visualización del proyecto.
Estructura del repositorio
Coderhouse-Analisis-de-Datos/
├── ventas_tech_db.sql
└── RetailPro/
    ├── m4_consultas_negocio.sql
    └── m5_consultas_joins.sql
Archivos SQL
ventas_tech_db.sql: crea la base Ventas_Tech_DB, define las tablas, carga registros de ejemplo y contiene consultas de validación.
RetailPro/m4_consultas_negocio.sql: incluye consultas de resumen mensual, ranking de productos, clientes recurrentes y comparación de facturación por producto.
RetailPro/m5_consultas_joins.sql: incluye consultas con INNER JOIN, LEFT JOIN y UNION ALL.
Cómo revisar los scripts
Instalar y abrir SQL Server Management Studio (SSMS) y conectarse a una instancia de SQL Server.
Abrir primero ventas_tech_db.sql y revisar el contenido antes de ejecutarlo. El script elimina y vuelve a crear las tablas si ya existen, por lo que no debe ejecutarse sobre una base con información que se quiera conservar.
Ejecutar el script de creación y carga en un entorno de práctica.
Abrir los scripts de M4 y M5 y ejecutarlos sobre la base Ventas_Tech_DB creada previamente.
Revisar los resultados y compararlos con los datos de origen.
Alcance y validación
Los registros incluidos en ventas_tech_db.sql son datos de ejemplo preparados para practicar las consultas. Los archivos publicados documentan el código, pero su presencia en GitHub no demuestra por sí sola que se hayan ejecutado correctamente en SQL Server. Antes de utilizar cifras como conclusiones del negocio, es necesario ejecutar las consultas sobre la base correspondiente y validar los resultados.
Repositorio
https://github.com/ornellasolbures-design/Coderhouse-Analisis-de-Datos
