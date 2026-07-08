SELECT
  StaffOnDuty,
  ROUND(AVG(WaitTime_Mins), 2) AS avg_wait_time,
  COUNT(*) AS total_patients
FROM
  `norse-antenna-495118-q8.ed_raw_data.er_data_clean`
GROUP BY
  StaffOnDuty
ORDER BY
  StaffOnDuty;
