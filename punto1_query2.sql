SELECT
  `test preparation course`,
  ROUND(AVG((`math score` + `reading score` + `writing score`) / 3), 2) AS promedio_general
FROM `taller-498022.students.performance`
GROUP BY `test preparation course`;