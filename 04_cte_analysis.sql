-- CTE analysis: Top 5 customers by country and city
WITH CTE_top_10_countries AS (
    SELECT D.country
    FROM customer A
    INNER JOIN address B ON A.address_id = B.address_id
    INNER JOIN city C ON B.city_id = C.city_id
    INNER JOIN country D ON C.country_id = D.country_id
    GROUP BY D.country
    ORDER BY COUNT(customer_id) DESC
    LIMIT 10
),
CTE_top_city AS (
    SELECT C.city
    FROM customer A
    INNER JOIN address B ON A.address_id = B.address_id
    INNER JOIN city C ON B.city_id = C.city_id
    INNER JOIN country D ON C.country_id = D.country_id
    WHERE D.country IN (SELECT country FROM CTE_top_10_countries)
    GROUP BY D.country, C.city
    ORDER BY COUNT(customer_id) DESC
    LIMIT 10
),
CTE_top_customer AS (
    SELECT A.customer_id, A.first_name, A.last_name, C.city, D.country, SUM(E.amount) AS total_amount_paid
    FROM customer A
    INNER JOIN address B ON A.address_id = B.address_id
    INNER JOIN city C ON B.city_id = C.city_id
    INNER JOIN country D ON C.country_id = D.country_id
    INNER JOIN payment E ON A.customer_id = E.customer_id
    WHERE C.city IN (SELECT city FROM CTE_top_city)
    GROUP BY A.customer_id, A.first_name, A.last_name, C.city, D.country
    ORDER BY SUM(E.amount) DESC
    LIMIT 5
)
SELECT D.country,
       COUNT(DISTINCT A.customer_id) AS total_customer_count_per_country,
       COUNT(DISTINCT CTE_top_customer.customer_id) AS top_5_customers_count_per_country
FROM country D
INNER JOIN city C ON D.country_id = C.country_id
INNER JOIN address B ON C.city_id = B.city_id
INNER JOIN customer A ON B.address_id = A.address_id
LEFT JOIN CTE_top_customer ON D.country = CTE_top_customer.country
GROUP BY D.country
ORDER BY total_customer_count_per_country DESC
LIMIT 5;
