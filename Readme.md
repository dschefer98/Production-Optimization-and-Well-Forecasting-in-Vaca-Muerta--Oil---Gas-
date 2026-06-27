# 🛢️ Vaca Muerta Analytics: Well Production & Decline Rate Optimization

## Overview
Welcome to my analysis of the unconventional energy sector (Fracking) in Vaca Muerta, Argentina. This project focuses on evaluating the extraction efficiency of major oil and gas operators and defining data-driven strategies for infrastructure investment (CAPEX).

[The dataset](data_source/Link_source.txt) was sourced directly from the Open Data Portal of the Argentine Secretariat of Energy. It contains historical production data, well profiles, and geographical distribution of extraction operations.

Using an automated ETL pipeline with Python, advanced SQL modeling, and Power BI, I explored the data to uncover which companies are truly efficient at retaining well pressure and which basins drive the highest volume. The goal of this project is to provide a clear, business-oriented recommendation for CAPEX allocation in 2026.

## The Questions
In this project, I aimed to answer key strategic questions for an investment board:
1. What is the socio-economic landscape of the basin? Is it a competitive market or a monopoly?
2. Which operator possesses the highest efficiency (lowest natural decline rate) in their wells?
3. Based on volume and efficiency metrics, where exactly should the infrastructure CAPEX for the next 12 months be focused?

## Tools I Used
For this project, I engineered a complete, scalable data pipeline:
* **Python (Pandas & SQLAlchemy):** Used for memory-efficient extraction (`usecols`), data cleansing, handling nulls, and automated database ingestion.
* **SQL (PostgreSQL):** Used as the core analytical engine. I built Common Table Expressions (CTEs) and utilized Window Functions (`LAG`) to calculate month-over-month variations natively on the server.
* **Power BI:** Connected directly to SQL Views via DirectQuery/Import to build an interactive matrix leveraging preattentive attributes (Data Bars and Heatmaps).
* **Git & GitHub:** For version control and portfolio presentation.

## Data Preparation and Cleanup
To ensure the pipeline could handle massive datasets without causing Out-Of-Memory (OOM) errors, I used Python to filter the data before it reached the database.

1. **Memory Optimization:** Extracted only 9 essential columns out of 38 using `usecols`.
2. **Business Logic Filtering:** Isolated "NO CONVENCIONAL" (Fracking) resources and dropped inactive wells (Production = 0) to prevent mathematical errors downstream.
3. **Automated Loading:** Used SQLAlchemy to push the clean DataFrame directly into a PostgreSQL local server.

## Insights
Through SQL analysis and Power BI visualization, several critical business realities emerged:

* **Market Concentration:** The market operates as a quasi-monopoly. YPF S.A. controls over 50% of the active wells, creating a high barrier to entry for new competitors in terms of infrastructure.
* **Operational Efficiency (Decline Rate):** By isolating the natural depletion phase (filtering out the initial "ramp-up" spikes), the data reveals that mid-sized operators like Geopark are highly efficient, maintaining an average monthly decline of ~5.8%.
* **Geographical Dominance:** Despite a higher average decline rate (~23%), the Neuquén province completely dwarfs all other regions, producing nearly 5.9 million cubic meters, proving that volume scale outpaces marginal efficiency in other basins.

![Matriz de Produccion de Vaca Muerta](Images/matriz_produccion.png)

## Challenges I Faced
Real-world data is messy. During this project, I navigated several technical and analytical roadblocks:
* **The Ramp-Up Illusion:** Initially, calculating month-over-month differences resulted in massive negative decline rates (e.g., -9000%). I learned that wells start with low production and ramp up rapidly. I had to adjust my SQL logic (`WHERE prod_pet < prod_pet_anterior`) to isolate only the true decline phase.
* **Division by Zero:** Safely calculating percentage differences in SQL required implementing `NULLIF()` to prevent the server from crashing when encountering a well's first month of operation.
* **BI Aggregation Conflicts:** I encountered the double-multiplication trap when migrating pre-calculated percentages from SQL to Power BI, requiring strict formatting control to maintain mathematical integrity.

## Conclusion
This end-to-end analysis proves that while operators can optimize their completion strategies to achieve lower decline rates, the sheer scale of the Neuquén Basin makes it the undisputed core of Vaca Muerta. For any investment fund or operational board, 100% of the upcoming infrastructure CAPEX must be allocated to Neuquén to maximize ROI.