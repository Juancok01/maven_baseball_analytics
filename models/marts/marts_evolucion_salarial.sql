{{
  config(
    materialized='table',
    partition_by={
      "field": "anio_temporada",
      "data_type": "int64",
      "range": {
        "start": 1985,
        "end": 2025,
        "interval": 1
      }
    }
  )
}}

WITH salarios AS (
    SELECT * FROM {{ ref('stg_salarios') }}
),

jugadores AS (
    SELECT * FROM {{ ref('stg_jugadores') }}
)

SELECT
    j.nombre_completo,
    s.anio_temporada,
    s.equipo_id,
    s.salario,
    LAG(s.salario) OVER (PARTITION BY j.jugador_id ORDER BY s.anio_temporada) AS salario_anio_anterior
FROM salarios s
LEFT JOIN jugadores j ON s.jugador_id = j.jugador_id
ORDER BY s.anio_temporada DESC