## Project Title: Production Inventory Analysis & Demand Forecasting

### 📊 Project Overview

This project focuses on analyzing inventory levels and market demand for a production environment. It utilizes **SQL** for data cleaning and transformation and **Power BI** for creating an interactive dashboard to monitor product availability and pricing trends.

---

### 📂 Dataset Description

The project uses two primary data sources to drive the analysis:

1. **`Prod+Env+Inventory+Dataset.csv`**:
* **Order Date**: Tracking when stock was recorded or ordered.
* **Product ID**: Unique identifier connecting inventory to product names.
* **Availability**: Current stock levels in the warehouse.
* **Demand**: The market requirement or consumer interest for each product.


2. **`Products.csv`**:
* A lookup table containing **Product Names** (e.g., Wireless Mouse, 4K Smart TV) and their respective **Unit Prices**.



---

### ⚙️ Technical Workflow (SQL Processing)

Before visualization, the data was processed using SQL (documented in `SQLQuery FIRST.sql` and `sql workbence.sql`). Key steps included:

* **Data Cleaning**: Identifying and handling null values in dates and product IDs.
* **Data Updates**: Mapping and correcting Product IDs (e.g., updating ID 22 to 7 or 11) to ensure data integrity.
* **Data Integration**: Performing a `LEFT JOIN` between the Inventory dataset and the Product lookup table to create a consolidated view (`TABLE1`) containing:
* *Date, Availability, Demand, Product Name, and Unit Price.*



---

### 📈 Power BI Dashboard (`prod power bi project.pbix`)

The interactive dashboard transforms the joined data into actionable insights. Key features include:

* **Inventory vs. Demand**: Visualizing gaps where demand exceeds availability to prevent stockouts.
* **Revenue Potential**: Combining unit price with demand to identify high-value products.
* **Trend Analysis**: Monitoring how availability fluctuates over different order dates.
* **Product Performance**: A breakdown of which electronics (from the Products list) are driving the most activity.

---

### 🚀 How to Run

1. **SQL**: Run the scripts in `SQLQuery FIRST.sql` to set up the database and join the tables.
2. **Power BI**: Open `prod power bi project.pbix` to view the visualizations. Ensure the data source paths are updated to point to your local CSV files.

---

**Would you like me to help you write a "Key Insights" section for the README based on the specific trends I see in your data?**
