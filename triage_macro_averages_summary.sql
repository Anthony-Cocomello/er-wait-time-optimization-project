WITH numbered_flow AS (
  SELECT
    `Patient Waittime`,
    ROW_NUMBER() OVER(ORDER BY Combined_Admission_Timestamp ASC) AS generated_seq_id
  FROM
    `norse-antenna-495118-q8.ed_raw_data.patient_flow_clean` 
)
SELECT
  er.TriageLevel,
  ROUND(AVG(nf.`Patient Waittime`), 1) AS avg_wait_minutes,
  COUNT(*) AS total_patients
FROM
  numbered_flow AS nf
JOIN
  `norse-antenna-495118-q8.ed_raw_data.er_data_clean` AS er
  ON nf.generated_seq_id = er.CaseID
GROUP BY
  er.TriageLevel
ORDER BY
  er.TriageLevel ASC;
