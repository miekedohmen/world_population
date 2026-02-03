import sqlalchemy as SA
import pandas as pd

engine = SA.create_engine("mysql+pymysql://root:@localhost:3306/word_population?charset=utf8mb4")

sql = "SELECT * FROM population_records;"
df = pd.read_sql(sql, engine)

print(df.head())