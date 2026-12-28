# SQL Problem Solving — Learning Portfolio

My personal SQL exercises and working notes from the Coursera SQL specialization, using MySQL Workbench.

The original working queries and Spanish comments are organized by topic. The code retains the original format and learning approach, with only a few targeted corrections made before splitting the file.

## Topics

| File | Skills and business cases |
| --- | --- |
| [00_database_setup.sql](00_database_setup.sql) | Database setup from my original notes |
| [01_basic_queries_and_ctes.sql](01_basic_queries_and_ctes.sql) | Product categories, price bands, order counts and average basket size |
| [02_events_and_data_quality.sql](02_events_and_data_quality.sql) | Event exploration, missing IDs, sessions, event properties |
| [03_field_history_exploration.sql](03_field_history_exploration.sql) | Initial inspection of product field-history data |
| [04_data_denormalization.sql](04_data_denormalization.sql) | Joining customers, orders and products for reporting |
| [05_daily_business_metrics.sql](05_daily_business_metrics.sql) | Daily product view events and internal-user filtering |
| [06_date_spine_and_rolling_windows.sql](06_date_spine_and_rolling_windows.sql) | Recursive CTEs and rolling 7- and 28-day user counts |
| [07_market_basket_analysis.sql](07_market_basket_analysis.sql) | Products purchased together, SELF JOIN and ROW_NUMBER |
| [08_user_activation.sql](08_user_activation.sql) | Seven-day activation metrics, conditional logic and monthly reporting |

## Notes

This repository documents my ongoing SQL learning journey, combining course materials, independent practice and business-oriented exercises. Intermediate queries and personal notes are intentionally retained to demonstrate my learning process, analytical reasoning and technical development.

The data is not included. To run the queries, select your populated course database in MySQL Workbench (MySQL 8+). The setup script only creates/selects a database; it does not import any tables. The organized revision has not been retested against the course data. Some queries still require validation, and raw personal data or query exports should not be published.
