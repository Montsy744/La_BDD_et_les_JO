---
title: SAé 2.04 – Analyse Statistique sur les JO d’Hiver 2006
subtitle: Groupe B
author: Hugo STRASEELE, Antoine USAL
date: 2025
---

# 1 - Les 20 athlètes ayant le plus de participations aux Jeux Olympiques

## Requête SQL utilisée :

```SQL
    SELECT a.name, COUNT(DISTINCT p.id_game) AS nb_participations
    FROM athlete a
    JOIN performance p ON a.id = p.id_athlete
    GROUP BY a.name
    ORDER BY nb_participations DESC
    LIMIT 20;
```

## Résultat :

## Commentaire :


# 2 - Étude sur les Jeux Olympiques d’Hiver de 2006

## a. Tableau statistique des participants
### Requête SQL utilisée :

```SQL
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
WHERE g.season = 'Summer' AND g.year = 2012
GROUP BY n.region
ORDER BY nb_sportifs DESC
LIMIT 10;  -- Ou plus si vous voulez plus de pays
```

### Résultat :


### Commentaire :

## b. Âge moyen des médaillés vs participants
### Requête SQL utilisée :

```SQL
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


### Commentaire :

## c. Poids moyen des médaillés et participants (H/F)

### Requête SQL utilisée :

```SQL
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


### Commentaire :


# 3 - La place des femmes dans les JO

## a. Sur la période 1992 à 2016, faire la liste des 15 pays qui ont gagné le plus de médailles cumulées sur cette période (jeux d’été et hiver confondus)

```SQL

```

### Résultat :


### Commentaire :

## b. Choisir 5 pays parmi ces 15 et, pour chacun d’eux, représenter l’évolution :

### i. Du nombre de participants
#### Requête SQL utilisée :
```SQL

```

#### Résultat :


#### Commentaire :

### ii. Du nombre de médaillés

#### Requête SQL utilisée :
```SQL

```

#### Résultat :


#### Commentaire :

### iii. Du nombre de femmes participantes

#### Requête SQL utilisée :
```SQL

```

#### Résultat :


#### Commentaire :

### iv. De la proportion de femmes participantes (en comparaison de la proportion d’hommes)

#### Requête SQL utilisée :
```SQL

```

#### Résultat :


#### Commentaire :

### v. De la proportion de médaillées parmi les femmes

#### Requête SQL utilisée :
```SQL

```

#### Résultat :


#### Commentaire :

### vi. De la proportion de femmes parmi les médaillés

#### Requête SQL utilisée :
```SQL

```

#### Résultat :


#### Commentaire :
