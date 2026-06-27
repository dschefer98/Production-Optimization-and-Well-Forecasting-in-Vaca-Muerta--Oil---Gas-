#import pandas and read the csv file with production data of wells in Vaca Muerta
import pandas as pd
from sqlalchemy import create_engine

necesary_columns=['idpozo', 'anio', 'mes', 'prod_pet', 'prod_gas', 'empresa', 'cuenca', 'provincia', 'tipo_de_recurso']
production_data = pd.read_csv('C:\\Users\\David\\Documents\\codigo\\Optimización de Producción y Proyección de Pozos en Vaca Muerta (Oil & Gas)\\produccin-de-pozos2026.csv', usecols=necesary_columns)

#remove rows with missing values in the oil and gas production columns, and select only "non-conventional" in the "tipo_de_recurso" column
production_data = production_data.dropna(subset=['prod_pet', 'prod_gas'])
production_data = production_data[production_data['tipo_de_recurso'] == 'NO CONVENCIONAL']

#delete the rows where oil and gas production is equal to zero, as they do not provide relevant information for the analysis
production_data = production_data[(production_data['prod_pet'] + production_data['prod_gas']) > 0]

#conect the database and load the cleaned data into a table called "produccion_pozos_vaca_muerta"
CONEXION = 'postgresql://postgres:12345@localhost:5432/pozos_vaca_muerta'
engine = create_engine(CONEXION)

production_data.to_sql(
    name='produccion_pozos_vaca_muerta',
    con=engine,
    if_exists='replace',
    index=False
)
print('al ready')
