-- Report: price statistics per brand (sold items only, rentals excluded)
SELECT b.name                  AS brand,
       COUNT(p.id)             AS products,
       ROUND(MIN(p.price), 2)  AS cheapest,
       ROUND(MAX(p.price), 2)  AS most_expensive,
       ROUND(AVG(p.price), 2)  AS avg_price
FROM brands b
LEFT JOIN products p ON p.brand_id = b.id AND p.is_rental = 0
GROUP BY b.id
ORDER BY products DESC;
