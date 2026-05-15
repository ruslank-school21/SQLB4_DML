SELECT pz.name AS pizzeria_name
FROM person_visits pv
JOIN person per ON per.id = pv.person_id
JOIN pizzeria pz ON pz.id = pv.pizzeria_id
WHERE per.name = 'Andrey'
EXCEPT
SELECT pz.name AS pizzeria_name
FROM person_order po
JOIN person per ON per.id = po.person_id
JOIN menu m ON m.id = po.menu_id
JOIN pizzeria pz ON pz.id = m.pizzeria_id
WHERE per.name = 'Andrey'
ORDER BY pizzeria_name;
