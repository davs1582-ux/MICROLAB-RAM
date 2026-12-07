{{ config(materialized='view') }}

SELECT
    UPPER(TRIM(codigo_antimicrobiano)) AS codigo_antimicrobiano,
    TRIM(antimicrobiano) AS antimicrobiano,
    TRIM(familia_farmacologica) AS familia_farmacologica
FROM {{ source('microlab_catalogo', 'catalogo_antimicrobianos') }}
