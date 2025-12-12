# 📊 E-Commerce Sales Analysis - End-to-End Data Analytics Project



## 🎯 Project Overview

This is a comprehensive data analytics project analyzing **3,000+ e-commerce transactions** to identify sales trends, customer behavior patterns, and profitability insights. The project demonstrates end-to-end analytical skills using **Excel, SQL, Python, and Power BI**.

---

## 💼 Business Problem

**Company:** DataMart Online Store  
**Challenge:** Declining sales in Q4 2024 with reduced profit margins

**Key Questions:**
- What are the sales trends across different time periods?
- Which products and categories are most/least profitable?
- How do different customer segments perform?
- What is the impact of discounts on profitability?
- Which regions drive the most revenue?

---

## 📊 Dataset Information

- **Records:** 3,000 transactions
- **Time Period:** 2023-2024
- **Columns:** 21 fields including Sales, Profit, Customer, Product, Region, Discount
- **Size:** ~500 KB

**Key Metrics:**
- Total Revenue: $2.3M
- Total Profit: $286K
- Profit Margin: 12.5%
- Total Orders: 1,500+
- Unique Customers: 800+

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|------|---------|
| **Microsoft Excel** | Data cleaning, pivot tables, dashboards |
| **SQL (SQLite)** | Database queries, aggregations, analysis |
| **Python** | EDA, statistical analysis, visualizations |
| **Power BI** | Interactive dashboards and reporting |
| **Google Colab** | Cloud-based Python analysis |
| **GitHub** | Version control and portfolio hosting |

---

## 📂 Project Structure
```
├── data/                      # Raw dataset
├── excel/                     # Excel analysis files
├── sql/                       # SQL queries
├── python/                    # Jupyter notebooks
├── powerbi/                   # Power BI dashboard files
├── screenshots/               # Project screenshots
├── documents/                 # PDF documentation
└── README.md                  # Project documentation
```

---

## 🔍 Analysis Process

### **1️⃣ Excel Analysis**

**Tasks Completed:**
- Data cleaning and validation
- Created 6 calculated columns (Profit Margin, Shipping Days, etc.)
- Built 4 pivot tables for category, monthly, segment, and product analysis
- Designed interactive dashboard with slicers
- Created executive summary with KPIs

**Key Features:**
- Dynamic pivot tables
- Conditional formatting
- VLOOKUP and INDEX-MATCH formulas
- Interactive charts and slicers

![Excel Dashboard](screenshots/excel_dashboard.png)

---

### **2️⃣ SQL Analysis**

**Database:** SQLite  
**Queries Created:** 10+ analytical queries

**Key Queries:**
- Business KPIs calculation
- Monthly sales trends with YoY growth
- Customer lifetime value (CLV)
- Product profitability ranking
- Regional performance comparison
- Discount impact analysis
- Customer retention metrics
- RFM segmentation

**Sample Query:**
```sql
-- Monthly Sales Trend with Growth Rate
SELECT 
    strftime('%Y-%m', Order_Date) as Month,
    ROUND(SUM(Sales), 2) as Monthly_Sales,
    ROUND(SUM(Profit), 2) as Monthly_Profit,
    COUNT(DISTINCT Order_ID) as Orders
FROM sales_data
GROUP BY Month
ORDER BY Month;
```

---

### **3️⃣ Python Analysis (Google Colab)**

**Libraries Used:** Pandas, NumPy, Matplotlib, Seaborn

**Analysis Performed:**
- Data cleaning and preprocessing
- Exploratory Data Analysis (EDA)
- Statistical analysis and correlation
- Customer segmentation
- Discount impact assessment
- Time-series trend analysis

**Visualizations Created:**
- Sales & profit distribution histograms
- Monthly trend line charts
- Correlation heatmaps
- Category performance bar charts
- Regional analysis (4 charts)
- Customer segment analysis
- Product profitability scatter plots
- Discount impact analysis

![Python Visualization](screenshots/python_visualization1.png)

---

### **4️⃣ Power BI Dashboard**

**Dashboard Type:** Single-page executive dashboard

**Components:**
- 5 KPI cards (Revenue, Profit, Margin, Orders, AOV)
- Monthly sales & profit trend (dual-axis line chart)
- Revenue by category (bar chart)
- Sales by region (pie chart)
- Interactive filters (Year, Region, Category)

**Features:**
- Interactive slicers for dynamic filtering
- Cross-filtering between visuals
- Professional color scheme and layout
- Mobile-responsive design

![Power BI Dashboard](screenshots/powerbi_dashboard.png)

---

## 📈 Key Insights & Findings

### **1. Sales Performance**
- **Finding:** Q4 2024 showed 18% decline in sales vs Q3
- **Root Cause:** Heavy discounting (>20%) without proportional volume increase
- **Impact:** $45K revenue loss

### **2. Category Analysis**
- **Electronics:** 35% of revenue, but only 12% profit margin
- **Furniture:** 25% of revenue, 22% profit margin (highest)
- **Recommendation:** Focus on furniture category expansion

