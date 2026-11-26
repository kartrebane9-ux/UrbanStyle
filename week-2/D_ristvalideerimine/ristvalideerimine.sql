
-- UrbanStyle | Nädal 2
-- D-roll: Ristvalideerimine
-- Koostaja: Kärt
-- Tabelid: sales, customers, products
-- Kõik päringud on ainult andmete kontrollimiseks.


-- D01: Olematutele klientidele viitavad müügikirjed
-- Tulemus: 0

SELECT COUNT(*) AS orb_klient
FROM sales
WHERE customer_id IS NOT NULL
  AND customer_id NOT IN (
    SELECT customer_id
    FROM customers
    WHERE customer_id IS NOT NULL
  );


-- D02: Olematutele toodetele viitavad müügikirjed
-- Tulemus: 0

SELECT COUNT(*) AS orb_toode
FROM sales
WHERE product_id IS NOT NULL
  AND product_id NOT IN (
    SELECT product_id
    FROM products
    WHERE product_id IS NOT NULL
  );


-- D03: Kliendid, kellel puuduvad müügikirjed
-- Tulemus: 462 klienti ehk 15,3% 3020 kliendist

SELECT COUNT(*) AS ostuta_kliente
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.customer_id = c.customer_id
);


-- D04: Tooted, millel puuduvad müügikirjed
-- Tulemus: 12 toodet 362-st ehk 3,3%

SELECT COUNT(*) AS muugita_tooted
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.product_id = p.product_id
);


-- D05: Müügikirjeteta toodete nimekiri
-- Tulemus: 12 toodet

SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.created_at
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.product_id = p.product_id
)
ORDER BY p.created_at DESC;


-- D07: Müügikirjeteta toodete seos korduvate tootenimedega
-- Tulemus: 12 rida
-- Kõigil 12 müügikirjeteta tootel on samanimeline
-- teine tootekirje, mille ID-ga on müügikirjed seotud.

SELECT
    p.product_id AS muugita_id,
    p.product_name,
    p2.product_id AS teine_id,
    COUNT(s2.sale_id) AS teise_id_muugikirjed
FROM products p
JOIN products p2
    ON LOWER(TRIM(p.product_name)) =
       LOWER(TRIM(p2.product_name))
    AND p.product_id <> p2.product_id
LEFT JOIN sales s2
    ON s2.product_id = p2.product_id
WHERE NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.product_id = p.product_id
)
GROUP BY
    p.product_id,
    p.product_name,
    p2.product_id
ORDER BY p.product_id;
