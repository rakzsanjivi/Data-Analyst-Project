#top 10 customers by spend

SELECT c.first_name, c.last_name, SUM(i.total) AS total_spent
FROM customer c
JOIN invoice i ON c.customer_id = i.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 10;

#Revenue by country
SELECT YEAR(invoice_date) AS year, 
       SUM(total) AS revenue
FROM invoice
GROUP BY year
ORDER BY year;

#revenue by yearr 
SELECT billing_country, 
       SUM(total) AS revenue
FROM invoice
GROUP BY billing_country
ORDER BY revenue DESC
LIMIT 10;

#top5 artist
SELECT ar.name AS artist, 
       SUM(il.unit_price * il.quantity) AS revenue
FROM invoice_line il
JOIN track t ON il.track_id = t.track_id
JOIN album al ON t.album_id = al.album_id
JOIN artist ar ON al.artist_id = ar.artist_id
GROUP BY ar.artist_id
ORDER BY revenue DESC
LIMIT 5;

#genre Revenue
SELECT g.name AS genre, 
       SUM(il.unit_price * il.quantity) AS revenue
FROM invoice_line il
JOIN track t ON il.track_id = t.track_id
JOIN genre g ON t.genre_id = g.genre_id
GROUP BY g.genre_id
ORDER BY revenue DESC;

#employee performance
SELECT e.first_name, e.last_name,
       COUNT(DISTINCT c.customer_id) AS customers,
       SUM(i.total) AS revenue
FROM employee e
JOIN customer c ON e.employee_id = c.support_rep_id
JOIN invoice i ON c.customer_id = i.customer_id
GROUP BY e.employee_id
ORDER BY revenue DESC;

#best selling tracks
SELECT t.name AS track, 
       SUM(il.quantity) AS times_purchased
FROM invoice_line il
JOIN track t ON il.track_id = t.track_id
GROUP BY t.track_id
ORDER BY times_purchased DESC
LIMIT 10;

#monthly revenue trend
SELECT YEAR(invoice_date) AS year,
       MONTH(invoice_date) AS month,
       SUM(total) AS revenue
FROM invoice
GROUP BY year, month
ORDER BY year, month;