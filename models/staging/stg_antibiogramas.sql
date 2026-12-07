{{ config(materialized='view') }}

SELECT
    TRIM(paciente_id) AS paciente_id,
    TRIM(muestra_id) AS muestra_id,
    TRIM(aislamiento_id) AS aislamiento_id,
    TRY_CAST(fecha AS DATE) AS fecha,
    TRY_CAST(edad_anios AS INTEGER) AS edad_anios,
    UPPER(TRIM(sexo)) AS sexo,
    TRIM(servicio) AS servicio,
    TRIM(tipo_muestra) AS tipo_muestra,
    TRIM(microorganismo) AS microorganismo,
    TRIM(antimicrobiano) AS antimicrobiano,
    UPPER(TRIM(resultado)) AS resultado,
    origen_dato
FROM {{ source('microlab_ram', 'antibiogramas') }}
