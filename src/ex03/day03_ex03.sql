SELECT pizzeria_name FROM (
    SELECT pz.name AS pizzeria_name
    FROM person_visits pv
    JOIN person per ON per.id = pv.person_id
    JOIN pizzeria pz ON pz.id = pv.pizzeria_id
    WHERE per.gender = 'female'
    EXCEPT ALL
    SELECT pz.name AS pizzeria_name
    FROM person_visits pv
    JOIN person per ON per.id = pv.person_id
    JOIN pizzeria pz ON pz.id = pv.pizzeria_id
    WHERE per.gender = 'male'

    UNION ALL

    SELECT pz.name AS pizzeria_name
    FROM person_visits pv
    JOIN person per ON per.id = pv.person_id
    JOIN pizzeria pz ON pz.id = pv.pizzeria_id
    WHERE per.gender = 'male'
    EXCEPT ALL
    SELECT pz.name AS pizzeria_name
    FROM person_visits pv
    JOIN person per ON per.id = pv.person_id
    JOIN pizzeria pz ON pz.id = pv.pizzeria_id
    WHERE per.gender = 'female'
) combined
ORDER BY pizzeria_name;
