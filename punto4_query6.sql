SELECT
  lunch,
  `parental level of education`,
  ROUND(AVG(`math score`), 2) AS prom_math,
  ROUND(AVG(`reading score`), 2) AS prom_reading,
  ROUND(AVG(`writing score`), 2) AS prom_writing,
  ROUND(AVG((`math score` + `reading score` + `writing score`) / 3), 2) AS prom_general
FROM `taller-498022.students.performance`
GROUP BY lunch, `parental level of education`
ORDER BY `parental level of education`, lunch;