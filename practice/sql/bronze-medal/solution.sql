SELECT DISTINCT amount 
FROM 
  (
    SELECT amount,
    DENSE_RANK() OVER (ORDER BY amount DESC) AS tier
    FROM cloud_costs
   ) AS ranked
WHERE tier <= 3
ORDER BY amount DESC
