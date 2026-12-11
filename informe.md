# Práctica 4a-bis: Barras y pastel con datos de ventas

**Para:** Gerencia de RetailAndina S.A.  
**De:** Análisis de Ventas y Datos  
**Fecha:** 10/12/2026  

## Resumen ejecutivo

Este informe revisa los 280 registros diarios de `data/ventas_diarias.csv` (5 sucursales durante 56 días, del 28/09 al 22/11/2026) comparando la región según cuántos días aparecen registrados frente a cuánto dinero se vende en dólares. Si contamos días, la Sierra concentra el 60.0% (168 días) porque agrupa 3 sucursales frente a 2 de la Costa (112 días, 40.0%). En cambio, si miramos el rendimiento diario en dólares, la Costa promedia USD 2,212.4 por día frente a USD 1,588.0 en la Sierra (39.3% más). Distinguir entre contar días o contar dólares evita sacar conclusiones equivocadas al evaluar el desempeño de cada zona y ayuda a enfocar el seguimiento en las sucursales con menor venta.

## 1. Tablas de frecuencia

### Por región

| Región | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Sierra | 168 | 0.60 |
| Costa | 112 | 0.40 |
| **Total** | **280** | **1.00** |

### Por sucursal

| Sucursal | Región | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|---:|
| Quito Norte | Sierra | 56 | 0.20 |
| Quito Sur | Sierra | 56 | 0.20 |
| Cuenca | Sierra | 56 | 0.20 |
| Guayaquil Centro | Costa | 56 | 0.20 |
| Guayaquil Norte | Costa | 56 | 0.20 |
| **Total** | | **280** | **1.00** |

Ambas tablas suman 280 registros en frecuencia absoluta y 1.00 en frecuencia relativa. Contar días indica cuántas observaciones o días-tienda hay en el archivo, no el ingreso generado; cada una de las cinco sucursales tiene 56 días reportados, por lo que el 60.0% de la Sierra simplemente refleja que tiene tres tiendas en el dataset.

## 2. Barras de días

![Días de venta registrados por región](figuras/barras_dias_region.png)

La Sierra acumula 168 días registrados y la Costa 112 días (una relación de 1.5 a 1, igual a las 3 sucursales de la Sierra frente a las 2 de la Costa). El gráfico incluye el período en el título, etiqueta el eje vertical como «Días registrados» y comienza en cero.

![Días de venta registrados por sucursal](figuras/barras_dias_sucursal.png)

Las cinco sucursales tienen exactamente 56 días registrados, lo que muestra que todas cubren el mismo número de fechas. Se emplean barras horizontales con escala desde cero para leer con comodidad el nombre de cada sucursal.

## 3. Días vs. volumen

| Región | Días | % días | Ventas (USD) | % volumen | Venta media por día (USD) |
|---|---:|---:|---:|---:|---:|
| Sierra | 168 | 60.0% | 266,792 | 51.8% | 1,588.0 |
| Costa | 112 | 40.0% | 247,784 | 48.2% | 2,212.4 |
| **Total** | **280** | **100.0%** | **514,576** | **100.0%** | **1,837.8** |

En días registrados destaca la Sierra (168 días, 60.0% frente a 112 días y 40.0% de la Costa), pero en venta media diaria sobresale la Costa con USD 2,212.4 frente a USD 1,588.0 de la Sierra (39.3% por encima). Los resultados no coinciden porque un día registrado es solo un registro de calendario por tienda, mientras que el volumen mide dólares recaudados: la Sierra suma más días por tener una sucursal más, pero cada día aporta en promedio menos dinero y su participación en el volumen total baja al 51.8%.

## 4. Barras de volumen

![Ventas totales por región](figuras/barras_volumen_region.png)

En dólares acumulados, la Sierra suma USD 266,792 y la Costa USD 247,784, una diferencia de USD 19,008 a favor de la Sierra en el total del período. El eje vertical muestra «Ventas (USD)» con formato de miles y parte desde cero.

![Ventas totales por sucursal](figuras/barras_volumen_sucursal.png)

Guayaquil Centro (USD 130,917) y Guayaquil Norte (USD 116,867) encabezan el volumen, seguidas por Quito Norte (USD 108,537), Quito Sur (USD 85,784) y Cuenca (USD 72,471). Ordenar las barras horizontales de menor a mayor/mayor a menor y arrancar en cero facilita comparar los montos y leer las etiquetas sin encimarse.

## 5. Pasteles

![Proporción de días por región](figuras/pastel_dias_region.png)

El pastel muestra 60.0% para la Sierra y 40.0% para la Costa; al ser solo dos categorías es legible, pero repite la proporción de días ya vista en barras sin sumar información adicional.

![Participación en ventas por sucursal](figuras/pastel_volumen_sucursal.png)

Con cinco porciones resulta difícil comparar ángulos y notar diferencias cercanas como Guayaquil Norte (22.7%) frente a Quito Norte (21.1%), por lo que las barras horizontales ordenadas son una mejor opción para este tipo de comparación.

## 6. Interpretación para gerencia

Si se evalúa el desempeño diario en dólares, la Costa obtiene un mayor promedio por día (USD 2,212.4 vs. USD 1,588.0 en la Sierra) y sus dos tiendas ocupan los dos primeros lugares en ventas totales, mientras que la Sierra tiene más días registrados (168 días, 60.0%) por contar con tres sucursales. En cualquier presentación gerencial conviene aclarar primero si la cifra está en base días o en base dólares para no confundir cobertura con recaudación. Para fijar metas y asignar apoyo operativo, es más útil mirar el promedio diario por tienda y revisar qué ocurre en las sucursales de menor venta, en especial Cuenca (USD 72,471) y Quito Sur (USD 85,784).

## Checklist

- [x] Las tablas cierran en 280 y 1.00.
- [x] Los títulos indican qué se muestra.
- [x] Los ejes tienen unidades.
- [x] Las barras comienzan en cero.
- [x] Las barras de sucursal están ordenadas y son horizontales.
- [x] El pastel de región incluye evaluación.
- [x] El pastel de sucursal incluye diagnóstico.
- [x] Cada gráfico tiene interpretación breve con cifras.
- [x] Los scripts corren desde la raíz del repositorio.
- [x] Las figuras están guardadas en `figuras/`.
