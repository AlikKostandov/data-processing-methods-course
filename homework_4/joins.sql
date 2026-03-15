-- 12
SELECT COUNT(DISTINCT first_name) AS unique_names
    FROM customer;

-- 13
SELECT amount,
       MIN(payment_date)::date AS payment_date,
       COUNT(*) AS payment_count,
       SUM(amount) AS total_amount
FROM payment
    GROUP BY amount
    ORDER BY payment_count DESC
    LIMIT 5;

-- 14
SELECT s.store_id,
       COUNT(i.inventory_id) AS inventory_cells
FROM store s
    JOIN inventory i ON s.store_id = i.store_id
    GROUP BY s.store_id
    ORDER BY s.store_id;

-- 15
SELECT s.store_id, a.address
    FROM store s
        JOIN address a ON s.address_id = a.address_id;

-- 16
SELECT CONCAT(first_name, ' ', last_name) AS full_name
    FROM customer
UNION
SELECT CONCAT(first_name, ' ', last_name)
    FROM staff;

-- 17
SELECT first_name
    FROM customer
EXCEPT
SELECT first_name
    FROM staff;

-- 18
SELECT customer_id,
       rental_date::date AS rental_date,
       staff_id
FROM rental WHERE rental_date >= '2005-06-01'
              AND rental_date < '2005-07-01';

-- 19
SELECT customer_id,
       ROUND(AVG(amount), 2) AS avg_transaction
FROM payment
    GROUP BY customer_id
    HAVING COUNT(*) >= 40;

-- 20
SELECT a.actor_id,
       CONCAT(a.first_name, ' ', a.last_name) AS full_name,
       COUNT(fa.film_id) AS film_count
FROM actor a
    JOIN film_actor fa ON a.actor_id = fa.actor_id
    GROUP BY a.actor_id, a.first_name, a.last_name
    ORDER BY film_count DESC
    LIMIT 1;

-- 21
SELECT DATE_TRUNC('month', r.rental_date) AS month,
       ROUND(SUM(p.amount)::numeric, 1) AS revenue
FROM rental r
    LEFT JOIN payment p ON r.rental_id = p.rental_id
    GROUP BY DATE_TRUNC('month', r.rental_date)
    ORDER BY month;

-- 22
SELECT c.name AS "Жанр",
       ROUND(AVG(p.amount), 2) AS "Средний платеж"
FROM category c
    JOIN film_category fc ON fc.category_id = c.category_id
    JOIN film f ON f.film_id = fc.film_id
    JOIN inventory i ON i.film_id = f.film_id
    JOIN rental r ON r.inventory_id = i.inventory_id
    JOIN payment p ON p.rental_id = r.rental_id
    GROUP BY c.category_id, c.name
    HAVING COUNT(DISTINCT f.film_id) > 60
    ORDER BY "Средний платеж" DESC;

-- 23
SELECT f.title AS "Фильм",
       COUNT(*) AS rentals_count
FROM film f
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    WHERE EXTRACT(ISODOW FROM r.rental_date) = 6
    GROUP BY f.title
    ORDER BY rentals_count DESC, f.title ASC
    LIMIT 5;