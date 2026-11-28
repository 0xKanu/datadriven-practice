SELECT svc_name, min_uptime
FROM (
      SELECT 
        svc_name,
        MIN(uptime) as min_uptime,
        DENSE_RANK () OVER(ORDER BY MIN(uptime) ASC) AS level
      FROM svc_health
      GROUP BY 1
) AS ranked_svc
WHERE level <= 10
