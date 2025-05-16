---
title: SAé 2.04 – Analyse Statistique sur les JO d’Hiver 2006
subtitle: Groupe B
author: Hugo STRASEELE, Antoine USAL
date: 2025
---

#  - Les 20 athlètes ayant le plus de participations aux Jeux Olympiques

## Requête SQL utilisée :
``` SQL
SELECT a.name, COUNT(DISTINCT p.id_game) AS nb_participations
FROM athlete a
JOIN performance p ON a.id = p.id_athlete
GROUP BY a.name
ORDER BY nb_participations DESC
LIMIT 20;
```

## Résultat :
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
|  categorie   | age_moyen |
| :--------------- | -----:|
| Médaillés    |     26.06|
| Participants |     25.97|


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
|sex |  categorie   | poids_moyen |
| :--------------- | -----:|-----:|
| F   | Participants |       62.08|
| M   | Médaillés    |       82.32|
| F   | Médaillés    |       64.37|
| M   | Participants |       78.95|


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
| region  | year | nb_participants |
| :--------------- | -----:|-----:|
| China   | 1992 |             314|
| China   | 1994 |              24|
| China   | 1996 |             317|
| China   | 1998 |              57|
| China   | 2000 |             302|
| China   | 2002 |              68|
| China   | 2004 |             415|
| China   | 2006 |              74|
| China   | 2008 |             633|
| China   | 2010 |              87|
| China   | 2012 |             416|
| China   | 2014 |              63|
| China   | 2016 |             429|
| France  | 1992 |             448|
| France  | 1994 |              98|
| France  | 1996 |             299|
| France  | 1998 |             106|
| France  | 2000 |             336|
| France  | 2002 |             114|
| France  | 2004 |             308|
| France  | 2006 |              82|
| France  | 2008 |             309|
| France  | 2010 |             104|
| France  | 2012 |             324|
| France  | 2014 |             107|
| France  | 2016 |             392|
| Germany | 1992 |             574|
| Germany | 1994 |             112|
| Germany | 1996 |             466|
| Germany | 1998 |             125|
| Germany | 2000 |             422|
| Germany | 2002 |             157|
| Germany | 2004 |             441|
| Germany | 2006 |             155|
| Germany | 2008 |             420|
| Germany | 2010 |             149|
| Germany | 2012 |             383|
| Germany | 2014 |             151|
| Germany | 2016 |             418|
| Russia  | 1992 |             604|
| Russia  | 1994 |             113|
| Russia  | 1996 |             390|
| Russia  | 1998 |             122|
| Russia  | 2000 |             435|
| Russia  | 2002 |             151|
| Russia  | 2004 |             446|
| Russia  | 2006 |             174|
| Russia  | 2008 |             454|
| Russia  | 2010 |             175|
| Russia  | 2012 |             429|
| Russia  | 2014 |             213|
| Russia  | 2016 |             284|
| USA     | 1992 |             693|
| USA     | 1994 |             148|
| USA     | 1996 |             648|
| USA     | 1998 |             186|
| USA     | 2000 |             586|
| USA     | 2002 |             202|
| USA     | 2004 |             533|
| USA     | 2006 |             204|
| USA     | 2008 |             588|
| USA     | 2010 |             212|
| USA     | 2012 |             530|
| USA     | 2014 |             222|
| USA     | 2016 |             555|

#### Commentaire :
Nous pouvons ainsi voir grâce au résultat de la requête et les courbes les variations du nombre de participation, cela s'applique aux questions d'après mais les hauts et les bas représentent les JO d'hiver et d'été, il y a beaucoup moins de participant en hiver qu'en été.

