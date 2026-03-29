-- WEEK 1 : SQL avancé sur superstore_db

-- 1. CTE : chiffre d'affaires par catégorie
WITH ca_par_categorie AS (
    SELECT
        category,
        ROUND(SUM(sales)::numeric,2) AS total_sales,
        COUNT(order_id) AS nb_commandes
    FROM sales
    GROUP BY category
)

SELECT * FROM ca_par_categorie ORDER BY total_sales DESC; 

-- 2 WINDOW FUNCTION : Rang des ventes par région
SELECT
    region,
    customer_name,
	ROUND(SUM(sales)::numeric,2)AS total_sales,
	RANK() OVER(PARTITION BY region ORDER BY SUM(sales) DESC) AS rang
FROM sales
GROUP BY region, customer_name
ORDER BY region, rang
LIMIT 20;

-- 3. CTE + WINDOW FUNCTION : Top 3 produits par catégorie
WITH ranked_products AS (
    SELECT
        category,
        product_name,
        ROUND(SUM(sales)::numeric,2) AS total_sales,
        RANK() OVER (PARTITION BY category ORDER BY SUM(sales) DESC) AS product_rank
    FROM sales
    GROUP BY category, product_name
)

SELECT * FROM ranked_products
WHERE product_rank <= 3
ORDER BY category, product_rank;

-- 4. Evolution mensuelle des ventes
SELECT
    DATE_TRUNC('month', order_date) AS month,
    ROUND(SUM(sales)::numeric,2) AS total_sales
FROM sales
GROUP BY month
ORDER BY month;