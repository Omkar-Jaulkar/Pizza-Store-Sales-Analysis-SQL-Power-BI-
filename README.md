# 🍕 Pizza Store Sales Analysis

##  Overview
A data analysis project exploring a year of pizza store sales using **MySQL** and **Power BI**. The goal is to identify total revenue, peak sales hours, best-selling pizzas, and monthly sales trends to help improve store operations and menu strategy.

## 🛠️ Tools Used
* **MySQL:** Data cleaning, joins, aggregations, CTEs, and window functions (`DENSE_RANK`, `LAG`).
* **Power BI:** Interactive 2-page dashboard with KPI cards, trend charts, and bookmarks.

## 📂 Dataset
The dataset contains **21,350 orders** and **49,574 pizzas sold** across 4 CSV files:
* `orders.csv` – Order dates and timestamps.
* `order_details.csv` – Pizza IDs and quantities per order.
* `pizzas.csv` – Pizza sizes (`S` to `XXL`) and prices (`$9.75` – `$35.95`).
* `pizza_types.csv` – Pizza names, categories (`Classic`, `Supreme`, `Chicken`, `Veggie`), and ingredients.

## 📊 Key Analysis Performed
* **Sales KPIs:** Total revenue, total orders, total pizzas sold, and Average Order Value (AOV).
* **Product Performance:** Top 5 best-selling and highest-revenue pizzas, plus top 3 pizzas per category.
* **Customer & Time Trends:** Most popular pizza sizes, revenue share by category, peak ordering hours, busiest days of the week, and month-over-month revenue growth.

## Top Highlights
* **Top Category:** **Classic** — $220.05K (26.9% of revenue)
* **Top Size:** **Large (L)** — $375.32K (45.9% of revenue)
* **Top Pizza (Revenue):** The Thai Chicken Pizza ($43.43K)
* **Busiest Day:** Friday ($136.07K)
* **Peak Hour:** 12:00 PM – 1:00 PM ($111.88K)
* **Best Month:** July ($72.56K)
* **Top Pizza (Orders):** The Classic Deluxe Pizza (2,453 sold)
* **Lowest Pizza:** The Brie Carre Pizza ($11.59K | 490 sold)

  
## 💡 Key Takeaways
* **Staffing:** Increase kitchen and delivery staff during peak lunch/dinner hours and busiest days of the week.
* **Menu & Promotions:** Highlight top-selling pizzas and create combo deals around popular sizes to increase AOV.
* **Inventory:** Plan ingredient stock based on top-performing categories and monthly demand trends.

