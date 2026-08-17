══════════════════════════════════════════
-- RetailChain — UNION y UNION ALL
-- Autor: Lorena Scaloni
-- Fecha: 17/08/2026
-- ══════════════════════════════════════════
-- ── CONSULTA 1: UNION ────────────────────
-- Reporte de Catálogo Unificado
-- Pregunta de negocio: ¿Qué productos únicos comercializa
-- la empresa en toda su red de sucursales?
-- Operador: UNION (elimina filas completamente duplicadas)

SELECT*FROM inventario_sucursal_norte
UNION
SELECT*FROM inventario_sucursal_sur;

-- ── CONSULTA 2: UNION ALL ────────────────
-- Auditoría de Stock Total
-- Pregunta de negocio: ¿Cuántos registros físicos de stock
-- existen en total entre ambas sucursales?
-- Operador: UNION ALL (mantiene todos los registros incluyendo duplicados)

SELECT * FROM inventario_sucursal_norte
UNION ALL
SELECT * FROM inventario_sucursal_sur;

-- ── CONSULTA 3: COMPARACIÓN DE RESULTADOS ─
-- Ejecutá estas dos consultas para comparar cuántas filas

SELECT COUNT(*) AS filas_union     
FROM (
       SELECT* FROM inventario_sucursal_norte
UNION
       SELECT* FROM inventario_sucursal_sur) AS resultado_union;

SELECT COUNT(*) AS filas_union_all 
FROM (
       SELECT * FROM inventario_sucursal_norte
UNION ALL
      SELECT * FROM inventario_sucursal_sur) AS resultado_union_all;

-- devuelve cada operador y explicá la diferencia en tu README
SELECT COUNT(*) AS filas_union     FROM (/* tu UNION aquí */)     AS resultado_union;
SELECT COUNT(*) AS filas_union_all FROM (/* tu UNION ALL aquí */) AS resultado_union_all;
