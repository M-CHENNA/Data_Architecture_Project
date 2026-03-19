# Analyse des Offres d'Emploi LinkedIn avec Snowflake

## Objectif
Analyser les offres d’emploi LinkedIn à partir de données CSV et JSON en utilisant Snowflake et Streamlit.

## Architecture
S3 → Snowflake Stage → RAW → MART → Streamlit

## Étapes
1. Création base et stage
2. Chargement données (COPY INTO)
3. Transformation JSON + nettoyage
4. Création vues analytiques
5. Visualisation avec Streamlit

## Analyses
- Top 10 titres par industrie
- Top salaires
- Répartition taille entreprise
- Répartition secteur
- Répartition type emploi

## Difficultés
- jointure company_name vs name
- normalisation des salaires
- parsing JSON

## Outils
- Snowflake
- SQL
- Streamlit