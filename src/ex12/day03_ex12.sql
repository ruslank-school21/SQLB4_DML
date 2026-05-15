INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT
    (SELECT MAX(id) FROM person_order) + gs AS id,
    (SELECT id FROM person ORDER BY id OFFSET gs - 1 LIMIT 1) AS person_id,
    (SELECT id FROM menu WHERE pizza_name = 'greek pizza') AS menu_id,
    '2022-02-25' AS order_date
FROM generate_series(1, (SELECT COUNT(*)::int FROM person)) AS gs;