METTRE COURBE1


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
| region  | year | nb_médailes |
| :--------------- | -----:|-----:|
| China   | 1992 |         534 |
| China   | 1994 |          43 |
| China   | 1996 |         470 |
| China   | 1998 |          88 |
| China   | 2000 |         460 |
| China   | 2002 |         113 |
| China   | 2004 |         560 |
| China   | 2006 |         149 |
| China   | 2008 |         777 |
| China   | 2010 |         130 |
| China   | 2012 |         534 |
| China   | 2014 |         110 |
| China   | 2016 |         546 |
| France  | 1992 |         670 |
| France  | 1994 |         169 |
| France  | 1996 |         453 |
| France  | 1998 |         159 |
| France  | 2000 |         470 |
| France  | 2002 |         176 |
| France  | 2004 |         461 |
| France  | 2006 |         159 |
| France  | 2008 |         448 |
| France  | 2010 |         196 |
| France  | 2012 |         426 |
| France  | 2014 |         201 |
| France  | 2016 |         512 |
| Germany | 1992 |         846 |
| Germany | 1994 |         184 |
| Germany | 1996 |         626 |
| Germany | 1998 |         217 |
| Germany | 2000 |         567 |
| Germany | 2002 |         259 |
| Germany | 2004 |         592 |
| Germany | 2006 |         263 |
| Germany | 2008 |         558 |
| Germany | 2010 |         259 |
| Germany | 2012 |         510 |
| Germany | 2014 |         271 |
| Germany | 2016 |         536 |
| Russia  | 1992 |         864 |
| Russia  | 1994 |         208 |
| Russia  | 1996 |         552 |
| Russia  | 1998 |         197 |
| Russia  | 2000 |         602 |
| Russia  | 2002 |         240 |
| Russia  | 2004 |         593 |
| Russia  | 2006 |         283 |
| Russia  | 2008 |         600 |
| Russia  | 2010 |         279 |
| Russia  | 2012 |         549 |
| Russia  | 2014 |         353 |
| Russia  | 2016 |         406 |
| USA     | 1992 |         968 |
| USA     | 1994 |         237 |
| USA     | 1996 |         839 |
| USA     | 1998 |         284 |
| USA     | 2000 |         764 |
| USA     | 2002 |         313 |
| USA     | 2004 |         726 |
| USA     | 2006 |         325 |
| USA     | 2008 |         763 |
| USA     | 2010 |         341 |
| USA     | 2012 |         689 |
| USA     | 2014 |         367 |
| USA     | 2016 |         719 |

#### Commentaire :
Ici on des résultats très similaires au tableau précédent, ce qui semble assez logique, plus on a de participant plus on a des chances de décrocher la victoire pour le pays.

METTRE COURBE2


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
|  pays   | year | nb_femmes |
| :--------------- | -----:|-----:|
| China   | 1992 |       157 |
| China   | 1994 |        17 |
| China   | 1996 |       192 |
| China   | 1998 |        42 |
| China   | 2000 |       192 |
| China   | 2002 |        47 |
| China   | 2004 |       265 |
| China   | 2006 |        39 |
| China   | 2008 |       306 |
| China   | 2010 |        57 |
| China   | 2012 |       235 |
| China   | 2014 |        36 |
| China   | 2016 |       263 |
| France  | 1992 |       128 |
| France  | 1994 |        30 |
| France  | 1996 |       102 |
| France  | 1998 |        31 |
| France  | 2000 |       125 |
| France  | 2002 |        27 |
| France  | 2004 |       113 |
| France  | 2006 |        32 |
| France  | 2008 |       121 |
| France  | 2010 |        37 |
| France  | 2012 |       142 |
| France  | 2014 |        39 |
| France  | 2016 |       167 |
| Germany | 1992 |       199 |
| Germany | 1994 |        33 |
| Germany | 1996 |       187 |
| Germany | 1998 |        47 |
| Germany | 2000 |       181 |
| Germany | 2002 |        69 |
| Germany | 2004 |       191 |
| Germany | 2006 |        61 |
| Germany | 2008 |       183 |
| Germany | 2010 |        56 |
| Germany | 2012 |       171 |
| Germany | 2014 |        75 |
| Germany | 2016 |       194 |
| Russia  | 1992 |       208 |
| Russia  | 1994 |        38 |
| Russia  | 1996 |       158 |
| Russia  | 1998 |        43 |
| Russia  | 2000 |       194 |
| Russia  | 2002 |        66 |
| Russia  | 2004 |       202 |
| Russia  | 2006 |        74 |
| Russia  | 2008 |       223 |
| Russia  | 2010 |        81 |
| Russia  | 2012 |       226 |
| Russia  | 2014 |        88 |
| Russia  | 2016 |       142 |
| USA     | 1992 |       240 |
| USA     | 1994 |        52 |
| USA     | 1996 |       273 |
| USA     | 1998 |        81 |
| USA     | 2000 |       253 |
| USA     | 2002 |        87 |
| USA     | 2004 |       254 |
| USA     | 2006 |        87 |
| USA     | 2008 |       282 |
| USA     | 2010 |        92 |
| USA     | 2012 |       268 |
| USA     | 2014 |       100 |
| USA     | 2016 |       291 |

#### Commentaire :
Les 5 courbes tirés du tableau nus permet de dire que le nombre de femme aux JO augmente de plus en plus au fil du temps.

