{{ config(materialized='table') }}

SELECT
    *,
    EXTRACT(YEAR FROM fecha) AS anio,
    EXTRACT(MONTH FROM fecha) AS mes,
    CASE
        WHEN resultado = 'S' THEN 1
        ELSE 0
    END AS indicador_sensibilidad,
    CASE
        WHEN resultado = 'I' THEN 1
        ELSE 0
    END AS indicador_intermedio
FROM {{ ref('int_antibiogramas_enriquecidos') }}
