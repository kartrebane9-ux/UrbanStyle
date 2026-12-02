

    
  
-- UrbanStyle | Nädal 4 | B-roll: kliendigruppide analüüs
-- PostgreSQL / Supabase
-- Iga sale_id kohta arvestatakse väikseima id-ga kirjet.
-- INNER JOIN: analüüs hõlmab kliendiga seotud müügikirjeid.
-- Tellimuste arv tähendab siin deduplitseeritud müügikirjete arvu.
-- VIP > 2000 EUR; Regular > 1000 ja <= 2000 EUR; Uus <= 1000 EUR.
-- Uus on kulupõhine segment, mitte registreerumisaja näitaja.
-- Negatiivseid summasid ei eemaldata; B05 kontrollib nende esinemist.
-- Eraldi perioodifiltrit ei rakendata.
-- Kõik päringud on ainult lugemiseks. Käivita soovi korral ükshaaval.

-- B00: Kliendisegmentide piiride määramine
WITH sales_unique AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY sale_id ORDER BY id) AS rn
    FROM sales
),
kliendi_kokkuvote AS (
    SELECT c.customer_id, COUNT(s.sale_id) AS tellimuste_arv,
           SUM(s.total_price) AS kogukaive
    FROM customers c
    INNER JOIN sales_unique s ON c.customer_id = s.customer_id
    WHERE s.rn = 1
    GROUP BY c.customer_id
)
SELECT COUNT(*) AS ostnud_kliente,
       ROUND(MIN(kogukaive), 2) AS minimaalne,
       ROUND(AVG(kogukaive), 2) AS keskmine,
       ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY kogukaive)::numeric, 2) AS mediaan,
       ROUND(PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY kogukaive)::numeric, 2) AS p75,
       ROUND(PERCENTILE_CONT(0.9) WITHIN GROUP (ORDER BY kogukaive)::numeric, 2) AS p90,
       ROUND(MAX(kogukaive), 2) AS maksimaalne,
       ROUND(SUM(kogukaive), 2) AS kogukaive
FROM kliendi_kokkuvote;


-- B01: Klientide segmenteerimine (CTE + CASE)
WITH sales_unique AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY sale_id ORDER BY id) AS rn
    FROM sales
),
kliendi_kokkuvote AS (
    SELECT c.customer_id,
           c.first_name || ' ' || c.last_name AS nimi,
           c.city,
           COUNT(s.sale_id) AS tellimuste_arv,
           SUM(s.total_price) AS kogukaive
    FROM customers c
    INNER JOIN sales_unique s ON c.customer_id = s.customer_id
    WHERE s.rn = 1
    GROUP BY c.customer_id, c.first_name, c.last_name, c.city
)
SELECT customer_id, nimi, city, tellimuste_arv,
       ROUND(kogukaive, 2) AS kogukaive,
       CASE
        WHEN kogukaive > 2000 THEN 'VIP'
        WHEN kogukaive > 1000 THEN 'Regular'
        ELSE 'Uus'
    END AS segment
FROM kliendi_kokkuvote
ORDER BY kogukaive DESC;


-- B02: TOP 10 klienti vähemalt kahe müügikirjega (HAVING)
WITH sales_unique AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY sale_id ORDER BY id) AS rn
    FROM sales
)
SELECT c.customer_id, c.first_name || ' ' || c.last_name AS nimi, c.city,
       COUNT(s.sale_id) AS tellimuste_arv,
       ROUND(SUM(s.total_price), 2) AS kogukaive,
       ROUND(AVG(s.total_price), 2) AS keskmine_tellimus
    FROM customers c
    INNER JOIN sales_unique s ON c.customer_id = s.customer_id
    WHERE s.rn = 1
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
HAVING COUNT(s.sale_id) >= 2
ORDER BY kogukaive DESC
LIMIT 10;


-- B03: Segmentide koondstatistika
WITH sales_unique AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY sale_id ORDER BY id) AS rn
    FROM sales
),
kliendi_kokkuvote AS (
    SELECT c.customer_id, COUNT(s.sale_id) AS tellimuste_arv,
           SUM(s.total_price) AS kogukaive
    FROM customers c
    INNER JOIN sales_unique s ON c.customer_id = s.customer_id
    WHERE s.rn = 1
    GROUP BY c.customer_id
),
segmendid AS (
    SELECT *, CASE
        WHEN kogukaive > 2000 THEN 'VIP'

