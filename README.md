# Food Prices & Health: Zambia vs Nigeria

How do food prices, inflation, income and agriculture relate to diet affordability and hunger? This project cleans and joins seven public indicator tables into a country-year panel, then compares Zambia and Nigeria (2017–2024) using an auditable, formula-driven Excel workbook, charts and a slide deck.

## Key findings
Diet cost rose faster in Nigeria (+70%, 2017–2024) than in Zambia (+46%), yet Zambia has the higher share who cannot afford a healthy diet (about 80% vs 76% on average) and much higher undernourishment (35% vs 17%).
Zambia is more dependent on agriculture for jobs (58% vs 37% of employment), while agriculture is about 3% of its GDP vs about 26% in Nigeria's.
Nigeria's food prices ran well ahead of CPI. Real-time food price inflation averaged 26% over 2017–2024 vs 18% for CPI, and in 2024 averaged 92% (peak month 112%) vs 33% for CPI. By November 2026 it had cooled to about 4%.
Across 58 countries, 10 points higher food inflation goes with diet cost growing about 1.3 points faster in the same year (95% CI 0.6 to 2.0). No short-run effect on affordability or undernourishment is detectable.
Diet cost and affordability move together within each country (r above 0.9), but with 7–8 trending observations this is descriptive, not causal.
Data

### Indicator	Source	Years
Cost of a healthy diet (PPP $/person/day)	FAO / World Bank via Our World in Data	2017–2024
Share who cannot afford a healthy diet	FAO / World Bank via OWID	2017–2024
Prevalence of undernourishment	FAO via OWID	2000–2024
Food price anomalies (IFPA)	FAO via OWID	2010–2025
Consumer price inflation	World Bank via OWID	1960–2025
Unemployment rate; employment by sector	ILO modelled via OWID	1991–2025
GDP per capita (current US$)	World Bank via FRED	2010–2025
Agriculture value added (% of GDP)	World Bank NV.AGR.TOTL.ZS (secondary republication; verify at data.worldbank.org)	2010–2025
Real-time food price inflation (monthly)	World Bank Real-Time Food Prices	2007–Nov 2026

### Repository contents

├── zambia_nigeria_food_prices_analysis.xlsx     # main deliverable
├── zambia_nigeria_food_prices_cleaning.xlsx     # earlier version, before GDP/agriculture/real-time prices
├── zimbabwe_south_africa_food_prices_cleaning.xlsx  # first country pair (limited diet data)
├── food_prices_health_data_model.xlsx           # all-country panel (data model + cleaning log)
├── csv/                                         # all-country tables: panel, long fact, dimensions, log
├── data/                                        # supplementary GDP and agriculture CSVs
└── scripts/
    ├── build_global_panel.py                    # cleans/joins all countries (pandas)
    └── build_zambia_nigeria_workbook.py         # builds the formula-driven Excel workbook


### Method
Clean. Entities are typed as country or aggregate from ISO codes. Rows without a code are dropped and logged. No duplicate country-year keys exist.
Join. All tables are joined on ISO3 code + year, never on country name (names differ across sources).
Model. A star-style model: country dimension, long indicator fact table, wide country-year panel, and a separate table for income-group and regional aggregates.
Transform. Year-on-year change, diet cost index (2017 = 100), 1-year lags, 3-year rolling averages, winsorised and asinh inflation, agriculture-dependence and affordability bands, food-price gap versus CPI.
Outliers. Flagged, never overwritten (for example inflation above 100%, |IFPA| above 5).
Missing data. Nothing is imputed. Diet series exist only for 2017–2024, so earlier years stay blank.
Check. Every raw-to-panel lookup is reconciled with formulas on the Checks sheet.
Reproducing

### Limitations
Only 8 annual observations per country for diet outcomes, so correlations are descriptive and not causal.
The real-time food price file covers Nigeria but not Zambia or South Africa; Zimbabwe has partial coverage (2019–2025).
Zimbabwe has diet data for 2017 only, which is why Zambia replaced it.
GDP per capita is in current US$; Nigeria's fall in 2023–24 mostly reflects naira depreciation. Use constant-price or PPP series for real income comparisons.
Zambia's agriculture share of GDP drops steeply from 2010; this may be a series break and should be verified.
Mental health and disease links in the accompanying presentation come from published reviews and are associations, not effects measured in these countries.
Sources and credit

Data from FAO, the World Bank, ILO and Our World in Data, plus FRED. Please follow each source's licence and cite them when reusing results.
