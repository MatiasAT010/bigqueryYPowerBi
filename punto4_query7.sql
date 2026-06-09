SELECT
  `parental level of education`,
  ROUND(AVG(CASE WHEN lunch = 'standard'
        THEN (`math score` + `reading score` + `writing score`) / 3 END) -
        AVG(CASE WHEN lunch = 'free/reduced'
        THEN (`math score` + `reading score` + `writing score`) / 3 END), 2) AS ventaja_lunch
FROM `taller-498022.students.performance`
GROUP BY `parental level of education`
ORDER BY ventaja_lunch DESC;