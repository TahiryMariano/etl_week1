# Mini ETL - Superstore Sales (Semaine 1)
Pipeline ETL simple : chargement CSV -> nettoyage Pandas -> insertion PostgreSQL + requêtes SQL avancées.

## Stack technique
- Python 3 / Pandas
- PostgreSQL / SQLAlchemy
- SQL : CTE, Window Functions, DATE_TRUNC

## Pipeline
1. Chargement du CSV (9994 lignes, 21 colonnes)
2. Nettoyage : suppression doublons, renommage colonnes, conversion dates
3. Insertion dans PostgreSQL (table `sales`)
4. Requêtes analytique : CA par catégorie, top produits, évolution mensuelle

## Requêtes SQL
- CTE : chiffre d'affaires par catégorie
- Window Function RANK() : top clients par région
- CTE + RANK() : top 3 produits par catégorie
- DATE_TRUNC : évolution mensuelle des ventes