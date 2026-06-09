SELECT
  ROUND(AVG(CASE WHEN (`math score` + `reading score` + `writing score`) / 3 < 60
        THEN 1.0 ELSE 0.0 END) * 100, 2) AS tasa_base_pct,
  COUNT(*) AS total_estudiantes,
  SUM(CASE WHEN (`math score` + `reading score` + `writing score`) / 3 < 60
      THEN 1 ELSE 0 END) AS en_riesgo
FROM `taller-498022.students.performance`;