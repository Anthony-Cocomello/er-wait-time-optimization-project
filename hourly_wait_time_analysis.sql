SELECT
  EXTRACT(HOUR FROM Combined_Admission_Timestamp) AS admission_hour,
  ROUND(AVG(`Patient Waittime`), 1) AS avg_wait_minutes,
  COUNT(*) AS total_patients
FROM
  `norse-antenna-495118-q8.ed_raw_data.patient_flow_clean`
GROUP BY
  admission_hour
ORDER BY
  avg_wait_minutes DESC;
