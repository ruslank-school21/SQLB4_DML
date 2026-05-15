(
    SELECT pz.name AS pizzeria_name
    FROM person_order po
    JOIN person per ON per.id = po.person_id
    JOIN menu m ON m.id = po.menu_id
    JOIN pizzeria pz ON pz.id = m.pizzeria_id
    WHERE per.gender = 'female'
    EXCEPT
    SELECT pz.name AS pizzeria_name
    FROM person_order po
    JOIN person per ON per.id = po.person_id
    JOIN menu m ON m.id = po.menu_id
    JOIN pizzeria pz ON pz.id = m.pizzeria_id
    WHERE per.gender = 'male'
)
UNION
(
    SELECT pz.name AS pizzeria_name
    FROM person_order po
    JOIN person per ON per.id = po.person_id
    JOIN menu m ON m.id = po.menu_id
    JOIN pizzeria pz ON pz.id = m.pizzeria_id
    WHERE per.gender = 'male'
    EXCEPT
    SELECT pz.name AS pizzeria_name
    FROM person_order po
    JOIN person per ON per.id = po.person_id
    JOIN menu m ON m.id = po.menu_id
    JOIN pizzeria pz ON pz.id = m.pizzeria_id
    WHERE per.gender = 'female'
)
ORDER BY pizzeria_name;
