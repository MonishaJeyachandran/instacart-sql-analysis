-- Basic query: total amount paid per customer
SELECT 
    customer_id,
    first_name,
    last_name,
    SUM(amount) AS total_amount_paid
FROM payment
GROUP BY customer_id, first_name, last_name
ORDER BY total_amount_paid DESC
LIMIT 10;
