SELECT *
FROM {{ ref('mart_resistencia') }}
WHERE total_pruebas IS DISTINCT FROM
      (total_resistentes + total_sensibles + total_intermedios)
