---
title: SAé 2.04 – Analyse Statistique sur les JO d’Hiver 2006
subtitle: Groupe B
author: Hugo STRASEELE, Antoine USAL
date: 2025
---
#  - Les 20 athlètes ayant le plus de participations aux Jeux Olympiques

### Requête SQL utilisée :
``` SQL
SELECT a.name, COUNT(DISTINCT p.id_game) AS nb_participations
FROM athlete a
JOIN performance p ON a.id = p.id_athlete
GROUP BY a.name
ORDER BY nb_participations DESC
LIMIT 20;
```
### Résultat :
GRAPHE 1

## Commentaire :
Cette requête nous permet d'avoir un tableau qui regroupe les 20 athlètes qui ont le plus de participations aux jeux Olympiques.

#  - Étude sur les Jeux Olympiques d’Hiver de 2006

## a. Tableau statistique des participants

### Requête SQL utilisée :
``` SQL
SELECT
n.region AS pays,
ROUND(AVG(p.age)::numeric, 2) AS moyenne_age,
COUNT(DISTINCT p.id_athlete) AS nb_sportifs,
MIN(p.age) AS age_min,
MAX(p.age) AS age_max
FROM performance p
JOIN athlete a ON p.id_athlete = a.id
JOIN game g ON p.id_game = g.id
JOIN noc n ON p.noc = n.noc
WHERE g.season = 'Winter' AND g.year = 2006
GROUP BY n.region
ORDER BY nb_sportifs DESC;
```
### Résultat :
GRAPHE 2

### Commentaire :
Cette requête nous permet d'avoir la totalité des pays qui ont participés aux Jeux Olympiques de 2006. On retoruve les données des 78 pays, tel que la moyenne d'âge, le nombre de sportif, l'âge minimum et l'âge maximum.

## b. Âge moyen des médaillés vs participants

### Requête SQL utilisée :
``` SQL
SELECT
'Participants' AS categorie,
ROUND(AVG(p.age)::numeric, 2) AS age_moyen
FROM performance p
JOIN game g ON p.id_game = g.id
WHERE g.season = 'Summer' AND g.year = 2012 AND p.age IS NOT NULL
UNION 
SELECT
'Médaillés' AS categorie,
ROUND(AVG(p.age)::numeric, 2) AS age_moyen
FROM performance p
JOIN game g ON p.id_game = g.id
WHERE g.season = 'Summer' AND g.year = 2012
AND p.medal IS NOT NULL AND p.medal <> 'NA'
AND p.age IS NOT NULL;
```
### Résultat :
Graphe 3

### Commentaire :
Cette fois, la requête nous donne la moyenne d'âge des médaillés et des participants.

## c. Poids moyen des médaillés et participants (H/F)

### Requête SQL utilisée :
``` SQL
SELECT
a.sex,
'Participants' AS categorie,
ROUND(AVG(p.weight)::numeric, 2) AS poids_moyen
FROM performance p
JOIN game g ON p.id_game = g.id
JOIN athlete a ON p.id_athlete = a.id
WHERE g.season = 'Summer' AND g.year = 2012
AND p.weight IS NOT NULL
GROUP BY a.sex
UNION
SELECT
a.sex,
'Médaillés' AS categorie,
ROUND(AVG(p.weight)::numeric, 2) AS poids_moyen
FROM performance p
JOIN game g ON p.id_game = g.id
JOIN athlete a ON p.id_athlete = a.id
WHERE g.season = 'Summer' AND g.year = 2012
AND p.weight IS NOT NULL
AND p.medal IS NOT NULL AND p.medal <> 'NA'
GROUP BY a.sex;
```
### Résultat :
Graphe 4

### Commentaire :
Grâce à cette requête nous avons des données sur la moyenne des hommes/femmes médaillés ou pas.

#  - La place des femmes dans les JO

## a. Sur la période 1992 à 2016, faire la liste des 15 pays qui ont gagné le plus de médailles cumulées sur cette période (jeux d’été et hiver confondus)

#### Requête SQL utilisée :
``` SQL
SELECT n.region, COUNT(*) AS nb_medailes
FROM performance p
JOIN game g ON p.id_game = g.id
JOIN noc n ON p.noc = n.noc
WHERE p.medal IS NOT NULL
AND g.year BETWEEN 1992 AND 2016
GROUP BY n.region
ORDER BY nb_medailes DESC
LIMIT 15;
```
### Résultat :
Graphe 5

### Commentaire :
Cete requête nous donne la liste des 15 pays qui ont gagnés le plus de médailles sur la periode 1993 et 2016.

## b. Choisir 5 pays parmi ces 15 et, pour chacun d’eux, représenter l’évolution :

### i. Du nombre de participants

