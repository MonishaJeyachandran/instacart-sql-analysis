-- Subquery: top cities in top countries
SELECT 
    A.customer_id,
    A.first_name,
    A.last_name,
    C.city,
    D.country,
    SUM(E.amount) AS total_amount_paid
FROM customer A
INNER JOIN address B ON A.address_id = B.address_id
INNER JOIN city C ON B.city_id = C.city_id
INNER JOIN country D ON