METTRE COURBE3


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
| pays   | year | proportion_femmes |
| :--------------- | -----:|-----:|
| China   | 1992 |             50.00 |
| China   | 1994 |             72.09 |
| China   | 1996 |             57.45 |
| China   | 1998 |             69.32 |
| China   | 2000 |             59.57 |
| China   | 2002 |             69.03 |
| China   | 2004 |             60.71 |
| China   | 2006 |             56.38 |
| China   | 2008 |             48.78 |
| China   | 2010 |             66.15 |
| China   | 2012 |             55.43 |
| China   | 2014 |             60.00 |
| China   | 2016 |             59.52 |
| France  | 1992 |             33.73 |
| France  | 1994 |             37.28 |
| France  | 1996 |             37.53 |
| France  | 1998 |             33.96 |
| France  | 2000 |             37.02 |
| France  | 2002 |             27.84 |
| France  | 2004 |             37.96 |
| France  | 2006 |             43.40 |
| France  | 2008 |             40.63 |
| France  | 2010 |             36.22 |
| France  | 2012 |             42.96 |
| France  | 2014 |             36.82 |
| France  | 2016 |             42.38 |
| Germany | 1992 |             37.94 |
| Germany | 1994 |             33.70 |
| Germany | 1996 |             39.14 |
| Germany | 1998 |             44.24 |
| Germany | 2000 |             41.98 |
| Germany | 2002 |             46.72 |
| Germany | 2004 |             41.05 |
| Germany | 2006 |             44.11 |
| Germany | 2008 |             43.91 |
| Germany | 2010 |             40.54 |
| Germany | 2012 |             45.29 |
| Germany | 2014 |             46.49 |
| Germany | 2016 |             45.90 |
| Russia  | 1992 |             37.73 |
| Russia  | 1994 |             40.38 |
| Russia  | 1996 |             42.21 |
| Russia  | 1998 |             38.07 |
| Russia  | 2000 |             44.68 |
| Russia  | 2002 |             42.50 |
| Russia  | 2004 |             44.69 |
| Russia  | 2006 |             39.22 |
| Russia  | 2008 |             47.50 |
| Russia  | 2010 |             45.16 |
| Russia  | 2012 |             51.55 |
| Russia  | 2014 |             43.06 |
| Russia  | 2016 |             50.00 |
| USA     | 1992 |             37.91 |
| USA     | 1994 |             37.55 |
| USA     | 1996 |             43.03 |
| USA     | 1998 |             44.37 |
| USA     | 2000 |             44.50 |
| USA     | 2002 |             43.13 |
| USA     | 2004 |             46.83 |
| USA     | 2006 |             42.46 |
| USA     | 2008 |             47.97 |
| USA     | 2010 |             42.52 |
| USA     | 2012 |             49.78 |
| USA     | 2014 |             43.05 |
| USA     | 2016 |             51.32 |

#### Commentaire :
Cette fois c'est pas les USA qui domine les autres, c'est la Chine qui a le plus de femme qui participent aux JO. Ce qui est assez interessant, seulement la Chine a plus de femme que d'homme, contrairement aux autres pays. On note tout de ême que les courbes sont croissantes.

METTRE COURBE4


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
| pays   | year | proportion_medaillees_femmes |
| :--------------- | -----:|-----:|
| China   | 1992 |                        31.85 |
| China   | 1994 |                        17.65 |
| China   | 1996 |                        36.46 |
| China   | 1998 |                        14.29 |
| China   | 2000 |                        18.75 |
| China   | 2002 |                        10.64 |
| China   | 2004 |                        22.26 |
| China   | 2006 |                        17.95 |
| China   | 2008 |                        36.60 |
| China   | 2010 |                        22.81 |
| China   | 2012 |                        26.38 |
| China   | 2014 |                        13.89 |
| China   | 2016 |                        25.86 |
| France  | 1992 |                        10.16 |
| France  | 1994 |                        13.33 |
| France  | 1996 |                        14.71 |
| France  | 1998 |                         9.68 |
| France  | 2000 |                         9.60 |
| France  | 2002 |                        22.22 |
| France  | 2004 |                        15.93 |
| France  | 2006 |                        15.63 |
| France  | 2008 |                         8.26 |
| France  | 2010 |                        16.22 |
| France  | 2012 |                        20.42 |
| France  | 2014 |                         7.69 |
| France  | 2016 |                        16.77 |
| Germany | 1992 |                        41.21 |
| Germany | 1994 |                        33.33 |
| Germany | 1996 |                        19.25 |
| Germany | 1998 |                        34.04 |
| Germany | 2000 |                        29.28 |
| Germany | 2002 |                        28.99 |
| Germany | 2004 |                        35.60 |
| Germany | 2006 |                        32.79 |
| Germany | 2008 |                        21.86 |
| Germany | 2010 |                        37.50 |
| Germany | 2012 |                        14.04 |
| Germany | 2014 |                        16.00 |
| Germany | 2016 |                        32.47 |
| Russia  | 1992 |                        46.15 |
| Russia  | 1994 |                        42.11 |
| Russia  | 1996 |                        17.72 |
| Russia  | 1998 |                        30.23 |
| Russia  | 2000 |                        40.72 |
| Russia  | 2002 |                        12.12 |
| Russia  | 2004 |                        40.59 |
| Russia  | 2006 |                        24.32 |
| Russia  | 2008 |                        34.53 |
| Russia  | 2010 |                         9.88 |
| Russia  | 2012 |                        27.88 |
| Russia  | 2014 |                        20.45 |
| Russia  | 2016 |                        52.11 |
| USA     | 1992 |                        37.08 |
| USA     | 1994 |                        17.31 |
| USA     | 1996 |                        39.19 |
| USA     | 1998 |                        32.10 |
| USA     | 2000 |                        43.48 |
| USA     | 2002 |                        34.48 |
| USA     | 2004 |                        49.21 |
| USA     | 2006 |                        33.33 |
| USA     | 2008 |                        47.16 |
| USA     | 2010 |                        38.04 |
| USA     | 2012 |                        50.00 |
| USA     | 2014 |                        38.00 |
| USA     | 2016 |                        40.21 |

