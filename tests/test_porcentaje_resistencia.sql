SELECT *
FROM {{ ref('mart_resistencia') }}
WHERE porcentaje_resistencia IS DISTINCT FROM
      ROUND(100.0 * total_resistentes /
      NULLIF(total_pruebas, 0), 2)
