# Saudi-Establishments

A data analysis and database modeling project using Saudi establishments data for Q2 2024.

The project combines Python-based data preparation and analysis with a MySQL data warehouse model. It explores establishments across business activity, geographical office, establishment size, and legal entity.

## Problem Statement

Understanding the distribution of Saudi establishments across business activities, geographical offices, establishment sizes, and legal entity types requires structured data that supports reliable analysis.

This project addresses this by preparing the dataset, designing a structured database model, and analyzing establishment distributions using SQL and Python.

## Technologies & Skills

- Python
- Pandas
- Matplotlib
- Data Cleaning
- Exploratory Data Analysis (EDA)
- Data Visualization
- SQL
- Database Design
- Star Schema
- Fact and Dimension Tables
- SQL Joins
- Data Validation

## Dataset

- **Subject:** Saudi establishments
- **Reporting Period:** Q2 2024
- **Data Source:** General Organization for Social Insurance (GOSI) – Open Data Platform.

## Database Tables

| Table | Role |
|---|---|
| `stg_establishments` | Staging table for prepared source records |
| `fact_establishments` | Central fact table containing establishment counts and dimension keys |
| `dim_activity` | Business activity attributes |
| `dim_legal_entity` | Legal entity categories |
| `dim_office` | Geographical office attributes |
| `dim_size` | Establishment size bands and sort order |

## Database Schema

The fact table connects to the four dimension tables through foreign keys:

- `fact_establishments.activity_id` → `dim_activity.activity_id`
- `fact_establishments.legal_entity_id` → `dim_legal_entity.legal_entity_id`
- `fact_establishments.office_id` → `dim_office.office_id`
- `fact_establishments.size_id` → `dim_size.size_id`

The staging table is kept separate from the Star Schema.

## Analysis Areas

1. **Business Activity Analysis** — distribution of establishments by activity section.
2. **Geographical Analysis** — distribution by office.
3. **Establishment Size Analysis** — distribution across size bands.
4. **Legal Entity Analysis** — distribution by legal entity type.

## Key Insights

The analysis focuses on identifying:

- **Business Activity:** Which business activity sections account for the largest number of establishments.
- **Geographical Distribution:** Which regional offices have the highest establishment counts.
- **Establishment Size:** How establishments are distributed across different size categories.
- **Legal Entity:** Which legal entity types are most common.

## Validation

The project includes:

- Foreign key relationship checks between the fact and dimension tables.
- A JOIN query across the fact table and all four dimensions.
- Comparison of Python and MySQL aggregation results for the four analysis areas.

The Python analysis results were compared with the corresponding MySQL analysis results and matched during project validation.

## Conclusion

The project transformed the Saudi establishments dataset into an organized analytical database using a Star Schema model.

By combining Python-based analysis with SQL queries, the project demonstrates how structured data modeling and analysis can support a clearer understanding of establishment distributions across multiple business dimensions.

## Repository Structure

```text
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
```

## Author

# Baylsan Hassan Almehdawi
