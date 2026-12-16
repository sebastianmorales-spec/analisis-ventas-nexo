# Análisis de ventas y cumplimiento de metas 2025, Distribuidora Nexo

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-003B57?logo=sqlite&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)

![Dashboard](imagenes/dashboard.png)
![Navegación del dashboard](imagenes/dashboard.gif)

## 🎯 Problema de negocio
La gerencia comercial de Distribuidora Nexo necesitaba saber cómo evolucionaron las ventas durante 2025 y qué vendedores cumplieron su meta, para definir las metas e incentivos de 2026.

## 📊 Datos
Datos ficticios de 2025: 477 ventas de 8 vendedores en 4 regiones y 5 categorías, más la meta mensual de cada vendedor.

| Archivo | Contenido |
|---|---|
| `datos/ventas_2025.csv` | Una fila por venta: fecha, vendedor, región, categoría y monto |
| `datos/metas_2025.csv` | Meta mensual de cada vendedor |

## 🛠️ Proceso
1. Revisión de los datos: tipos, duplicados y valores vacíos.
2. Consultas SQL para calcular ventas por mes y cumplimiento por vendedor.
3. Análisis exploratorio en Python (pandas y matplotlib).
4. Dashboard en Power BI con medidas de venta, meta y cumplimiento.

### Modelo de datos
![Modelo](imagenes/modelo.png)
 
### Medidas principales
```dax
Venta Total = SUM ( ventas_2025[Monto_CLP] )
Meta Total = SUM ( metas_2025[Meta_CLP] )
% Cumplimiento = DIVIDE ( [Venta Total], [Meta Total] )
```


### Modelo de datos
![Modelo](imagenes/modelo.png)
 
### Medidas principales
```dax
Venta Total = SUM ( ventas_2025[Monto_CLP] )
Meta Total = SUM ( metas_2025[Meta_CLP] )
% Cumplimiento = DIVIDE ( [Venta Total], [Meta Total] )
```


## 💡 Resultados e insights
- La venta 2025 fue de $454,8 millones, con un cumplimiento global de 100,5% sobre la meta.
- Diciembre fue el mejor mes ($55,8 millones), cerca de 1,5 veces el promedio mensual; enero y febrero fueron los más bajos.
- 6 de 8 vendedores cumplieron su meta anual. Fernanda Muñoz lideró con 104,8% y cumplió 10 de 12 meses.
- Paula Vargas quedó en 94,6% y cumplió solo 4 de 12 meses: es el foco de apoyo para 2026.
- Abarrotes y Bebidas concentran el 67,6% de la venta.

## 🔗 Archivos del proyecto
- [Consultas SQL](sql/consultas_ventas.sql)
- [Notebook de análisis en Python](notebooks/analisis_ventas.ipynb)
- [Dashboard de Power BI (.pbix)](dashboard/dashboard_ventas_nexo.pbix)


## 📁 Estructura del repositorio
```
datos/            ← archivos de origen (CSV)
sql/              ← consultas SQL
notebooks/        ← análisis en Python
dashboard/        ← archivo .pbix
imagenes/         ← capturas para el README
requirements.txt  ← librerías de Python


```

## 👤 Autor
Sebastián Morales · [LinkedIn](https://www.linkedin.com/in/tu-perfil)
