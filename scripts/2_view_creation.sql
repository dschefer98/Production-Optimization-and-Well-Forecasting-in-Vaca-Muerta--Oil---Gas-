-- creation of the view to calculate the monthly variation in production for each month compared to the previous month
WITH calculo_mes AS (
    SELECT 
        mes,
        SUM(prod_pet + prod_gas) AS mes_actual,
        LAG(SUM(prod_pet + prod_gas), 1) OVER (ORDER BY anio, mes) AS mes_anterior
    FROM produccion_pozos_vaca_muerta
    GROUP BY anio, mes
)

SELECT 
    mes,
    ((mes_anterior - mes_actual) / mes_anterior * 100) AS variacion
FROM calculo_mes;

-- creation of the view to analyze the production of oil in Vaca Muerta and its monthly decline
CREATE OR REPLACE VIEW vista_analisis_vaca_muerta AS
WITH calculo_previo AS (
    SELECT 
        idpozo,
        anio,
        mes,
        prod_pet,
        empresa,
        cuenca,
        provincia,
        LAG(prod_pet) OVER (PARTITION BY idpozo ORDER BY anio, mes) AS prod_pet_anterior
    FROM produccion_pozos_vaca_muerta
)
SELECT 
    idpozo,
    empresa,
    cuenca,
    provincia,
    anio,
    mes,
    prod_pet,
    ROUND(CAST((prod_pet_anterior - prod_pet) / NULLIF(prod_pet_anterior, 0) AS NUMERIC), 2) AS porcentaje_declive
FROM calculo_previo
WHERE prod_pet_anterior IS NOT NULL AND prod_pet < prod_pet_anterior;
