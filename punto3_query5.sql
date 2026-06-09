SELECT
  `parental level of education`,
  ROUND(AVG(CASE WHEN gender = 'male' THEN `math score` END) -
        AVG(CASE WHEN gender = 'female' THEN `math score` END), 2) AS brecha_math,
  ROUND(AVG(CASE WHEN gender = 'male' THEN `reading score` END) -
        AVG(CASE WHEN gender = 'female' THEN `reading score` END), 2) AS brecha_reading,
  ROUND(AVG(CASE WHEN gender = 'male' THEN `writing score` END) -
        AVG(CASE WHEN gender = 'female' THEN `writing score` END), 2) AS brecha_writing
FROM `taller-498022.students.performance`
GROUP BY `parental level of education`
ORDER BY `parental level of education`;