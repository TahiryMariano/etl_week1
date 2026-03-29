import pandas as pd

# chargment du fichier csv
df = pd.read_csv('data/superstore.csv', encoding='latin-1')

# Vérification rapide
print(df.shape) # nombre de lignes et de colonnes
print(df.head()) # 5 premières lignes
print(df.dtypes) # Types de chaque colonne

# Vérifier les valeurs manquantes
print("\n Valeurs manquantes :")
print(df.isnull().sum())

# Supprimer les doublons
df = df.drop_duplicates()
print(f"\n Après suppression des doublons : {df.shape[0]} lignes")

# Renommer les colonnes (espaces -> underscores, tout en minuscules)
df.columns = df.columns.str.strip().str.lower().str.replace(' ', '_')
print("\n Colonnes après renommage :")
print(df.columns.tolist())

#convertir les dates en format datetime
df['order_date'] = pd.to_datetime(df['order_date'])
df['ship_date'] = pd.to_datetime(df['ship_date'])

# Vérification finale
print("\n Types après nettoyage :")
print(df.dtypes)


from sqlalchemy import create_engine

# Connexion à la base de données PostgreSQL
engine = create_engine('postgresql://postgres:root@localhost:5432/superstore_db')

# Insertion dans POSTGRESQL
df.to_sql(
    name="sales",
    con=engine,
    if_exists='replace',
    index=False
)

print('\n Données insérées dans PostgreSQL avec succès !')
print(f"  {df.shape[0]} lignes insérées dans la table 'sales'.")