### **3. Regional Performance**
- **Top Region:** West (32% of sales)
- **Growth Opportunity:** South region (15% of sales, 18% profit margin)
- **Action:** Increase marketing in South region

### **4. Customer Segmentation**
- **Corporate Segment:** Highest AOV ($385) vs Consumer ($245)
- **Retention Rate:** 65% customers made repeat purchases
- **VIP Customers:** Top 20 customers = 35% of revenue

### **5. Discount Impact**
- **High Discount (>20%):** Average margin = -5% (loss)
- **Low Discount (<10%):** Average margin = 18% (profitable)
- **Recommendation:** Limit discounts to 15% maximum

---

## 💡 Business Recommendations

1. **Reduce Deep Discounts**
   - Cap discounts at 15% to maintain profitability
   - Focus promotions on high-margin products

2. **Category Strategy**
   - Expand furniture category (highest margin)
   - Re-evaluate electronics pricing strategy

3. **Regional Expansion**
   - Invest in South region marketing
   - Leverage West region's success model

4. **Customer Retention**
   - Implement loyalty program for VIP customers
   - Targeted campaigns for Corporate segment

5. **Inventory Optimization**
   - Increase stock of top 20 profitable products
   - Discontinue loss-making product lines

---

## 🎓 Skills Demonstrated

### **Technical Skills**
- ✅ Data Cleaning & Preprocessing
- ✅ Exploratory Data Analysis (EDA)
- ✅ Statistical Analysis
- ✅ Data Visualization
- ✅ Dashboard Design
- ✅ SQL Query Writing
- ✅ Python Programming
- ✅ Business Intelligence Tools

### **Business Skills**
- ✅ Business Problem Solving
- ✅ KPI Definition & Tracking
- ✅ Insight Generation
- ✅ Strategic Recommendations
- ✅ Data Storytelling
- ✅ Stakeholder Communication

### **Tools Proficiency**
- ✅ Microsoft Excel (Advanced)
- ✅ SQL (Joins, Aggregations, CTEs, Window Functions)
- ✅ Python (Pandas, Matplotlib, Seaborn)
- ✅ Power BI (DAX, Modeling, Dashboards)
- ✅ Google Colab
- ✅ Git & GitHub

---

## 📊 Project Metrics

| Metric | Value |
|--------|-------|
| **Data Points Analyzed** | 3,000+ transactions |
| **Time Period Covered** | 2 years (2023-2024) |
| **SQL Queries Written** | 10+ complex queries |
| **Python Visualizations** | 10+ charts |
| **Power BI Visuals** | 8 interactive components |
| **Excel Pivot Tables** | 4 analytical tables |
| **Project Duration** | 4 weeks |

---

## 📁 File Descriptions

| File/Folder | Description |
|-------------|-------------|
| `data/ecommerce_sales_data.csv` | Raw dataset with 3,000 transactions |
| `excel/ecommerce_analysis.xlsx` | Excel file with pivots & dashboard |
| `sql/sql_queries.sql` | All SQL queries used in analysis |
| `python/ecommerce_analysis.ipynb` | Python notebook with EDA |
| `powerbi/ecommerce_dashboard.pbix` | Power BI dashboard file |
| `screenshots/` | All project screenshots |
| `documents/Project_Portfolio_Summary.pdf` | Detailed project report |

---

## 🚀 How to Use This Project

### **Prerequisites**
- Microsoft Excel 2016 or later
- SQLite or any SQL database
- Python 3.7+ (with pandas, matplotlib, seaborn)
- Power BI Desktop (free download)

### **Setup Instructions**

1. **Clone the repository**
```bash
   git clone https://github.com/yourusername/ecommerce-sales-analysis.git
   cd ecommerce-sales-analysis
```

2. **Excel Analysis**
   - Open `excel/ecommerce_analysis.xlsx`
   - Explore pivot tables and dashboard
   - Use slicers to filter data

3. **SQL Analysis**
   - Import `data/ecommerce_sales_data.csv` to your SQL database
   - Run queries from `sql/sql_queries.sql`

4. **Python Analysis**
   - Open `python/ecommerce_analysis.ipynb` in Jupyter or Google Colab
   - Install required libraries: `pip install pandas matplotlib seaborn`
   - Run all cells

5. **Power BI Dashboard**
   - Open `powerbi/ecommerce_dashboard.pbix` in Power BI Desktop
   - Interact with slicers and visuals
   - Publish to Power BI Service (optional)


---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

## 🙏 Acknowledgments

- Dataset inspired by real e-commerce business scenarios
- Built as a portfolio project to demonstrate data analyst skills
- Tools: Excel, SQL, Python, Power BI

---

## 📌 Project Status

**Status:** ✅ Completed  
**Last Updated:** December 2024  
**Version:** 1.0

---

⭐ **If you find this project helpful, please give it a star!** ⭐


---

**Made with ❤️ by [ADITYA KUMAR SINGH]**
```

