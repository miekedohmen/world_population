import pandas as pd
import sqlalchemy as SA
import argparse
import sys

parser = argparse.ArgumentParser()
parser.add_argument("-q", "queryfile", help="Het SQL bestand")
args = parser.parse_args()

engine = SA.create_engine("mysql+pymysql://root:@localhost/world_population?charset=utf8mb4")

df_csv = pd.read_csv("world_population.csv")
print("Preview van directe CSV import:")
print(df_csv.head())

if args.queryfile:
    with open(args.queryfile, "r") as f:
        sql = f.read()
    df_sql = pd.read_sql(sql, engine)
    print("\nData uit de database:")
    print(df_sql.head())