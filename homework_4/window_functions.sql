-- 24
SELECT p.amount,
       p.payment_date::date AS payment_date,
       TO_CHAR(p.payment_date, 'Day') AS day_of_week
FROM payment p
    ORDER BY p.payment_date;

-- 25
SELECT
    CASE
        WHEN f.length < 70 THEN 'Короткие'
        WHEN f.length >= 70 AND f.length < 130 THEN 'Средние'
        ELSE 'Длинные'
        END AS film_category,
    COUNT(DISTINCT f.film_id) AS films_count,
    COUNT(r.rental_id) AS rentals_count
FROM film f
    JOIN inventory i ON i.film_id = f.film_id
    JOIN rental r ON r.inventory_id = i.inventory_id
    GROUP BY
        CASE
            WHEN f.length < 70 THEN 'Короткие'
            WHEN f.length >= 70 AND f.length < 130 THEN 'Средние'
            ELSE 'Длинные'
            END
    ORDER BY film_category;

-- 26
CREATE TABLE weekly_revenue AS
    SELECT
        EXTRACT(YEAR FROM r.rental_date) AS r_year,
        EXTRACT(WEEK FROM r.rental_date) AS r_week,
        SUM(p.amount) AS revenue
    FROM rental r
             LEFT JOIN payment p ON p.rental_id = r.rental_id
    GROUP BY 1, 2
    ORDER BY 1, 2;

SELECT r_year, r_week, revenue,
       ROUND(SUM(revenue) OVER (ORDER BY r_year, r_week), 0)
           AS cumulative_revenue
FROM weekly_revenue
    ORDER BY r_year, r_week;

-- 27
SELECT r_year, r_week, revenue,
       ROUND(SUM(revenue) OVER
          (ORDER BY r_year, r_week), 0) AS cumulative_revenue,
       ROUND(AVG(revenue) OVER
          (ORDER BY r_year, r_week ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING), 0) AS moving_average
FROM weekly_revenue
    ORDER BY r_year, r_week;

-- 28
SELECT r_year, r_week, revenue,
       ROUND(SUM(revenue) OVER (ORDER BY r_year, r_week), 0)
           AS cumulative_revenue,
       ROUND(AVG(revenue) OVER (ORDER BY r_year, r_week ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING), 0)
           AS moving_average,
       ROUND(CASE
                 WHEN LAG(revenue) OVER (ORDER BY r_year, r_week) = 0 THEN 0
                 ELSE
                     (revenue - LAG(revenue) OVER (ORDER BY r_year, r_week))
                         / LAG(revenue) OVER (ORDER BY r_year, r_week) * 100
                 END, 2
       ) AS growth_percent
FROM weekly_revenue
    ORDER BY r_year, r_week;





