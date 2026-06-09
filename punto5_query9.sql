SELECT
  lunch AS categoria, 
  ROUND(AVG(CASE WHEN (`math score` + `reading score` + `writing score`) / 3 < 60
        THEN 1.0 ELSE 0.0 END) * 100, 2) AS pct_riesgo,
  COUNT(*) AS cantidad
FROM `taller-498022.students.performance`
GROUP BY lunch
ORDER BY pct_riesgo DESC;