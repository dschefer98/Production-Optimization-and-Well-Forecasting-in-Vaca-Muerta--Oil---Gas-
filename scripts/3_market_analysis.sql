-- Analysis of the market share by company
SELECT empresa, COUNT(*) as total_registros
FROM produccion_pozos_vaca_muerta 
GROUP BY empresa 
ORDER BY total_registros DESC;

