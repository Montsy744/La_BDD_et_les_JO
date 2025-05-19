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
| Athlète  | Nombre de participation |
| :--------------- | -----:|
| Ian Millar                                      |                10|
| Hubert Raudaschl                                |                 9|
| Afanasijs Kuzmins                               |                 9|
| Durward Randolph Knowles                        |                 8|
| Aleksandr Vladimirovich Popov                   |                 8|
| Francisco Boza Dibos                            |                 8|
| Raimondo D'Inzeo                                |                 8|
| Nino Salukvadze (-Machavariani)                 |                 8|
| Piero D'Inzeo                                   |                 8|
| Lesley Allison Thompson-Willie                  |                 8|
| Paul Bert Elvstrm                               |                 8|
| Rajmond Debevec                                 |                 8|
| Josefa Idem-Guerrini                            |                 8|
| Joo Filipe Gaspar Rodrigues                     |                 7|
| John Michael Plumb                              |                 7|
| Andrew James Hoy                                |                 7|
| Jeannie Longo-Ciprelli                          |                 7|
| Jess ngel Garca Bragado                         |                 7|
| Jozeph Johannes Gerhardus Marinus "Jos" Lansink |                 7|
| Hiroshi Suzuki                                  |                 7|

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
 |        pays          | moyenne_age | nb_sportifs | age_min | age_max |
| :--------------- | -----:| -----:| -----:| -----:|
| USA                    |       25.82 |         204 |      16 |      44|
| Canada                 |       25.48 |         191 |      16 |      49|
| Italy                  |       26.73 |         179 |      15 |      46|
| Russia                 |       25.78 |         174 |      16 |      39|
| Germany                |       27.38 |         155 |      16 |      39|
| Switzerland            |       26.48 |         125 |      16 |      42|
| Japan                  |       26.52 |         110 |      17 |      41|
| Sweden                 |       26.79 |         106 |      16 |      39|
| Finland                |       26.61 |          90 |      16 |      39|
| Czech Republic         |       26.28 |          83 |      18 |      41|
| France                 |       26.28 |          82 |      17 |      38|
| China                  |       23.52 |          74 |      14 |      32|
| Austria                |       27.70 |          73 |      18 |      38|
| Norway                 |       28.19 |          67 |      17 |      43|
| Slovakia               |       25.52 |          58 |      16 |      38|
| Latvia                 |       26.38 |          57 |      18 |      39|
| Kazakhstan             |       25.04 |          55 |      16 |      37|
| Ukraine                |       25.61 |          52 |      17 |      36|
| Poland                 |       25.22 |          45 |      18 |      35|
| Australia              |       25.71 |          40 |      18 |      35|
| South Korea            |       21.56 |          40 |      15 |      32|
| UK                     |       26.85 |          39 |      20 |      40|
| Slovenia               |       25.07 |          36 |      19 |      35|
| Netherlands            |       25.87 |          33 |      19 |      37|
| Belarus                |       27.14 |          28 |      18 |      39|
| Estonia                |       25.63 |          26 |      16 |      35|
| Romania                |       24.57 |          25 |      18 |      33|
| Croatia                |       22.76 |          23 |      18 |      44|
| Bulgaria               |       26.18 |          21 |      16 |      32|
| Hungary                |       24.59 |          19 |      16 |      34|
| Spain                  |       24.50 |          16 |      16 |      36|
| New Zealand            |       29.33 |          15 |      16 |      50|
| Argentina              |       23.76 |           9 |      20 |      44|
| Brazil                 |       27.42 |           9 |      22 |      38|
| Chile                  |       23.27 |           9 |      15 |      29|
| Lithuania              |       22.71 |           7 |      20 |      35|
| Moldova                |       27.00 |           6 |      16 |      33|
| Turkey                 |       20.94 |           6 |      18 |      23|
| North Korea            |       20.86 |           6 |      16 |      27|
| Serbia                 |       27.00 |           6 |      16 |      38|
| Bosnia and Herzegovina |       21.11 |           6 |      19 |      26|
| Iceland                |       23.75 |           5 |      20 |      26|
| Liechtenstein          |       26.92 |           5 |      16 |      34|
| Israel                 |       25.83 |           5 |      18 |      31|
| Armenia                |       21.67 |           5 |      18 |      29|
| Greece                 |       26.50 |           5 |      15 |      31|
| Belgium                |       28.75 |           4 |      23 |      38|
| Denmark                |       28.75 |           4 |      19 |      42|
| India                  |       25.20 |           4 |      24 |      29|
| Ireland                |       25.80 |           4 |      20 |      38|
| Monaco                 |       22.40 |           4 |      17 |      32|
| Uzbekistan             |       22.75 |           4 |      20 |      25|
| Andorra                |       24.80 |           3 |      21 |      27|
| Macedonia              |       19.60 |           3 |      17 |      24|
| Georgia                |       19.00 |           3 |      16 |      26|
| South Africa           |       27.78 |           3 |      25 |      30|
| Lebanon                |       25.14 |           3 |      21 |      41|
| Mongolia               |       21.00 |           2 |      20 |      22|
| Iran                   |       35.00 |           2 |      33 |      39|
| Azerbaijan             |       27.50 |           2 |      25 |      30|
| Algeria                |       24.33 |           2 |      20 |      33|
| Cyprus                 |       28.00 |           1 |      28 |      28|
| Costa Rica             |       49.00 |           1 |      49 |      49|
| Bermuda                |       31.00 |           1 |      31 |      31|
| Taiwan                 |       20.00 |           1 |      20 |      20|
| Tajikistan             |       28.00 |           1 |      28 |      28|
| Thailand               |       47.00 |           1 |      47 |      47|
| Albania                |       19.00 |           1 |      19 |      19|
| Venezuela              |       52.00 |           1 |      52 |      52|
| Nepal                  |       36.00 |           1 |      36 |      36|
| Madagascar             |       19.00 |           1 |      19 |      19|
| Luxembourg             |       17.00 |           1 |      17 |      17|
| Portugal               |       32.00 |           1 |      32 |      32|
| Kyrgyzstan             |       26.00 |           1 |      26 |      26|
| San Marino             |       18.00 |           1 |      18 |      18|
| Senegal                |       24.00 |           1 |      24 |      24|
| Kenya                  |       34.00 |           1 |      34 |      34|
| Ethiopia               |       31.00 |           1 |      31 |      31|


