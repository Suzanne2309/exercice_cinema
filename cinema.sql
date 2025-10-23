exercice 1 : "Informations d’un film (id_film) : titre, année, durée (au format HH:MM) et 
réalisateur "

SELECT m.id_movie, m.title, m.realease_date, p.first_name, p.last_name, DATE_FORMAT(SEC_TO_TIME(m.duration * 60), '%H:%i') AS film_duration
FROM movie m
INNER JOIN director d ON m.id_director = d.id_director
INNER JOIN person p ON d.id_person = p.id_person

exercice 2 : "Liste des films dont la durée excède 2h15 classés par durée (du + long au + court)"

SELECT m.title, DATE_FORMAT(SEC_TO_TIME(m.duration * 60), '%H:%i') AS film_duration
FROM movie m
WHERE m.duration > 135
ORDER BY m.duration DESC

exercice 3 : "Liste des films d’un réalisateur (en précisant l’année de sortie)"

SELECT m.title, m.realease_date
FROM movie m
WHERE m.id_director = 3

exercice 4 : "Nombre de films par genre (classés dans l’ordre décroissant)"

SELECT f.category_name, COUNT(a.id_movie) AS movie_nb
FROM associated a
INNER JOIN film_genre f ON a.id_filmGenre = f.id_filmGenre
GROUP BY f.category_name
HAVING COUNT(a.id_movie)
ORDER BY movie_nb DESC

exercie 5 : "Nombre de films par réalisateur (classés dans l’ordre décroissant)"

SELECT p.first_name, p.last_name, COUNT(m.id_movie) AS movie_nb
FROM movie m
INNER JOIN director d ON m.id_director = d.id_director
INNER JOIN person p ON d.id_person = p.id_person
GROUP BY p.first_name, p.last_name
HAVING COUNT(m.id_movie)
ORDER BY movie_nb DESC

exercice 6 : "Casting d’un film en particulier (id_film) : nom, prénom des acteurs + sexe"

SELECT p.first_name, p.last_name, p.sexe
FROM casting c
INNER JOIN actor a ON c.id_actor=a.id_actor
INNER JOIN person p ON a.id_person=p.id_person
WHERE c.id_movie = 3

exercice 7 : "Films tournés par un acteur en particulier (id_acteur) avec leur rôle et l’année de 
sortie (du film le plus récent au plus ancien)"

SELECT p.first_name, p.last_name, m.title, r.`character`, m.realease_date
FROM casting c
INNER JOIN actor a ON c.id_actor = a.id_actor
INNER JOIN person p ON a.id_person = p.id_person
INNER JOIN movie m ON c.id_movie = m.id_movie
INNER JOIN role r ON c.id_role = r.id_role
WHERE c.id_actor = 1
ORDER BY m.realease_date DESC

exercice 8 : "Liste des personnes qui sont à la fois acteurs et réalisateurs"

SELECT p.first_name, p.last_name
FROM person p
INNER JOIN actor a ON p.id_person = a.id_person
INNER JOIN director d ON p.id_person = d.id_person
WHERE a.id_person = d.id_person

exercice 9 : "Liste des films qui ont moins de 5 ans (classés du plus récent au plus ancien)"

SELECT m.title
FROM movie m
WHERE CAST(m.realease_date AS UNSIGNED)
BETWEEN 2020 AND 2025
ORDER BY m.realease_date DESC

exercice 10 : "Nombre d’hommes et de femmes parmi les acteurs"

SELECT
   SUM(CASE WHEN p.sexe = 1 THEN 1 ELSE 0 END) AS Femme,
   SUM(CASE WHEN p.sexe = 0 THEN 1 ELSE 0 END) AS Homme
FROM actor a
INNER JOIN person p ON a.id_person = p.id_person

exercice 11 : "Liste des acteurs ayant plus de 50 ans (âge révolu et non révolu)"

SELECT p.first_name, p.last_name, FLOOR(DATEDIFF(CAST(NOW() AS DATE), p.birthday) / 365.25) AS age
FROM person p
INNER JOIN actor a ON p.id_person = a.id_person
WHERE FLOOR(DATEDIFF(CURDATE(), p.birthday) / 365.25) >= 50
ORDER BY age DESC

exercice 12 : "Acteurs ayant joué dans 3 films ou plus"

FROM casting c
INNER JOIN movie m ON c.id_movie = m.id_movie
INNER JOIN actor a ON c.id_actor = a.id_actor
INNER JOIN person p ON a.id_person = p.id_person
GROUP BY p.first_name, p.last_name
HAVING nbmovies >= 3