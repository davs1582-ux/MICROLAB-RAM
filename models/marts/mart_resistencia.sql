{{ config(materialized='table') }}

SELECT
    anio,
    mes,
    servicio,
    microorganismo,
    antimicrobiano,
    familia_farmacologica,
    COUNT(*) AS total_pruebas,
    SUM(indicador_resistencia) AS total_resistentes,
    SUM(indicador_sensibilidad) AS total_sensibles,
    SUM(indicador_intermedio) AS total_intermedios,
    ROUND(
        100.0 * SUM(indicador_resistencia)
        / NULLIF(COUNT(*), 0), 2
    ) AS porcentaje_resistencia
FROM {{ ref('obt_antibiogramas') }}
WHERE resultado IN ('S', 'I', 'R')
GROUP BY
    anio,
    mes,
    servicio,
    microorganismo,
    antimicrobiano,
    familia_farmacologica
