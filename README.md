FORGEFLOW 360 – END-TO-END PROJECT WORKFLOW

1. BUSINESS SCENARIO
   |
   └── Understand manufacturing and distribution operations
       - Procurement
       - Purchase Orders
       - Goods Receipts
       - Supplier Invoices
       - Inventory Management
       - Customer Deliveries

2. DATA SOURCE
   |
   └── Synthetic ERP-inspired dataset
       - 200 records
       - 58 columns
       - Consolidated CSV file
       - Manufacturing and supply chain data

3. DATA IMPORT
   |
   └── Import CSV into Microsoft SQL Server
       - Create database and table
       - Load source data
       - Verify imported records



   FORGEFLOW 360 – KEY BUSINESS INSIGHTS
(Synthetic Dataset Analysis)

1. PROCUREMENT VALUE RECONCILIATION
   - Purchase Order Value: ₹2.04 Crore
   - Invoice Value: ₹1.98 Crore
   - Difference: ₹6.39 Lakh

   Insight:
   A difference exists between procurement order value
   and supplier invoice value. Further verification is
   recommended to identify the underlying discrepancies.

2. GOODS RECEIPT PERFORMANCE
   - Total PO Quantity: 57,894 units
   - Total GRN Quantity: 56,191 units
   - Goods Receipt Achievement: 97.06%
   - Quantity Gap: 1,703 units

   Insight:
   Approximately 97.06% of the ordered quantity was
   received. The remaining 1,703 units require follow-up
   and procurement monitoring.

3. SUPPLIER INVOICE RECONCILIATION
   - Matched Invoices: 161
   - Invoices Above GRN Quantity: 21
   - Invoices Below GRN Quantity: 18

   Insight:
   Invoice quantities do not consistently match goods
   receipt quantities. Exception records should be
   prioritized for verification before invoice clearance.

4. INVENTORY REORDER MONITORING
   - Total Records: 200
   - Below Reorder Level: 37
   - Below Reorder Percentage: 18.50%

   Insight:
   18.50% of inventory records are below their defined
   reorder levels, indicating a need for replenishment
   review and stock monitoring.

5. SUPPLIER PERFORMANCE
   - Supplier: Vertex Engineering
   - Largest Quantity Gap: 368 units
   - Below-Reorder Records: 12

   Insight:
   Vertex Engineering has the largest identified
   quantity gap and 12 below-reorder inventory records.
   These exceptions warrant supplier and inventory review.

6. CUSTOMER DELIVERY PERFORMANCE
   - On-Time Deliveries: 114
   - Delayed Deliveries: 86

   Insight:
   Delivery delays represent an operational area requiring
   further investigation. Supplier, procurement and
   inventory patterns can be reviewed to identify possible
   contributing factors.

OVERALL BUSINESS VALUE

The analysis demonstrates how ERP-inspired operational
data can be transformed into actionable reporting
through SQL Server, T-SQL, Power BI and DAX.

The project supports:
- Procurement reconciliation
- Goods receipt monitoring
- Supplier exception analysis
- Inventory replenishment review
- Delivery performance monitoring
- Management-level operational visibility

5. DATA VALIDATION
   |
   └── Perform data quality checks
       - Blank value validation
       - Duplicate record checks
       - Date sequence validation
       - Stock balance verification
       - Defect rate checks
       - PO-GRN-invoice reconciliation

6. SQL DATA ANALYSIS
   |
   └── Perform operational and business analysis using T-SQL
       - CASE statements
       - Aggregate functions
       - Subqueries
       - EXISTS
       - Common Table Expressions (CTEs)
       - RANK and ROW_NUMBER
       - LAG and LEAD
       - Moving averages
       - Temporary tables
       - Views
       - Stored procedures

7. POWER BI INTEGRATION
   |
   └── Connect SQL Server data to Power BI
       - Data modelling
       - Relationships
       - DAX measures
       - KPI calculations

8. DASHBOARD DEVELOPMENT
   |
   ├── Page 1: Executive Overview
   ├── Page 2: Procurement & Goods Receipt Analysis
   └── Page 3: Supplier & Inventory Analysis

9. BUSINESS INSIGHTS
   |
   └── Identify operational exceptions and performance trends
       - Procurement value differences
       - Goods receipt gaps
       - Invoice mismatches
       - Inventory reorder risks
       - Supplier performance patterns
       - Customer delivery delays

10. FINAL DELIVERABLES
   |
   ├── SQL scripts and analytical queries
   ├── Validated dataset
   ├── Power BI dashboard (.pbix)
   ├── Dashboard screenshots
   └── Project documentation

ForgeFlow-360-Manufacturing-Supply-Chain-Intelligence/
│
├── README.md
│
├── data/
│   └── ForgeFlow_360_Continuous_Stock.csv
│
├── sql/
│   ├── dbo_ForgeFlow_360_Supply_Chain.sql
│   └── key_queries.sql
│
├── powerbi/
│   └── ForgeFlow_360_Manufacturing_Supply_Chain_Intelligence.pbix
│
└── screenshots/
    ├── 1.png
    ├── 2.png
    └── 3.png

ForgeFlow-360-Manufacturing-Supply-Chain-Intelligence/
│
├── README.md
│
├── data/
│   └── ForgeFlow_360_Continuous_Stock.csv
│
├── sql/
│   ├── dbo_ForgeFlow_360_Supply_Chain.sql
│   └── key_queries.sql
│
├── powerbi/
│   └── ForgeFlow_360_Manufacturing_Supply_Chain_Intelligence.pbix
│
└── screenshots/
    ├── 1.png
    ├── 2.png
    └── 3.png