#### Requête SQL utilisée :
``` SQL
SELECT n.region, g.year, COUNT(DISTINCT p.id_athlete) AS nb_participants
FROM performance p
JOIN game g ON p.id_game = g.id
JOIN noc n ON p.noc = n.noc
WHERE g.year BETWEEN 1992 AND 2016
AND n.region IN ('USA', 'China', 'Germany', 'Russia', 'France')
GROUP BY n.region, g.year
ORDER BY n.region, g.year;
```
#### Résultat :
Courbe 1

#### Commentaire :
Nous pouvons ainsi voir grâce au résultat de la requête et les courbes les variations du nombre de participation, cela s'applique aux questions d'après mais les hauts et les bas représentent les JO d'hiver et d'été, il y a beaucoup moins de participant en hiver qu'en été.

### ii. Du nombre de médaillés

#### Requête SQL utilisée :
``` SQL
SELECT n.region, g.year, COUNT(*) AS nb_médailes
FROM performance p
JOIN game g ON p.id_game = g.id
JOIN noc n ON p.noc = n.noc
WHERE g.year BETWEEN 1992 AND 2016
AND n.region IN ('USA', 'China', 'Germany', 'Russia', 'France')
GROUP BY n.region, g.year
ORDER BY n.region, g.year;
```
#### Résultat :
Courbe 2

#### Commentaire :
Ici on des résultats très similaires au tableau précédent, ce qui semble assez logique, plus on a de participant plus on a des chances de décrocher la victoire pour le pays.
 
### iii. Du nombre de femmes participantes

#### Requête SQL utilisée :
``` SQL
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
```
#### Résultat :
Courbe 3

#### Commentaire :
Les 5 courbes tirés du tableau nus permet de dire que le nombre de femme aux JO augmente de plus en plus au fil du temps.
 
### iv. De la proportion de femmes participantes (en comparaison de la proportion d’hommes)

#### Requête SQL utilisée :
``` SQL
SELECT 
n.region AS pays,
g.year,
ROUND(100.0 * SUM(CASE WHEN a.sex = 'F' THEN 1 ELSE 0 END) / COUNT(*), 2) AS proportion_femmes
FROM performance p
JOIN athlete a ON p.id_athlete = a.id
JOIN game g ON p.id_game = g.id
JOIN noc n ON p.noc = n.noc
WHERE n.region IN ('USA', 'China', 'Germany', 'Russia', 'France')
AND g.year BETWEEN 1992 AND 2016
GROUP BY n.region, g.year
ORDER BY n.region, g.year;
```
#### Résultat :
Courbe 4

#### Commentaire :
Cette fois c'est pas les USA qui domine les autres, c'est la Chine qui a le plus de femme qui participent aux JO. Ce qui est assez interessant, seulement la Chine a plus de femme que d'homme, contrairement aux autres pays. On note tout de ême que les courbes sont croissantes.
 
### v. De la proportion de médaillées parmi les femmes

#### Requête SQL utilisée :
``` SQL
SELECT 
n.region AS pays,
g.year,
ROUND(
100.0 *
COUNT(DISTINCT CASE WHEN p.medal IS NOT NULL AND p.medal <> 'NA' THEN p.id_athlete END)
/ NULLIF(COUNT(DISTINCT p.id_athlete), 0), 2
) AS proportion_medaillees_femmes
FROM performance p
JOIN athlete a ON p.id_athlete = a.id
JOIN game g ON p.id_game = g.id
JOIN noc n ON p.noc = n.noc
WHERE n.region IN ('USA', 'China', 'Germany', 'Russia', 'France')
AND a.sex = 'F'
AND g.year BETWEEN 1992 AND 2016
GROUP BY n.region, g.year
ORDER BY n.region, g.year;
```
#### Résultat :
Courbe 5

#### Commentaire :
On ne reconnait pas de forme dans les courbes, chaque femme de chaque pays semble avoir les mêmes chances de décrocher une médailles pour son pays. On ne retrouve pas de pays dominant.

### vi. De la proportion de femmes parmi les médaillés

#### Requête SQL utilisée :
``` SQL
SELECT 
n.region AS pays,
g.year,
ROUND(
100.0 * 
COUNT(DISTINCT CASE WHEN a.sex = 'F' THEN p.id_athlete END)
/ NULLIF(COUNT(DISTINCT p.id_athlete), 0), 2
) AS proportion_femmes_medaillees
FROM performance p
JOIN athlete a ON p.id_athlete = a.id
JOIN game g ON p.id_game = g.id
JOIN noc n ON p.noc = n.noc
WHERE n.region IN ('USA', 'China', 'Germany', 'Russia', 'France')
  AND p.medal IS NOT NULL AND p.medal <> 'NA'
  AND g.year BETWEEN 1992 AND 2016
GROUP BY n.region, g.year
ORDER BY n.region, g.year;
```
#### Résultat :
Courbe 6

#### Commentaire :
Encore une fois on voit bien que la proportion de femme parmis les médaillées est le plus élevé en Chine, les uatres pays sont plus loin derière même si on voit que les courbes sont croissantes.

