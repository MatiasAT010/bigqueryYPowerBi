SELECT
  `parental level of education`,
  ROUND(AVG(CASE WHEN `test preparation course` = 'completed'
        THEN (`math score` + `reading score` + `writing score`) / 3 END), 2) AS promedio_completed,
  ROUND(AVG(CASE WHEN `test preparation course` = 'none'
        THEN (`math score` + `reading score` + `writing score`) / 3 END), 2) AS promedio_none,
  ROUND(
    AVG(CASE WHEN `test preparation course` = 'completed'
        THEN (`math score` + `reading score` + `writing score`) / 3 END) -
    AVG(CASE WHEN `test preparation course` = 'none'
        THEN (`math score` + `reading score` + `writing score`) / 3 END)
  , 2) AS diferencia
FROM `taller-498022.students.performance`
GROUP BY `parental level of education`
ORDER BY diferencia ASC;