### Commentaire :
Cette requête nous permet d'avoir la totalité des pays qui ont participés aux Jeux Olympiques de 2006. On retoruve les données des 78 pays, tel que la moyenne d'âge, le nombre de sportif, l'âge minimum et l'âge maximum. Ces données nous permet de voir que l'âge des les athlètes est la plupart du temps entre 20 et 30, on peut aussi voir qu'il y a des athlètes relativement jeune et très peu âgés.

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
|  categorie   | age_moyen |
| :--------------- | -----:|
| Médaillés    |     26.06|
| Participants |     25.97|

### Commentaire :
Cette fois, la requête nous donne la moyenne d'âge des médaillés et des participants. Comme dit précédement, ici encore la moyenne d'âge est envrion de 25.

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
|sex |  categorie   | poids_moyen |
| :--------------- | -----:|-----:|
| F   | Participants |       62.08|
| M   | Médaillés    |       82.32|
| F   | Médaillés    |       64.37|
| M   | Participants |       78.95|

### Commentaire :
Grâce à cette requête nous avons des données sur la moyenne des hommes/femmes médaillés ou pas. On voit très bien que les hommes sont plus lourd que les femmes à cause de leur constitution.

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
|   region    | nb_medailes |
| :--------------- | -----:|
| USA         |        2181|
| Russia      |        1427|
| Germany     |        1268|
| Australia   |         889|
| China       |         867|
| Canada      |         742|
| Italy       |         602|
| France      |         582|
| UK          |         564|
| Netherlands |         519|
| South Korea |         491|
| Japan       |         481|
| Norway      |         387|
| Spain       |         386|
| Sweden      |         364|

### Commentaire :
Cete requête nous donne la liste des 15 pays qui ont gagnés le plus de médailles sur la periode 1993 et 2016. On voit un très grand écart entre le premeiur et le 15, plus de 1800 médailles d'écart, et même entre le 1er et le 2ème il y a plus de 700 médailles d'écart ce qui nous montre très clairement la puissance des USA.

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

