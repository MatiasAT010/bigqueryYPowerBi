WITH tasa_base AS (
  SELECT AVG(CASE WHEN (`math score` + `reading score` + `writing score`) / 3 < 60
             THEN 1.0 ELSE 0.0 END) AS base
  FROM `taller-498022.students.performance`
)
SELECT
  lunch AS categoria,   
  ROUND(AVG(CASE WHEN (`math score` + `reading score` + `writing score`) / 3 < 60
        THEN 1.0 ELSE 0.0 END) * 100, 2) AS pct_riesgo,
  ROUND(AVG(CASE WHEN (`math score` + `reading score` + `writing score`) / 3 < 60
        THEN 1.0 ELSE 0.0 END) / tasa_base.base, 2) AS lift
FROM `taller-498022.students.performance`, tasa_base
GROUP BY lunch, tasa_base.base 
ORDER BY lift DESC;