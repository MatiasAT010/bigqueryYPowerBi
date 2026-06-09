SELECT
  `test preparation course`,
  ROUND(PERCENTILE_CONT((`math score` + `reading score` + `writing score`) / 3, 0.10)
    OVER (PARTITION BY `test preparation course`), 2) AS p10,
  ROUND(PERCENTILE_CONT((`math score` + `reading score` + `writing score`) / 3, 0.25)
    OVER (PARTITION BY `test preparation course`), 2) AS p25,
  ROUND(PERCENTILE_CONT((`math score` + `reading score` + `writing score`) / 3, 0.50)
    OVER (PARTITION BY `test preparation course`), 2) AS p50,
  ROUND(PERCENTILE_CONT((`math score` + `reading score` + `writing score`) / 3, 0.75)
    OVER (PARTITION BY `test preparation course`), 2) AS p75,
  ROUND(PERCENTILE_CONT((`math score` + `reading score` + `writing score`) / 3, 0.90)
    OVER (PARTITION BY `test preparation course`), 2) AS p90,
  ROUND(STDDEV((`math score` + `reading score` + `writing score`) / 3)
    OVER (PARTITION BY `test preparation course`), 2) AS desviacion
FROM `taller-498022.students.performance`
QUALIFY ROW_NUMBER() OVER (PARTITION BY `test preparation course` ORDER BY 1) = 1;