#### Commentaire :
On ne reconnait pas de forme dans les courbes, chaque femme de chaque pays semble avoir les mêmes chances de décrocher une médailles pour son pays. On ne retrouve pas de pays dominant.

METTRE COURBE5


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
|  pays   | year | proportion_femmes_medaillees |
| :--------------- | -----:|-----:|
| China   | 1992 |                        71.43 |
| China   | 1994 |                       100.00 |
| China   | 1996 |                        73.68 |
| China   | 1998 |                        60.00 |
| China   | 2000 |                        56.25 |
| China   | 2002 |                        45.45 |
| China   | 2004 |                        65.56 |
| China   | 2006 |                        63.64 |
| China   | 2008 |                        71.34 |
| China   | 2010 |                        81.25 |
| China   | 2012 |                        59.62 |
| China   | 2014 |                        50.00 |
| China   | 2016 |                        68.00 |
| France  | 1992 |                        19.12 |
| France  | 1994 |                        40.00 |
| France  | 1996 |                        33.33 |
| France  | 1998 |                        20.00 |
| France  | 2000 |                        19.67 |
| France  | 2002 |                        42.86 |
| France  | 2004 |                        37.50 |
| France  | 2006 |                        38.46 |
| France  | 2008 |                        14.29 |
| France  | 2010 |                        54.55 |
| France  | 2012 |                        39.19 |
| France  | 2014 |                        18.75 |
| France  | 2016 |                        30.11 |
| Germany | 1992 |                        40.00 |
| Germany | 1994 |                        35.48 |
| Germany | 1996 |                        33.33 |
| Germany | 1998 |                        48.48 |
| Germany | 2000 |                        50.00 |
| Germany | 2002 |                        42.55 |
| Germany | 2004 |                        48.92 |
| Germany | 2006 |                        52.63 |
| Germany | 2008 |                        43.48 |
| Germany | 2010 |                        48.84 |
| Germany | 2012 |                        27.59 |
| Germany | 2014 |                        42.86 |
| Germany | 2016 |                        42.00 |
| Russia  | 1992 |                        40.85 |
| Russia  | 1994 |                        57.14 |
| Russia  | 1996 |                        28.87 |
| Russia  | 1998 |                        28.89 |
| Russia  | 2000 |                        47.02 |
| Russia  | 2002 |                        22.86 |
| Russia  | 2004 |                        46.33 |
| Russia  | 2006 |                        51.43 |
| Russia  | 2008 |                        57.46 |
| Russia  | 2010 |                        36.36 |
| Russia  | 2012 |                        48.84 |
| Russia  | 2014 |                        36.73 |
| Russia  | 2016 |                        71.84 |
| USA     | 1992 |                        45.18 |
| USA     | 1994 |                        60.00 |
| USA     | 1996 |                        47.14 |
| USA     | 1998 |                        78.79 |
| USA     | 2000 |                        51.64 |
| USA     | 2002 |                        37.50 |
| USA     | 2004 |                        58.41 |
| USA     | 2006 |                        63.04 |
| USA     | 2008 |                        50.57 |
| USA     | 2010 |                        41.67 |
| USA     | 2012 |                        66.67 |
| USA     | 2014 |                        63.33 |
| USA     | 2016 |                        55.45 |

#### Commentaire :
Encore une fois on voit bien que la proportion de femme parmis les médaillées est le plus élevé en Chine, les uatres pays sont plus loin derière même si on voit que les courbes sont croissantes.

METTRE COURBE6


