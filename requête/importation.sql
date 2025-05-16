DROP TABLE IF EXISTS import CASCADE;
CREATE temp TABLE import (
id int,
name text,
sex char,
age int,
height int,
weight float,
team text,
noc text,
game text,
YEAR int,
season text,
city text,
sport text,
event text,
medal text
);


DROP TABLE IF EXISTS noc CASCADE;
CREATE TABLE noc(
noc text PRIMARY KEY,
region text ,
note text
);


\COPY import FROM 'athlete_events.csv' DELIMITER ',' header csv NULL AS 'NA';
\COPY noc FROM 'noc_regions.csv' DELIMITER ',' csv


Delete from import where year <1920;
Delete from import where event Like 'Art%';


Select count(*), medal from import group by medal;


Select count(distinct id) from import;


Drop TABLE if EXISTS performance CASCADE;
drop table if EXISTS game CASCADE;
Drop table if EXISTS event CASCADE;
drop table if EXISTS athlete CASCADE;


CREATE table athlete (id int PRIMARY key, name text, sex char);
CREATE TABLE event(id serial PRIMARY KEY, event text, sport text);
CREATE TABLE game (id serial PRIMARY KEY, game text, YEAR int, season text, city text) ;




DROP TABLE IF EXISTS performance CASCADE;
DROP TABLE IF EXISTS game CASCADE;
DROP TABLE IF EXISTS event CASCADE;
DROP TABLE IF EXISTS athlete CASCADE;


CREATE TABLE athlete (id int PRIMARY KEY, name text, sex char) ;
CREATE TABLE event(id serial PRIMARY KEY, event text, sport text);
CREATE TABLE game (id serial PRIMARY KEY, game text, YEAR int, season text, city text) ;


CREATE TABLE performance(
   id_athlete int REFERENCES athlete(id),
   id_event int REFERENCES event(id),
   id_game int REFERENCES game(id),
   noc text REFERENCES noc(noc),
   medal text, age int ,weight float ,height int,
   PRIMARY KEY(id_athlete, id_event, id_game, noc));


INSERT INTO athlete
   SELECT DISTINCT id,name,sex
   FROM import;


INSERT INTO event (event,sport)
   SELECT DISTINCT event, sport FROM import;


INSERT INTO game (game,YEAR,season,city)
   SELECT DISTINCT game,YEAR,season,city
   FROM import;


INSERT INTO performance
   SELECT p.id, e.id, G.id , n.noc , medal, age, weight, height
   FROM import p , noc n , event e, game G
   WHERE p.noc = n.noc
   AND p.event = e.event AND p.sport = e.sport
   AND G.game = p.game AND G.YEAR=p.YEAR AND G.season=p.season AND G.city=p.city;



SELECT 
n.region AS pays,
g.year,
COUNT(DISTINCT p.id_athlete) AS nb_femmes
FROM performance p
JOIN athlete a ON p.id_athlete = a.id
JOIN game g ON p.id_game = g.id
JOIN noc n ON p.noc = n.noc
WHERE n.region IN ('USA', 'China', 'Germany', 'Russia', 'France')
AND a.sex = 'F'
AND g.year BETWEEN 1992 AND 2016
GROUP BY n.region, g.year
ORDER BY n.region, g.year;