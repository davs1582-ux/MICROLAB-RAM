{{ config(materialized='view') }}

SELECT
    a.*,
    c.codigo_antimicrobiano,
    c.familia_farmacologica,
    CASE
        WHEN a.resultado = 'R' THEN 1
        ELSE 0
    END AS indicador_resistencia,
    1 AS cantidad_pruebas
FROM {{ ref('stg_antibiogramas') }} a
LEFT JOIN {{ ref('stg_catalogo_antimicrobianos') }} c
    ON UPPER(a.antimicrobiano) = UPPER(c.antimicrobiano)
