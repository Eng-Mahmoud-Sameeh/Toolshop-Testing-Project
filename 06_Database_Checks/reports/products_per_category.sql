-- Report: number of products and average price per category (sold items only, rentals excluded)
SELECT parent.name                    AS main_category,
       c.name                         AS category,
       COUNT(p.id)                    AS products,
       ROUND(AVG(p.price), 2)         AS avg_price,
       SUM(CASE WHEN p.in_stock = 0 THEN 1 ELSE 0 END) AS out_of_stock
FROM categories c
JOIN categories parent ON parent.id = c.parent_id
LEFT JOIN products p ON p.category_id = c.id AND p.is_rental = 0
GROUP BY c.id
ORDER BY parent.name, c.name;
