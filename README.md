# 📊 Data-Driven Analysis Project – Part 1 & Part 2 (SQL)

## 📝 **Project Description**

This project focuses exclusively on **Part 1 and Part 2**, where SQL was used to perform comprehensive data-driven analysis across customer behavior, product performance, employee sales, office distribution, and order management.

Both parts simulate real-world business analytics tasks using relational databases—primarily involving joins, aggregations, subqueries, grouping, window functions, and performance metrics.

The insights generated are intended to support business decision-making around:

* Customer segmentation
* Market performance
* Product line profitability
* Order fulfillment efficiency
* Revenue optimization
* Inventory and operations management

---

# 🚀 Part 1 – Business Performance Analysis

Part 1 focuses on analyzing customer, product, and sales performance using SQL queries on multiple joined tables. These include **customers**, **orders**, **payments**, **products**, **productlines**, **orderdetails**, and **employees**.

### ✅ **Key Objectives**

* Analyze customer purchase behavior
* Determine top-performing product lines
* Evaluate employee sales and office distribution
* Conduct revenue and order analysis
* Identify high-value customers

### 🔍 **Core Analytical Tasks**

* Total orders and revenue by customer
* Region-wise and office-wise sales insights
* Product line distribution performance
* Repeat customer analysis
* Customer lifetime value approximation
* Employee-wise and manager-level sales contribution
* Quarterly and yearly revenue trends

### 📈 **Insights & Interpretation**

* High-spending customers were concentrated in select geographic regions.
* Classic Cars, Vintage Cars, and Motorcycles consistently dominated revenue.
* Some offices showed lower sales, indicating opportunities for training or restructuring.
* High-value customers showed patterns of ordering across multiple product lines.

### 🧠 **Business Conclusions**

* Marketing should focus on top-spending customer segments and regions.
* Inventory planning should prioritize highest-demand product lines.
* Underperforming employees/regions require targeted performance evaluation.
* Customer loyalty initiatives can be designed using order frequency patterns.

---

# 🚀 Part 2 – Order & Product Performance Analysis

Part 2 enhances the analysis by focusing solely on **Orders** and **OrderDetails** to uncover operational efficiency, product demand trends, and revenue behavior.

### ✅ **Key Objectives**

* Order-level revenue analysis
* Product demand frequency measurement
* Identification of delayed, pending, and high-value orders
* Cross-product combination analysis
* Shipment and order fulfillment efficiency evaluation

### 🔍 **Core Analytical Tasks**

* Retrieve most recent orders
* Identify pending shipment orders
* Find highest-value and most profitable orders
* List most frequently ordered products
* Compute revenue per order using unit price × quantity × discount
* Detect delayed shipments using date comparisons
* Discover most common product combinations across orders

### 📉 **Insights & Interpretation**

* Multiple orders were still in *In Process* status (recent orders with no shipped date).
* Order **10165** generated the highest revenue and also had significant shipping delays.
* Ferrari models, Vintage Cars, and aircraft models were among the most frequently ordered items.
* Product combinations like **S50_1341 + S700_1691** appeared repeatedly across 28 orders.
* Orders with delayed shipping highlight operational inefficiencies.

### 🧠 **Business Conclusions**

* Improving logistics and shipment workflows can reduce delays and improve customer satisfaction.
* High-demand products should be stocked strategically and forecasted accurately.
* Cross-product combinations present strong bundling and promotional opportunities.
* High-value orders should be part of premium customer treatment workflows.
* Order-level revenue insights help identify profitability distribution across the company.

---

# 📦 Folder Structure (Recommended for GitHub)

```
📁 SQL-Project-Part 1-10
│
├── 📂 Part 1
│   ├── customer_analysis.sql
│   ├── productline_performance.sql
│   ├── employee_sales.sql
│   ├── office_distribution.sql
│   └── revenue_trends.sql
│
├── 📂 Part 2
│   ├── recent_orders.sql
│   ├── pending_shipments.sql
│   ├── profitable_orders.sql
│   ├── product_frequency.sql
│   ├── order_revenue.sql
│   ├── delayed_orders.sql
│   └── product_combinations.sql
│
├── README.md
└── LICENCE (optional)
```

---

# 📘 README (GitHub Version)

## 📊 **Data-Driven SQL Analysis – Part 1 & Part 2**

This repository contains SQL-based business analytics performed as part of a structured multi-sprint project. This section covers **Part 1 & 10**, focusing on customer insights, product performance, employee sales, and detailed order-level analytics.

---

## 🚀 **Sprints Overview**

### **Part 1 – Customer & Product Performance Analysis**

Includes SQL queries for:

* Customer behavior insights
* Top product line analysis
* Regional office performance evaluation
* Employee sales and revenue contribution
* Total orders and revenue tracking

### **Part 2 – Order Management & Profitability Analysis**

Includes SQL queries for:

* Most recent and pending orders
* Delayed shipping identification
* High-value and profitable order detection
* Product frequency and demand analysis
* Product pairing insights (frequent combinations)
* Revenue computation per order

---

## 📈 **Key Insights Across Both Sprints**

* Classic and Vintage model categories consistently drive the highest sales.
* Several orders remain pending shipment, indicating operational lags.
* Product combinations reveal cross-selling opportunities.
* High-value orders are concentrated among specific customers.
* Delayed orders highlight areas for process improvements in logistics.

---

## 🧠 **Business Impact & Recommendations**

* Strengthen inventory management for top-demand products.
* Implement promotional bundles for frequently paired products.
* Improve shipping workflow to reduce delays and increase satisfaction.
* Utilize customer purchase behavior for targeted marketing.
* Monitor employee and regional performance for resource optimization.

---

## 🛠️ **Tech Stack**

* **SQL** (MySQL)
* Joins, Subqueries, Window Functions, Aggregations, Grouping
* Realistic business database schema (customers, orders, products, etc.)
