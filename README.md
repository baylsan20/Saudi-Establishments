# Saudi-Establishments
# A data analysis and database modeling project using Saudi establishments data for Q2 2024.

The project combines Python-based data preparation and analysis with a MySQL data warehouse model. It explores establishments across business activity, geographical office, establishment size, and legal entity.
Project objectives
- Prepare and inspect the establishments dataset using Python and Pandas.
- Analyze establishments across four business dimensions.
- Store the prepared data in MySQL.
- Organize the database using a fact table and dimension tables (Star Schema).
- Validate dimension relationships and query the model using SQL JOINs.
- Compare Python analysis results with MySQL query results.
# Tools and technologies
- Python
- Pandas
- Matplotlib
- MySQL
- MySQL Workbench
- Google Colab
# Dataset
- Subject: Saudi establishments
- Reporting period: Q2 2024
- Data source: Dataset supplied for this project.
- The project uses the fields available in the supplied dataset; no additional source or coverage is assumed.
Database design
Database: establishments_dw
Tables
Table	Role
stg_establishments	Staging table for prepared source records
fact_establishments	Central fact table containing establishment counts and dimension keys
dim_activity	Business activity attributes
dim_legal_entity	Legal entity categories
dim_office	Geographical office attributes
dim_size	Establishment size bands and sort order
# The fact table connects to the four dimension tables through foreign keys:
- fact_establishments.activity_id → dim_activity.activity_id
- fact_establishments.legal_entity_id → dim_legal_entity.legal_entity_id
- fact_establishments.office_id → dim_office.office_id
- fact_establishments.size_id → dim_size.size_id
# The staging table is kept separate from the Star Schema.
# Analysis areas
1. Business Activity Analysis — distribution of establishments by activity section.
2. Geographical Analysis — distribution by office.
3. Establishment Size Analysis — distribution across size bands.
4. Legal Entity Analysis — distribution by legal entity type.
The Python analysis results were compared with the corresponding MySQL analysis results and matched during project validation.
# Repository structure
A suggested structure for the published repository:
saudi-establishments-data-analysis/
├── README.md
├── Establishments_Analysis.sql
├── requirements.txt
├── Establishments_Analysis.ipynb
├── data/
│   └── (add the cleaned dataset only if you have permission to share it)
├── images/
│   └── (add your screenshots and analysis charts)
└── database/
    └── Saudi_Establishments_DW.mwb
# How to use
1. Open Establishments_Analysis.ipynb in Google Colab or Jupyter Notebook.
2. Place the cleaned dataset in the location expected by the notebook and update the file path if needed.
3. Run the notebook cells in order.
4. Create or select the MySQL database establishments_dw.
5. Review and run the relevant statements in Establishments_Analysis.sql.
6. Open the .mwb model file with MySQL Workbench to inspect the database diagram.
Note: The SQL file contains table definitions, relationship checks, JOIN validation, and analysis queries. Review it against your existing database before running any CREATE statements. It does not insert your original dataset records.

# Validation
The project includes:
- Foreign key relationship checks between the fact and dimension tables.
- A JOIN query across the fact table and all four dimensions.
- Comparison of Python and MySQL aggregation results for the four analysis areas.
Author
Add your name and any portfolio or LinkedIn links here.
