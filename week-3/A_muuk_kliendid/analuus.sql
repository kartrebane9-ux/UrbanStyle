
-- UrbanStyle | Nädal 3
-- A-roll: Müük ja kliendid
-- Koostaja: Kärt
-- Teema: SQL INNER JOIN
-- Tabelid: sales, customers
--
-- Korduvad müügikirjed jäetakse arvutustest välja:
-- iga sale_id kohta arvestatakse ühte kirjet.
-- Päringud ei muuda andmebaasi.


-- A01: Müügitehingute ühendamine klientidega

WITH sales_unique AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY sale_id
            ORDER BY id
        ) AS rn
    FROM sales
)
SELECT
    s.sale_id,
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city,
    s.total_price
FROM sales_unique s
INNER JOIN customers c
    ON s.customer_id = c.customer_id
WHERE s.rn = 1
LIMIT 10;


-- A02: TOP 10 klienti ostusumma järgi

WITH sales_unique AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY sale_id
            ORDER BY id
        ) AS rn
    FROM sales
)
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city,
    COUNT(*) AS ostude_arv,
    ROUND(SUM(s.total_price)::numeric, 2)
        AS ostud_kokku
FROM sales_unique s
INNER JOIN customers c
    ON s.customer_id = c.customer_id
WHERE s.rn = 1
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city
ORDER BY ostud_kokku DESC
LIMIT 10;


-- A03: Müük klientide elukohalinnade järgi

WITH sales_unique AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY sale_id
            ORDER BY id
        ) AS rn
    FROM sales
)
SELECT
    c.city AS linn,
    COUNT(*) AS ostude_arv,
    COUNT(DISTINCT c.customer_id)
        AS ostnud_kliente,
    ROUND(SUM(s.total_price)::numeric, 2)
        AS muuk_kokku
FROM sales_unique s
INNER JOIN customers c
    ON s.customer_id = c.customer_id
WHERE s.rn = 1
GROUP BY c.city
ORDER BY muuk_kokku DESC;


-- A04: Müük lojaalsustasemete järgi

WITH sales_unique AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY sale_id
            ORDER BY id
        ) AS rn
    FROM sales
)
SELECT
    COALESCE(
        NULLIF(TRIM(c.loyalty_tier), ''),
        'Puudub'
    ) AS lojaalsustase,
    COUNT(*) AS ostude_arv,
    COUNT(DISTINCT c.customer_id)
        AS ostnud_kliente,
    ROUND(SUM(s.total_price)::numeric, 2)
        AS muuk_kokku
FROM sales_unique s
INNER JOIN customers c
    ON s.customer_id = c.customer_id
WHERE s.rn = 1
GROUP BY
    COALESCE(
        NULLIF(TRIM(c.loyalty_tier), ''),
        'Puudub'
    )
ORDER BY muuk_kokku DESC;



-- ==========================================
-- A05: Keskmisest rohkem kulutavad kliendid
-- Edasijõudnute lisaülesanne (Subquery)
-- ==========================================

WITH sales_unique AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY sale_id
            ORDER BY id
        ) AS rn
    FROM sales
),

kliendi_ostud AS (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        c.city,
        COUNT(*) AS ostude_arv,
        SUM(s.total_price)::numeric AS ostud_kokku
    FROM sales_unique s
    INNER JOIN customers c
        ON s.customer_id = c.customer_id
    WHERE s.rn = 1
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name,
        c.city
)

SELECT
    customer_id,
    first_name,
    last_name,
    city,
    ostude_arv,
    ROUND(ostud_kokku, 2) AS ostud_kokku
FROM kliendi_ostud
WHERE ostud_kokku > (
    SELECT AVG(ostud_kokku)
    FROM kliendi_ostud
)
ORDER BY ostud_kokku DESC;


-- ==========================================
-- A05.2: Keskmisest rohkem kulutavate
-- klientide arv ja osakaal
-- ==========================================

WITH sales_unique AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY sale_id
            ORDER BY id
        ) AS rn
    FROM sales
),

kliendi_ostud AS (
    SELECT
        c.customer_id,
        SUM(s.total_price)::numeric AS ostud_kokku
    FROM sales_unique s
    INNER JOIN customers c
        ON s.customer_id = c.customer_id
    WHERE s.rn = 1
    GROUP BY c.customer_id
)

SELECT
    COUNT(*) AS ostnud_kliente,

    ROUND(AVG(ostud_kokku), 2)
        AS keskmine_kulutus,

    COUNT(*) FILTER (
        WHERE ostud_kokku > (
            SELECT AVG(ostud_kokku)
            FROM kliendi_ostud
        )
    ) AS ule_keskmise_kliente,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE ostud_kokku > (
                SELECT AVG(ostud_kokku)
                FROM kliendi_ostud
            )
        ) / NULLIF(COUNT(*), 0), 2
    ) AS osakaal_protsent

FROM kliendi_ostud;
