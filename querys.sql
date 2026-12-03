-- 1. Svi naslovi žanra "horor" koji su izašli 2025. godine
SELECT t.id, t.name, t.release_year
FROM titles t
JOIN title_genres tg ON tg.title_id = t.id
JOIN genres g ON g.id = tg.genre_id
WHERE g.name = 'horror'
AND t.release_year = 2025;

-- 2. Sve uloge (osoba, naslov, ime lika) za naslove tipa "film"
SELECT r.id,p.first_name, p.last_name, t.name, r.character_name
FROM roles r
JOIN people p ON r.person_id = p.id
JOIN titles t ON r.title_id = t.id
WHERE t.type = 'movie';

--3. Ispis svih naslova koji su izašli tijekom 2025. godine.
SELECT t.id, t.name ,t.release_year
FROM titles t
WHERE t.release_year=2025;

--4.  Ispis svih naslova s dobnom oznakom "18".
SELECT t.id,t.name,t.age_rating
FROM titles t
WHERE t.age_rating='18';

--5. Ispis svih epizoda koje traju više od 60 minuta.
SELECT e.id,t.name,s.season_number,e.name,e.episode_number,e.length_minutes
FROM episodes e
JOIN seasons s ON e.season_id=s.id
JOIN titles t ON t.id=s.title_id
WHERE e.length_minutes>60;

--6 Ispis svih naslova koji imaju najavu.
SELECT t.id, t.name, t.has_trailer
FROM titles t
WHERE t.has_trailer = true;

--7. Ispis svih osoba koje su rođene prije 1985. godine.
SELECT p.id,p.first_name,p.last_name,p.birth_date
FROM people p
WHERE p.birth_date<'1985-01-01';

--8. Ispis svih osoba koje su trenutno aktivne.
SELECT p.id,p.first_name,p.last_name,p.is_active
FROM people p
WHERE p.is_active = true;

--9.Ispis svih korisnika koji žive u Splitu.
SELECT u.id,u.first_name,u.last_name,u.city
FROM users u
WHERE u.city='Split';

--10. Ispis svih korisnika čiji email završava s "@gmail.com".
SELECT u.id,u.first_name,u.last_name,u.email
FROM users u
WHERE u.email LIKE '%@gmail.com';

--11. Ispis svih korisnika mlađih od 25 godina.
SELECT u.id,u.first_name,u.last_name,AGE(u.birth_date)
FROM users u
WHERE AGE(u.birth_date) < INTERVAL '25 years';

--12. Ispis svih planova pretplate skupljih od 12 €.
SELECT p.id,p.name,p.price
FROM plans p
WHERE p.price > 12;

--13. Ispis svih pretplata tipa "Premium".
SELECT s.id,s.user_id,p.name,s.start_date,s.end_date,s.status
FROM subscriptions s
JOIN plans p ON s.plan_id = p.id
WHERE p.name = 'Premium';

--14. Ispis svih pretplata koje su trenutno aktivne.
SELECT s.id,s.user_id,s.start_date,s.end_date,s.status
FROM subscriptions s
WHERE s.status = 'active';

--15. Ispis svih djelatnika koji imaju NDA obuku.
SELECT e.id,e.first_name,e.last_name,e.employee_role,e.nda_signed
FROM employees e
WHERE e.nda_signed = true;

--16. Ispis svih naslova iz određene zemlje, poredano po nazivu.
SELECT t.id,t.name,t.production_country
FROM titles t
WHERE t.production_country = 'Croatia'
ORDER BY t.name;

--17. Ispis naziva naslova i broja epizoda za svaki naslov.
SELECT t.id,t.name,COUNT(e.id) AS episode_count
FROM titles t
LEFT JOIN seasons s ON s.title_id = t.id
LEFT JOIN episodes e ON e.season_id = s.id
GROUP BY t.id,t.name;
