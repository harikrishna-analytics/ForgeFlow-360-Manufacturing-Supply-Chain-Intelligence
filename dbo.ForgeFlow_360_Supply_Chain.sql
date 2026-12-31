   select * from [dbo].[ForgeFlow_360_Continuous_Stock];






   
SELECT
    s.name AS SchemaName,
    t.name AS TableName,
    SUM(p.rows) AS TotalRows
FROM sys.tables t
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
INNER JOIN sys.partitions p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY s.name, t.name
ORDER BY t.name;

SELECT
    Vendor_Name,
    COUNT(*) AS Invoice_Status
FROM dbo.ForgeFlow_360_Continuous_Stock
WHERE Invoice_Match_Status <> 'Matched'
   OR Invoice_Match_Status IS NULL
GROUP BY Vendor_Name
ORDER BY Invoice_Status DESC;



select Vendor_City , count(*) as Invoice_Status from dbo.ForgeFlow_360_Continuous_Stock where Invoice_Match_Status <> 'Matched' OR Invoice_Match_Status  IS NULL 
group by Vendor_City order by Invoice_Status  desc 





USE ForgeFlow360;
GO

SELECT
    s.name AS SchemaName,
    t.name AS TableName,
    SUM(p.rows) AS TotalRows
FROM sys.tables t
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
INNER JOIN sys.partitions p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY
    s.name,
    t.name
ORDER BY
    t.name;



    ============== Lesson 1 — Basic SQL queries =========================


    use ForgeFlow360;

SELECT
    s.name AS SchemaName,
    t.name AS TableName,
    SUM(p.rows) AS TotalRows
FROM sys.tables t
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
INNER JOIN sys.partitions p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY
    s.name,
    t.name
ORDER BY
    t.name;


    select * from ForgeFlow_360_Continuous_Stock;


    select Plant_Name,Finished_Good_Description ,Material_Category , Vendor_City,Customer_Delivery_Status from ForgeFlow_360_Continuous_Stock 


    select * from ForgeFlow_360_Continuous_Stock ;


    SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock;



select top 10 * from ForgeFlow_360_Continuous_Stock;


SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
ORDER BY Plant_Name ASC;

SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
ORDER BY Plant_Name DESC;

SELECT
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Plant_Name = 'Hyderabad';



SELECT
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Plant_Name = 'Chennai'


SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Customer_Delivery_Status = 'Delivered'
ORDER BY Plant_Name ASC;


SELECT DISTINCT
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
ORDER BY Customer_Delivery_Status;




SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Customer_Delivery_Status = 'On Time'
ORDER BY Plant_Name ASC;



SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Customer_Delivery_Status = 'Delayed'
ORDER BY Plant_Name ASC;

SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Plant_Name = 'Bengaluru'
  AND Customer_Delivery_Status = 'Delayed'
ORDER BY Plant_Name ASC;



SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Customer_Delivery_Status = 'Delayed'
   OR Customer_Delivery_Status = 'On Time'
ORDER BY Plant_Name ASC;


SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Plant_Name IN ('Bengaluru', 'Chennai')
ORDER BY Plant_Name ASC;


SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Plant_Name NOT IN ('Bengaluru', 'Chennai')
ORDER BY Plant_Name ASC;
========================================================================================================================================================================================================================


              ============================= calculate total delivery records by plant ===========================

SELECT 
    Plant_Name,
    count(*) as Customer_Status
FROM ForgeFlow_360_Continuous_Stock
where Customer_Delivery_Status = 'On Time' group by  

Plant_Name order by Customer_Status Desc


SELECT
    Plant_Name,
    COUNT(*) AS Total_Delivery_Records
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Plant_Name
ORDER BY Total_Delivery_Records DESC;



SELECT 
    Plant_Name,
    count(*) as on_time_delivery_records,
    rank() over ( order by  count(*) desc) as Plant_Rank 
FROM ForgeFlow_360_Continuous_Stock
where Customer_Delivery_Status = 'On Time' group by  

Plant_Name order by  on_time_delivery_records Desc



select Plant_Name,
count(*) as Total_Delivery_Records ,
Rank() Over( order by count(*)  desc) as Delivery_Rank 

 from ForgeFlow_360_Continuous_Stock  
 group by Plant_Name order by Total_Delivery_Records desc 





 ======================================   Calculate delivery performance by plant  =================================


 SELECT
    Plant_Name,
    COUNT(*) AS Total_Delivery_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'On Time'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS On_Time_Percentage

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Plant_Name
ORDER BY On_Time_Percentage DESC;

 ==================================================   Investigate delayed deliveries ====================

 select Plant_Name,
 Vendor_City,
 count(*) as Delayed_Records from
 ForgeFlow_360_Continuous_Stock   where 
  Customer_Delivery_Status ='Delayed'

  group by Plant_Name,

  Vendor_City

  order by Delayed_Records desc 

  ============================================  Identify The Vendors ========================



  SELECT
    COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'ForgeFlow_360_Continuous_Stock'
ORDER BY ORDINAL_POSITION; 


select Plant_Name ,
Vendor_City,
count(*) as Vendor_Count
from ForgeFlow_360_Continuous_Stock  group by
Plant_Name,
Vendor_City order by Vendor_Count desc 


select Vendor_Name , count(*) as Vendor_Count from 
 ForgeFlow_360_Continuous_Stock group by Vendor_Name order by Vendor_Count desc 


 =====================================  vendor delivery performance  =====================


 SELECT
    Vendor_Name,

    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'On Time'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS On_Time_Percentage

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name
ORDER BY On_Time_Percentage DESC;



================================================  vendor performance by plant.  =======================


 SELECT
    Vendor_Name,
    Plant_Name,

    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'On Time'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS On_Time_Percentage

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name,
Plant_Name 
ORDER BY 
Vendor_Name,
On_Time_Percentage DESC;




=========================================   Material category analysis  ===================




 SELECT
    Vendor_Name,
   Material_Category,

    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage 

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name,
Material_Category
ORDER BY 
Material_Category,
Delay_Percentage  DESC;


============================================  overall material category performance ====================================






SELECT
    Material_Category,

    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage

FROM ForgeFlow_360_Continuous_Stock

GROUP BY Material_Category

ORDER BY Delay_Percentage DESC;


=============================   investigate plant and material category together ================================




SELECT
    Plant_Name,
    Material_Category,
    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage

FROM ForgeFlow_360_Continuous_Stock

GROUP BY
    Plant_Name,
    Material_Category

ORDER BY
    Plant_Name,
    Delay_Percentage DESC;



       select * from [dbo].[ForgeFlow_360_Continuous_Stock];






   
SELECT
    s.name AS SchemaName,
    t.name AS TableName,
    SUM(p.rows) AS TotalRows
FROM sys.tables t
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
INNER JOIN sys.partitions p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY s.name, t.name
ORDER BY t.name;

SELECT
    Vendor_Name,
    COUNT(*) AS Invoice_Status
FROM dbo.ForgeFlow_360_Continuous_Stock
WHERE Invoice_Match_Status <> 'Matched'
   OR Invoice_Match_Status IS NULL
GROUP BY Vendor_Name
ORDER BY Invoice_Status DESC;



select Vendor_City , count(*) as Invoice_Status from dbo.ForgeFlow_360_Continuous_Stock where Invoice_Match_Status <> 'Matched' OR Invoice_Match_Status  IS NULL 
group by Vendor_City order by Invoice_Status  desc 





USE ForgeFlow360;
GO

SELECT
    s.name AS SchemaName,
    t.name AS TableName,
    SUM(p.rows) AS TotalRows
FROM sys.tables t
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
INNER JOIN sys.partitions p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY
    s.name,
    t.name
ORDER BY
    t.name;



    ============== Lesson 1 — Basic SQL queries =========================


    use ForgeFlow360;

SELECT
    s.name AS SchemaName,
    t.name AS TableName,
    SUM(p.rows) AS TotalRows
FROM sys.tables t
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
INNER JOIN sys.partitions p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY
    s.name,
    t.name
ORDER BY
    t.name;


    select * from ForgeFlow_360_Continuous_Stock;


    select Plant_Name,Finished_Good_Description ,Material_Category , Vendor_City,Customer_Delivery_Status from ForgeFlow_360_Continuous_Stock 


    select * from ForgeFlow_360_Continuous_Stock ;


    SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock;



select top 10 * from ForgeFlow_360_Continuous_Stock;


SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
ORDER BY Plant_Name ASC;

SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
ORDER BY Plant_Name DESC;

SELECT
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Plant_Name = 'Hyderabad';



SELECT
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Plant_Name = 'Chennai'


SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Customer_Delivery_Status = 'Delivered'
ORDER BY Plant_Name ASC;


SELECT DISTINCT
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
ORDER BY Customer_Delivery_Status;




SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Customer_Delivery_Status = 'On Time'
ORDER BY Plant_Name ASC;



SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Customer_Delivery_Status = 'Delayed'
ORDER BY Plant_Name ASC;

SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Plant_Name = 'Bengaluru'
  AND Customer_Delivery_Status = 'Delayed'
ORDER BY Plant_Name ASC;



SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Customer_Delivery_Status = 'Delayed'
   OR Customer_Delivery_Status = 'On Time'
ORDER BY Plant_Name ASC;


SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Plant_Name IN ('Bengaluru', 'Chennai')
ORDER BY Plant_Name ASC;


SELECT TOP 10
    Plant_Name,
    Finished_Good_Description,
    Material_Category,
    Vendor_City,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock
WHERE Plant_Name NOT IN ('Bengaluru', 'Chennai')
ORDER BY Plant_Name ASC;
========================================================================================================================================================================================================================


              ============================= calculate total delivery records by plant ===========================

SELECT 
    Plant_Name,
    count(*) as Customer_Status
FROM ForgeFlow_360_Continuous_Stock
where Customer_Delivery_Status = 'On Time' group by  

Plant_Name order by Customer_Status Desc


SELECT
    Plant_Name,
    COUNT(*) AS Total_Delivery_Records
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Plant_Name
ORDER BY Total_Delivery_Records DESC;



SELECT 
    Plant_Name,
    count(*) as on_time_delivery_records,
    rank() over ( order by  count(*) desc) as Plant_Rank 
FROM ForgeFlow_360_Continuous_Stock
where Customer_Delivery_Status = 'On Time' group by  

Plant_Name order by  on_time_delivery_records Desc



select Plant_Name,
count(*) as Total_Delivery_Records ,
Rank() Over( order by count(*)  desc) as Delivery_Rank 

 from ForgeFlow_360_Continuous_Stock  
 group by Plant_Name order by Total_Delivery_Records desc 





 ======================================   Calculate delivery performance by plant  =================================


 SELECT
    Plant_Name,
    COUNT(*) AS Total_Delivery_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'On Time'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS On_Time_Percentage

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Plant_Name
ORDER BY On_Time_Percentage DESC;

 ==================================================   Investigate delayed deliveries ====================

 select Plant_Name,
 Vendor_City,
 count(*) as Delayed_Records from
 ForgeFlow_360_Continuous_Stock   where 
  Customer_Delivery_Status ='Delayed'

  group by Plant_Name,

  Vendor_City

  order by Delayed_Records desc 

  ============================================  Identify The Vendors ========================



  SELECT
    COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'ForgeFlow_360_Continuous_Stock'
ORDER BY ORDINAL_POSITION; 


select Plant_Name ,
Vendor_City,
count(*) as Vendor_Count
from ForgeFlow_360_Continuous_Stock  group by
Plant_Name,
Vendor_City order by Vendor_Count desc 


select Vendor_Name , count(*) as Vendor_Count from 
 ForgeFlow_360_Continuous_Stock group by Vendor_Name order by Vendor_Count desc 


 =====================================  vendor delivery performance  =====================


 SELECT
    Vendor_Name,

    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'On Time'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS On_Time_Percentage

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name
ORDER BY On_Time_Percentage DESC;



================================================  vendor performance by plant.  =======================


 SELECT
    Vendor_Name,
    Plant_Name,

    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'On Time'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS On_Time_Percentage

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name,
Plant_Name 
ORDER BY 
Vendor_Name,
On_Time_Percentage DESC;




=========================================   Material category analysis  ===================




 SELECT
    Vendor_Name,
   Material_Category,

    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage 

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name,
Material_Category
ORDER BY 
Material_Category,
Delay_Percentage  DESC;


============================================  overall material category performance ====================================






SELECT
    Material_Category,

    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage

FROM ForgeFlow_360_Continuous_Stock

GROUP BY Material_Category

ORDER BY Delay_Percentage DESC;


=============================   investigate plant and material category together ================================




SELECT
    Plant_Name,
    Material_Category,
    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage

FROM ForgeFlow_360_Continuous_Stock

GROUP BY
    Plant_Name,
    Material_Category

ORDER BY
    Plant_Name,
    Delay_Percentage DESC;


   =========================== Vendor-level investigation for Chennai Raw Materials and Hyderabad Components.=================================

   
SELECT
    Plant_Name,
    Material_Category,
    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,
    
    sum(Case 
           when
            customer_Delivery_Status ='On Time' 
            then 1 else 0 
            end) as On_Time_Records ,
    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage
    ,
    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'On Time'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS On_Time_Percentage
FROM ForgeFlow_360_Continuous_Stock

where Plant_Name in ('Hyderabad','Chennai') And 
Material_Category in ('Raw Material' ,'Component')

GROUP BY
    Plant_Name,
    Material_Category

ORDER BY
    Plant_Name,
    On_time_Percentage,
    Delay_Percentage DESC;





    SELECT
    Plant_Name,
    Vendor_Name,
    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage

FROM ForgeFlow_360_Continuous_Stock

WHERE Plant_Name IN ('Chennai', 'Hyderabad')
AND Material_Category = 'Raw Material'

GROUP BY
    Plant_Name,
    Vendor_Name

ORDER BY
    Plant_Name,
    Delay_Percentage DESC;




    =========================================   Vendor-level investigation for Chennai Raw Materials and Hyderabad Components. =========================




    
    SELECT
    Plant_Name,
    Vendor_Name,
    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    Sum(Case When
    customer_Delivery_Status ='On Time' then 1
     else 0 end) as Ontime_Records ,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage,


    
    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'On Time '
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Ontime_Percentage

FROM ForgeFlow_360_Continuous_Stock

WHERE (Plant_Name = 'Chennai'
AND Material_Category = 'Raw Material')
 
 OR 

 (Plant_Name  ='Hyderabad'
AND Material_Category = 'Raw Material')


GROUP BY
    Plant_Name,
    Vendor_Name

ORDER BY
    Plant_Name,
    Delay_Percentage DESC;


     ==================================================   Hyderabad Component vendor performance  ==================




    SELECT
    Plant_Name,
    Vendor_Name,

    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage

FROM ForgeFlow_360_Continuous_Stock

WHERE Plant_Name = 'Hyderabad'
AND Material_Category = 'Component'

GROUP BY
    Plant_Name,
    Vendor_Name

ORDER BY
    Delay_Percentage DESC;


    =======================================  Identify which components are delayed ==========================


    SELECT
    Finished_Good_Description,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,
    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,
    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage
FROM ForgeFlow_360_Continuous_Stock
WHERE Plant_Name = 'Hyderabad'
AND Material_Category = 'Component'
GROUP BY Finished_Good_Description
ORDER BY Delay_Percentage DESC;





===========================================    Vendor vs. Finished Good analysis ======================================


SELECT
    Plant_Name,
    Vendor_Name,
    Finished_Good_Description,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,
    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Records,
    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage
FROM ForgeFlow_360_Continuous_Stock
WHERE Plant_Name = 'Hyderabad'
AND Material_Category = 'Component'
GROUP BY
    Plant_Name,
    Vendor_Name,
    Finished_Good_Description
ORDER BY
    Delayed_Records DESC,
    Delay_Percentage DESC;

    SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'ForgeFlow_360_Continuous_Stock'
ORDER BY ORDINAL_POSITION;



==============================  Supplier delays vs customer delays ======================



SELECT
    CASE
        WHEN Supplier_On_Time = 1
            THEN 'Supplier On Time'
        WHEN Supplier_On_Time = 0
            THEN 'Supplier Delayed'
        ELSE 'Supplier Status Unknown'
    END AS Supplier_Performance,

    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS Customer_On_Time_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Customer_Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Customer_Delay_Percentage,

    CAST(
        AVG(CAST(Customer_Delivery_Delay_Days AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS Average_Customer_Delay_Days

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Supplier_On_Time
ORDER BY Supplier_On_Time DESC;

===========================================================================================================================================================================================





select * from ForgeFlow_360_Continuous_Stock 



SELECT
    YEAR(Expected_GRN_Date) AS Receipt_Year,
    MONTH(Expected_GRN_Date) AS Receipt_Month,
    DATENAME(MONTH, Expected_GRN_Date) AS Month_Name,
    SUM(GRN_Quantity) AS Total_GRN_Qty
FROM ForgeFlow_360_Continuous_Stock
GROUP BY
    YEAR(Expected_GRN_Date),
    MONTH(Expected_GRN_Date),
    DATENAME(MONTH, Expected_GRN_Date)
ORDER BY
    Receipt_Year,
    Receipt_Month;


    SELECT TOP 10
    year(Expected_GRN_Date) as Reciept_Year,
    datename(Month,Expected_GRN_Date) as Month_Name,
    DateName(Month,GRN_Date) as Actual_Month_Name,
    GRN_Quantity
FROM ForgeFlow_360_Continuous_Stock 
order by GRN_Quantity desc 



SELECT TOP 20
    Expected_GRN_Date,
    GRN_Date,
    GRN_Quantity,
    DATEDIFF(DAY, Expected_GRN_Date, GRN_Date) AS Delay_Days
FROM ForgeFlow_360_Continuous_Stock
ORDER BY Delay_Days DESC;



 ============================================   GRN delivery classification  ===================================================



 SELECT
    CASE
        WHEN GRN_Date < Expected_GRN_Date THEN 'Early'
        WHEN GRN_Date = Expected_GRN_Date THEN 'On Time'
        WHEN GRN_Date > Expected_GRN_Date THEN 'Delayed'
    END AS GRN_Status,
    COUNT(*) AS Total_Records
FROM ForgeFlow_360_Continuous_Stock
GROUP BY
    CASE
        WHEN GRN_Date < Expected_GRN_Date THEN 'Early'
        WHEN GRN_Date = Expected_GRN_Date THEN 'On Time'
        WHEN GRN_Date > Expected_GRN_Date THEN 'Delayed'
    END
ORDER BY Total_Records DESC;



=============================================  Calculate average date variance ============================



SELECT
    COUNT(CASE
        WHEN GRN_Date > Expected_GRN_Date THEN 1
    END) AS Delayed_Records,

    AVG(CASE
        WHEN GRN_Date > Expected_GRN_Date
        THEN CAST(DATEDIFF(DAY, Expected_GRN_Date, GRN_Date) AS DECIMAL(10,2))
    END) AS Average_Delay_Days,

    COUNT(CASE
        WHEN GRN_Date < Expected_GRN_Date THEN 1
    END) AS Early_Records,

    AVG(CASE
        WHEN GRN_Date < Expected_GRN_Date
        THEN CAST(DATEDIFF(DAY, GRN_Date, Expected_GRN_Date) AS DECIMAL(10,2))
    END) AS Average_Early_Days

FROM ForgeFlow_360_Continuous_Stock;



              -====================================  Vendor-wise GRN performance ======================================




              SELECT
    Vendor_ID,
    Vendor_Name,
    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN GRN_Date > Expected_GRN_Date THEN 1
        ELSE 0
    END) AS Delayed_Records,

    SUM(CASE
        WHEN GRN_Date = Expected_GRN_Date THEN 1
        ELSE 0
    END) AS On_Time_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN GRN_Date > Expected_GRN_Date THEN 1
            ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_ID, Vendor_Name
ORDER BY Delay_Percentage DESC;











              SELECT
    Vendor_Name,
    Material_Category,
    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN GRN_Date > Expected_GRN_Date THEN 1
        ELSE 0
    END) AS Delayed_Records,

    SUM(CASE
        WHEN GRN_Date = Expected_GRN_Date THEN 1
        ELSE 0
    END) AS On_Time_Records,

    sum(case when 
    Material_Category ='Component' then 1 else 0 end ) as component_Records,
    sum(case when Material_Category = 'Raw Material' then 1 else 0 end) as Raw_Material_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN GRN_Date > Expected_GRN_Date THEN 1
            ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name,Material_Category 
ORDER BY Delay_Percentage DESC;




SELECT
    Material_ID,
    Material_Description,
    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN GRN_Date > Expected_GRN_Date THEN 1
        ELSE 0
    END) AS Delayed_Records,

    SUM(CASE
        WHEN GRN_Date = Expected_GRN_Date THEN 1
        ELSE 0
    END) AS On_Time_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN GRN_Date > Expected_GRN_Date THEN 1
            ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage

FROM ForgeFlow_360_Continuous_Stock

GROUP BY
    Material_ID,
    Material_Description

ORDER BY
    Delay_Percentage DESC;




    ========================================== average GRN delay days by Vendor and Material Category. =========================================





    SELECT
    Vendor_Name,
    Material_Category,

    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN GRN_Date > Expected_GRN_Date THEN 1
        ELSE 0
    END) AS Delayed_Records,

    SUM(CASE
        WHEN GRN_Date = Expected_GRN_Date THEN 1
        ELSE 0
    END) AS On_Time_Records,

    CAST(
        AVG(CASE
            WHEN GRN_Date > Expected_GRN_Date
            THEN CAST(
                DATEDIFF(DAY, Expected_GRN_Date, GRN_Date)
                AS DECIMAL(10,2)
            )
        END)
        AS DECIMAL(10,2)
    ) AS Average_Delay_Days,

    MAX(CASE
        WHEN GRN_Date > Expected_GRN_Date
        THEN DATEDIFF(DAY, Expected_GRN_Date, GRN_Date)
    END) AS Maximum_Delay_Days,

    CAST(
        100.0 * SUM(CASE
            WHEN GRN_Date > Expected_GRN_Date THEN 1
            ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage

FROM ForgeFlow_360_Continuous_Stock

GROUP BY
    Vendor_Name,
    Material_Category

ORDER BY
    Average_Delay_Days DESC;




    ========================================= Material Wise GNR Performance =============================
    
    SELECT
    Material_Description,
    Material_Category,

    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN GRN_Date > Expected_GRN_Date THEN 1
        ELSE 0
    END) AS Delayed_Records,

    SUM(CASE
        WHEN GRN_Date = Expected_GRN_Date THEN 1
        ELSE 0
    END) AS On_Time_Records,

    CAST(
        AVG(CASE
            WHEN GRN_Date > Expected_GRN_Date
            THEN CAST(
                DATEDIFF(DAY, Expected_GRN_Date, GRN_Date)
                AS DECIMAL(10,2)
            )
        END)
        AS DECIMAL(10,2)
    ) AS Average_Delay_Days,

    MAX(CASE
        WHEN GRN_Date > Expected_GRN_Date
        THEN DATEDIFF(DAY, Expected_GRN_Date, GRN_Date)
    END) AS Maximum_Delay_Days,

    CAST(
        100.0 * SUM(CASE
            WHEN GRN_Date > Expected_GRN_Date THEN 1
            ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage

FROM ForgeFlow_360_Continuous_Stock

GROUP BY
    Material_Description,
    Material_Category

ORDER BY
    Average_Delay_Days DESC;


    ================================================================================================================================================================================================================================

               ================================ GRN delay vs customer delivery delay==================




               SELECT
    CASE
        WHEN GRN_Date > Expected_GRN_Date THEN 'Supplier Delayed'
        WHEN GRN_Date = Expected_GRN_Date THEN 'Supplier On Time'
        ELSE 'Supplier Early'
    END AS Supplier_GRN_Status,

    COUNT(*) AS Total_Records,

    CAST(
        AVG(CAST(
            DATEDIFF(DAY, Expected_GRN_Date, GRN_Date)
            AS DECIMAL(10,2)
        )) AS DECIMAL(10,2)
    ) AS Average_GRN_Variance_Days,

    CAST(
        AVG(CAST(Customer_Delivery_Delay_Days AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS Average_Customer_Delay_Days,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Customer_Delayed_Records,

    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Customer_Delay_Percentage

FROM ForgeFlow_360_Continuous_Stock

GROUP BY
    CASE
        WHEN GRN_Date > Expected_GRN_Date THEN 'Supplier Delayed'
        WHEN GRN_Date = Expected_GRN_Date THEN 'Supplier On Time'
        ELSE 'Supplier Early'
    END

ORDER BY Average_GRN_Variance_Days DESC;


=========================================================================================================================================================================================

    select Material_Category ,sum(Invoice_Quantity) as Total_Qty from ForgeFlow_360_Continuous_Stock group by Material_Category  order by Total_Qty desc 


    SELECT
    Vendor_Name,

    COUNT(*) AS Total_Records,

    SUM(GRN_Quantity) AS Total_GRN_Quantity,

    SUM(CASE
        WHEN GRN_Date > Expected_GRN_Date
        THEN GRN_Quantity
        ELSE 0
    END) AS Delayed_GRN_Quantity,

    CAST(
        100.0 * SUM(CASE
            WHEN GRN_Date > Expected_GRN_Date
            THEN GRN_Quantity
            ELSE 0
        END) / NULLIF(SUM(GRN_Quantity), 0)
        AS DECIMAL(5,2)
    ) AS Delayed_Quantity_Percentage

FROM ForgeFlow_360_Continuous_Stock

GROUP BY Vendor_Name

ORDER BY Delayed_Quantity_Percentage DESC;

==================================================================================================================================================================================


SELECT TOP 5 *
FROM ForgeFlow_360_Continuous_Stock;


select Material_Category,
count(*) as Total_Records,
sum(case when Customer_Delivery_Status ='Delayed' then 1 else 0 end) as Delayed_Records,
sum(GRN_Quantity) as Total_GRN_Qty from ForgeFlow_360_Continuous_Stock group by Material_Category 
order by Delayed_Records,Total_GRN_Qty desc 




SELECT
    Material_Category,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,
    SUM(GRN_Quantity) AS Total_GRN_Qty,
    CAST(
        SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Delayed_Record_Percentage
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Material_Category
ORDER BY Delayed_Records DESC;



==============================================================================================


SELECT TOP 5
    Plant_ID,
    Plant_Name,
    GRN_Quantity,
    Customer_Delivery_Status
FROM ForgeFlow_360_Continuous_Stock;



select Plant_Name,
 sum(GRN_Quantity) as Total_GRN_Qty ,
 sum(case when Customer_Delivery_Status ='Delayed' then 1 else 0 end) as Delayed_Records 
 from ForgeFlow_360_Continuous_Stock
 group by Plant_Name
  order by Total_GRN_Qty ,
  Delayed_Records desc 



  SELECT
    Plant_Name,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,
    SUM(GRN_Quantity) AS Total_GRN_Qty,
    CAST(
        SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Delayed_Record_Percentage
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Plant_Name
ORDER BY Delayed_Records DESC;


============================================================================================================================================================

SELECT TOP 10 *
FROM dbo.ForgeFlow_360_Continuous_Stock;



======================================= Supplier-wise GRN Delay Analysis ==================================


  SELECT
    Vendor_Name,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,
    SUM(GRN_Quantity) AS Total_GRN_Qty,
    CAST(
        SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Delayed_Record_Percentage
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name
ORDER BY 
Vendor_Name,
Delayed_Records DESC;

========================================= Which suppliers contribute the most to GRN delays ==============================



WITH Supplier_Delay AS
(
    SELECT
        Vendor_Name,

        COUNT(*) AS Total_Records,

        SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) AS Delayed_Records,

        SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN GRN_Quantity ELSE 0
        END) AS Delayed_GRN_Qty

    FROM ForgeFlow_360_Continuous_Stock
    GROUP BY Vendor_Name
)

SELECT
    Vendor_Name,
    Total_Records,
    Delayed_Records,
    Delayed_GRN_Qty,

    RANK() OVER (
        ORDER BY Delayed_GRN_Qty DESC
    ) AS Supplier_Rank

FROM Supplier_Delay
ORDER BY Supplier_Rank;


=============================================================== Which suppliers contribute the most to delayed GRN quantities at the Hyderabad plant?=================================

SELECT
    Vendor_Name,
    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Records,

    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN GRN_Quantity ELSE 0
    END) AS Delayed_GRN_Qty,

    CAST(
        SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Delayed_Record_Percentage

FROM ForgeFlow_360_Continuous_Stock

WHERE Plant_Name = 'Hyderabad'

GROUP BY Vendor_Name

ORDER BY Delayed_GRN_Qty DESC;


===========================================================================================================================================================================


select top 5 * from ForgeFlow_360_Continuous_Stock

  ============================ What is the production status across the dataset?========================

SELECT
    Production_Status,
    COUNT(*) AS Total_Records,
    SUM(Accepted_Quantity) AS Total_Accepted_Quantity,
    SUM(Rejected_Quantity) AS Total_Rejected_Quantity
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Production_Status
ORDER BY Total_Records DESC;

==========================================================================================================




  ================================== : What are the inspection results?==========================


  SELECT
    Finished_Good_Inspection_Result,
    COUNT(*) AS Total_Records,
    SUM(Accepted_Quantity) AS Total_Accepted_Quantity,
    SUM(Rejected_Quantity) AS Total_Rejected_Quantity
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Finished_Good_Inspection_Result
ORDER BY Total_Records DESC;



======================================================================================================================================

 =================================== Are suppliers invoicing the same quantities that were ordered?====================================


 SELECT
    Vendor_Name,
    COUNT(*) AS Total_Records,
    SUM(Po_Quantity) AS Total_PO_Quantity,
    SUM(Invoice_Quantity) AS Total_Invoice_Quantity,
    SUM(Invoice_Quantity - Po_Quantity) AS Net_Quantity_Difference,
    SUM(CASE
        WHEN Invoice_Quantity <> Po_Quantity THEN 1
        ELSE 0
    END) AS Mismatch_Records
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name
ORDER BY Mismatch_Records DESC;



=================================== Three-way quantity reconciliation =============================================================




SELECT
    Vendor_Name,
    SUM(Po_Quantity) AS Total_PO_Quantity,
    SUM(GRN_Quantity) AS Total_GRN_Quantity,
    SUM(Invoice_Quantity) AS Total_Invoice_Quantity,

    SUM(GRN_Quantity - Po_Quantity) AS PO_GRN_Difference,

    SUM(Invoice_Quantity - GRN_Quantity) AS GRN_Invoice_Difference,

    SUM(CASE
        WHEN Po_Quantity <> GRN_Quantity THEN 1
        ELSE 0
    END) AS PO_GRN_Mismatch_Records,

    SUM(CASE
        WHEN GRN_Quantity <> Invoice_Quantity THEN 1
        ELSE 0
    END) AS GRN_Invoice_Mismatch_Records

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name
ORDER BY Vendor_Name;


================================================== Invoice matching status ===========================


SELECT
    Invoice_Match_Status,
    COUNT(*) AS Total_Records,
    SUM(Po_Quantity) AS Total_PO_Quantity,
    SUM(GRN_Quantity) AS Total_GRN_Quantity,
    SUM(Invoice_Quantity) AS Total_Invoice_Quantity
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Invoice_Match_Status
ORDER BY Total_Records DESC;

======================================================= Invoice value by vendor ==============================




SELECT
    Vendor_Name,
    COUNT(*) AS Total_Records,
    SUM(Invoice_Value_INR) AS Total_Invoice_Value,
    AVG(Invoice_Value_INR) AS Average_Invoice_Value
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name
ORDER BY Total_Invoice_Value DESC;




 ========================================== Invoice value by plant  ======================================================


 SELECT
    Plant_Name,
    COUNT(*) AS Total_Records,
    SUM(Invoice_Value_INR) AS Total_Invoice_Value,
    AVG(Invoice_Value_INR) AS Average_Invoice_Value
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Plant_Name
ORDER BY Total_Invoice_Value DESC;

 ============================================================================================================================================================================================


 =============================================== Invoice value by material category ================================



 SELECT
    Material_Category,
    COUNT(*) AS Total_Records,
    SUM(Invoice_Value_INR) AS Total_Invoice_Value,
    AVG(Invoice_Value_INR) AS Average_Invoice_Value
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Material_Category
ORDER BY Total_Invoice_Value DESC;

===========================================  Stock Status Distribution ========================================================

SELECT
    Stock_Status,
    COUNT(*) AS Total_Records,
    SUM(Opening_Stock) AS Total_Opening_Stock,
    SUM(Goods_Receipt_Stock_Qty) AS Total_Goods_Received,
    SUM(Goods_Issue_Qty) AS Total_Goods_Issued,
    SUM(Closing_Stock) AS Total_Closing_Stock,
    SUM(Reorder_Level) AS Total_Reorder_Level
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Stock_Status
ORDER BY Total_Records DESC;

 =============================================  Identify actual reorder-risk records ========================================



 SELECT
    COUNT(*) AS Total_Records_Below_Reorder,
    SUM(Closing_Stock) AS Total_Closing_Stock,
    SUM(Reorder_Level) AS Total_Reorder_Level,
    SUM(Reorder_Level - Closing_Stock) AS Total_Reorder_Shortfall
FROM ForgeFlow_360_Continuous_Stock
WHERE Closing_Stock < Reorder_Level;





======================================================= Which plants have the highest inventory risk? =======================================================




SELECT
    Plant_Name,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Closing_Stock < Reorder_Level THEN 1
        ELSE 0
    END) AS Below_Reorder_Records,
    SUM(CASE
        WHEN Closing_Stock < Reorder_Level
        THEN Reorder_Level - Closing_Stock
        ELSE 0
    END) AS Total_Reorder_Shortfall
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Plant_Name
ORDER BY Total_Reorder_Shortfall DESC;


========================================================== Inventory risk by material category ==============================================


SELECT
    Material_Category,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Closing_Stock < Reorder_Level THEN 1
        ELSE 0
    END) AS Below_Reorder_Records,
    SUM(CASE
        WHEN Closing_Stock < Reorder_Level
        THEN Reorder_Level - Closing_Stock
        ELSE 0
    END) AS Total_Reorder_Shortfall
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Material_Category
ORDER BY Total_Reorder_Shortfall DESC;


=================================================================================================================================================================================================

                        ========================= Which transportation modes are used?==========================


SELECT
    Transport_Mode,
    COUNT(*) AS Total_Records,
    SUM(Invoice_Quantity) AS Total_Invoice_Quantity
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Transport_Mode
ORDER BY Total_Records DESC;




===================================================== Transporter-wise workload =============================================


SELECT
    Transporter,
    COUNT(*) AS Total_Records,
    SUM(Invoice_Quantity) AS Total_Invoice_Quantity
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Transporter
ORDER BY Total_Records DESC;



=====================================================================  : Delivery performance by transporter ======================


SELECT
    Transporter,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Deliveries,
    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Deliveries,
    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Transporter
ORDER BY Delay_Percentage DESC;


=================================================================== Delivery performance by transport mode===========================



SELECT
    Transport_Mode,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Customer_Delivery_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Deliveries,
    SUM(CASE
        WHEN Customer_Delivery_Status = 'On Time'
        THEN 1 ELSE 0
    END) AS On_Time_Deliveries,
    CAST(
        100.0 * SUM(CASE
            WHEN Customer_Delivery_Status = 'Delayed'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Delay_Percentage
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Transport_Mode
ORDER BY Delay_Percentage DESC;


========================================================================================================================================================================================================================

                                =========================== Quality Defect Analysis ==============================

 SELECT
    Finished_Good_Inspection_Result,
    COUNT(*) AS Total_Records,
    SUM(Defect_Quantity) AS Total_Defect_Quantity,
    CAST(
        AVG(CAST(Defect_Rate_Percent AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS Average_Defect_Rate
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Finished_Good_Inspection_Result
ORDER BY Total_Defect_Quantity DESC;


=============================================== Goods Receipt Quantity by Plant ===============================================


SELECT
    Plant_Name,
    COUNT(*) AS Total_Records,
    SUM(Goods_Receipt_Stock_Qty) AS Total_Goods_Receipt_Qty
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Plant_Name
ORDER BY Total_Goods_Receipt_Qty DESC;



========================================================= Dispatch Data Validation ==========================================

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Dispatch_No) AS Unique_Dispatches,
    MIN(Dispatch_Date) AS First_Dispatch_Date,
    MAX(Dispatch_Date) AS Last_Dispatch_Date
FROM ForgeFlow_360_Continuous_Stock;


=========================================================================================================================================================================================



                           =================================== Monthly Dispatch Trend ================================


 SELECT
    YEAR(Dispatch_Date) AS Dispatch_Year,
    MONTH(Dispatch_Date) AS Dispatch_Month,
    COUNT(Dispatch_No) AS Total_Dispatches
FROM ForgeFlow_360_Continuous_Stock
GROUP BY
    YEAR(Dispatch_Date),
    MONTH(Dispatch_Date)
ORDER BY
    Dispatch_Year,
    Dispatch_Month;

    =============================================================================================================================================================================================================


    ============================== Data Validation ===================


    SELECT
    COUNT(*) AS Total_Records
FROM ForgeFlow_360_Continuous_Stock;



 ========================================= Duplicate Records ====================

 SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT CONCAT_WS('|',
      
        Material_Category,
        Vendor_Name,
        Plant_Name,
        Dispatch_No
    )) AS Unique_Keys
FROM ForgeFlow_360_Continuous_Stock;


===============================================================================================================================




                                       ============================ Missing Values =================================


  SELECT
    COUNT(*) AS Total_Records,

    SUM(CASE WHEN Material_Category IS NULL THEN 1 ELSE 0 END) AS Missing_Material,
    SUM(CASE WHEN Vendor_Name IS NULL THEN 1 ELSE 0 END) AS Missing_Vendor,
    SUM(CASE WHEN Plant_Name IS NULL THEN 1 ELSE 0 END) AS Missing_Plant,
    SUM(CASE WHEN Dispatch_No IS NULL THEN 1 ELSE 0 END) AS Missing_Dispatch,
    SUM(CASE WHEN Dispatch_Date IS NULL THEN 1 ELSE 0 END) AS Missing_Dispatch_Date
FROM ForgeFlow_360_Continuous_Stock;


================================================================= Validate status values ===================================



SELECT 'Production Status' AS Status_Field,
       Production_Status AS Status_Value,
       COUNT(*) AS Record_Count
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Production_Status

UNION ALL

SELECT 'Inspection Result',
       Finished_Good_Inspection_Result,
       COUNT(*)
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Finished_Good_Inspection_Result

UNION ALL

SELECT 'Stock Status',
       Stock_Status,
       COUNT(*)
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Stock_Status

UNION ALL

SELECT 'Delivery Status',
       Customer_Delivery_Status,
       COUNT(*)
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Customer_Delivery_Status

ORDER BY Status_Field, Status_Value;


=========================================================================================================================================================================================

                                            ========================== Date validation ==============================



  SELECT
    COUNT(*) AS Total_Records,

    SUM(CASE WHEN PO_Date IS NULL
        THEN 1 ELSE 0 END) AS Missing_PO_Date,

    SUM(CASE WHEN GRN_Date IS NULL
        THEN 1 ELSE 0 END) AS Missing_GRN_Date,

    SUM(CASE WHEN Production_Start_Date IS NULL
        THEN 1 ELSE 0 END) AS Missing_Production_Start,

    SUM(CASE WHEN Dispatch_Date IS NULL
        THEN 1 ELSE 0 END) AS Missing_Dispatch_Date,

    SUM(CASE WHEN GRN_Date < PO_Date
        THEN 1 ELSE 0 END) AS GRN_Before_PO,

    SUM(CASE WHEN Production_Start_Date < GRN_Date
        THEN 1 ELSE 0 END) AS Production_Before_GRN,

    SUM(CASE WHEN Dispatch_Date < Production_Start_Date
        THEN 1 ELSE 0 END) AS Dispatch_Before_Production

FROM ForgeFlow_360_Continuous_Stock;



=============================================================================================================================================================================



                                   ============================== Quantity validation =========================================



  SELECT
    SUM(CASE WHEN PO_Quantity < 0 THEN 1 ELSE 0 END) AS Negative_PO_Qty,
    SUM(CASE WHEN GRN_Quantity < 0 THEN 1 ELSE 0 END) AS Negative_GRN_Qty,
    SUM(CASE WHEN Invoice_Quantity < 0 THEN 1 ELSE 0 END) AS Negative_Invoice_Qty,
    SUM(CASE WHEN Actual_Production_Qty < 0 THEN 1 ELSE 0 END) AS Negative_Production_Qty,
    SUM(CASE WHEN Accepted_Quantity < 0 THEN 1 ELSE 0 END) AS Negative_Accepted_Qty,
    SUM(CASE WHEN Rejected_Quantity < 0 THEN 1 ELSE 0 END) AS Negative_Rejected_Qty,
    SUM(CASE WHEN Closing_Stock < 0 THEN 1 ELSE 0 END) AS Negative_Closing_Stock
FROM ForgeFlow_360_Continuous_Stock;



=======================================================  Production quantity reconciliation ======================================



SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Actual_Production_Qty =
             Accepted_Quantity + Rejected_Quantity
        THEN 1 ELSE 0
    END) AS Reconciled_Records,
    SUM(CASE
        WHEN Actual_Production_Qty <>
             Accepted_Quantity + Rejected_Quantity
        THEN 1 ELSE 0
    END) AS Mismatch_Records
FROM ForgeFlow_360_Continuous_Stock;



===================================================  Investigate production quantities  ======================




SELECT TOP 10
    PO_Quantity,
    Actual_Production_Qty,
    Accepted_Quantity,
    Rejected_Quantity,
    Accepted_Quantity + Rejected_Quantity
        AS Accepted_Rejected_Total,
    Actual_Production_Qty -
        (Accepted_Quantity + Rejected_Quantity)
        AS Quantity_Difference
FROM ForgeFlow_360_Continuous_Stock
ORDER BY Quantity_Difference DESC;




===============================================  Check production vs inspected quantity across all records =============================================



SELECT
    CASE
        WHEN Actual_Production_Qty >
             Accepted_Quantity + Rejected_Quantity
            THEN 'Production Greater'
        WHEN Actual_Production_Qty =
             Accepted_Quantity + Rejected_Quantity
            THEN 'Quantities Equal'
        WHEN Actual_Production_Qty <
             Accepted_Quantity + Rejected_Quantity
            THEN 'Inspection Greater'
        ELSE 'Missing Value'
    END AS Reconciliation_Status,

    COUNT(*) AS Total_Records,

    SUM(Actual_Production_Qty) AS Production_Qty,

    SUM(Accepted_Quantity + Rejected_Quantity)
        AS Inspected_Qty,

    SUM(Actual_Production_Qty -
        (Accepted_Quantity + Rejected_Quantity))
        AS Quantity_Difference

FROM ForgeFlow_360_Continuous_Stock
GROUP BY
    CASE
        WHEN Actual_Production_Qty >
             Accepted_Quantity + Rejected_Quantity
            THEN 'Production Greater'
        WHEN Actual_Production_Qty =
             Accepted_Quantity + Rejected_Quantity
            THEN 'Quantities Equal'
        WHEN Actual_Production_Qty <
             Accepted_Quantity + Rejected_Quantity
            THEN 'Inspection Greater'
        ELSE 'Missing Value'
    END;




    ========================================================  Investigate the 189 records ======================


    SELECT TOP 10
    PO_Quantity,
    Actual_Production_Qty,
    Accepted_Quantity,
    Rejected_Quantity,
    Accepted_Quantity + Rejected_Quantity
        AS Inspected_Qty,
    (Accepted_Quantity + Rejected_Quantity)
        - Actual_Production_Qty AS Excess_Inspection_Qty
FROM ForgeFlow_360_Continuous_Stock
WHERE Accepted_Quantity + Rejected_Quantity
      > Actual_Production_Qty
ORDER BY Excess_Inspection_Qty DESC;



===================================================================   Investigate production status and inspection result ===============================================

SELECT
    Production_Status,
    Finished_Good_Inspection_Result,
    COUNT(*) AS Total_Records,
    SUM(PO_Quantity) AS Total_PO_Qty,
    SUM(Actual_Production_Qty) AS Actual_Production,
    SUM(Accepted_Quantity) AS Accepted_Qty,
    SUM(Rejected_Quantity) AS Rejected_Qty
FROM ForgeFlow_360_Continuous_Stock
GROUP BY
    Production_Status,
    Finished_Good_Inspection_Result
ORDER BY Production_Status, Finished_Good_Inspection_Result;



======================================================================================================================================================================================================================






SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    NUMERIC_PRECISION,
    NUMERIC_SCALE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'ForgeFlow_360_Continuous_Stock'
ORDER BY ORDINAL_POSITION;



SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Plant_ID <> FLOOR(Plant_ID)
        THEN 1 ELSE 0
    END) AS Plant_ID_Decimal_Records,
    SUM(CASE
        WHEN Material_ID <> FLOOR(Material_ID)
        THEN 1 ELSE 0
    END) AS Material_ID_Decimal_Records
FROM ForgeFlow_360_Continuous_Stock;










SELECT
    MAX(PO_Quantity) AS Max_PO_Quantity,
    MAX(GRN_Quantity) AS Max_GRN_Quantity,
    MAX(Invoice_Quantity) AS Max_Invoice_Quantity,
    MAX(Actual_Production_Qty) AS Max_Actual_Production,
    MAX(Planned_Production_Qty) AS Max_Planned_Production,
    MAX(Rejected_Quantity) AS Max_Rejected_Quantity,
    MAX(Defect_Quantity) AS Max_Defect_Quantity,
    MAX(Supplier_Lead_Time_Days) AS Max_Supplier_Lead_Time,
    MAX(Customer_Delivery_Delay_Days) AS Max_Delivery_Delay
FROM ForgeFlow_360_Continuous_Stock;




SELECT
    SUM(CASE WHEN PO_Unit_Price_INR < 0 THEN 1 ELSE 0 END) AS Negative_PO_Unit_Price,
    SUM(CASE WHEN PO_Value_INR < 0 THEN 1 ELSE 0 END) AS Negative_PO_Value,
    SUM(CASE WHEN Invoice_Value_INR < 0 THEN 1 ELSE 0 END) AS Negative_Invoice_Value,
    SUM(CASE WHEN Freight_Cost_INR < 0 THEN 1 ELSE 0 END) AS Negative_Freight_Cost
FROM ForgeFlow_360_Continuous_Stock;





SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN ABS(
                PO_Value_INR -
                (PO_Quantity * PO_Unit_Price_INR)
            ) < 0.01
            THEN 1
            ELSE 0
        END
    ) AS Reconciled_Records,
    SUM(
        CASE
            WHEN ABS(
                PO_Value_INR -
                (PO_Quantity * PO_Unit_Price_INR)
            ) >= 0.01
            THEN 1
            ELSE 0
        END
    ) AS Mismatch_Records
FROM ForgeFlow_360_Continuous_Stock;







SELECT TOP 10
    Record_ID,
    PO_Quantity,
    PO_Unit_Price_INR,
    PO_Value_INR,
    (PO_Quantity * PO_Unit_Price_INR) AS Calculated_PO_Value,
    (PO_Value_INR -
        (PO_Quantity * PO_Unit_Price_INR)) AS Difference
FROM ForgeFlow_360_Continuous_Stock
WHERE ABS(
    PO_Value_INR -
    (PO_Quantity * PO_Unit_Price_INR)
) >= 0.01
ORDER BY ABS(
    PO_Value_INR -
    (PO_Quantity * PO_Unit_Price_INR)
) DESC;






SELECT
    COUNT(*) AS Mismatch_Records,
    MIN(ABS(PO_Value_INR -
        (PO_Quantity * PO_Unit_Price_INR))) AS Minimum_Difference,
    MAX(ABS(PO_Value_INR -
        (PO_Quantity * PO_Unit_Price_INR))) AS Maximum_Difference,
    AVG(ABS(PO_Value_INR -
        (PO_Quantity * PO_Unit_Price_INR))) AS Average_Difference,
    SUM(CASE
        WHEN ABS(PO_Value_INR -
            (PO_Quantity * PO_Unit_Price_INR)) <= 1
        THEN 1 ELSE 0
    END) AS Difference_Within_1_Rupee,
    SUM(CASE
        WHEN ABS(PO_Value_INR -
            (PO_Quantity * PO_Unit_Price_INR)) > 1
        THEN 1 ELSE 0
    END) AS Difference_Above_1_Rupee
FROM ForgeFlow_360_Continuous_Stock
WHERE ABS(
    PO_Value_INR -
    (PO_Quantity * PO_Unit_Price_INR)
) >= 0.01;







SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN CAST(PO_Value_INR AS DECIMAL(18,2)) =
                 CAST(
                     PO_Quantity * PO_Unit_Price_INR
                     AS DECIMAL(18,2)
                 )
            THEN 1 ELSE 0
        END
    ) AS Reconciled_After_Rounding,
    SUM(
        CASE
            WHEN CAST(PO_Value_INR AS DECIMAL(18,2)) <>
                 CAST(
                     PO_Quantity * PO_Unit_Price_INR
                     AS DECIMAL(18,2)
                 )
            THEN 1 ELSE 0
        END
    ) AS Remaining_Mismatches
FROM ForgeFlow_360_Continuous_Stock;



SELECT TOP 5
    Record_ID,
    PO_Quantity,
    CAST(PO_Unit_Price_INR AS DECIMAL(18,2)) AS Unit_Price,
    CAST(PO_Value_INR AS DECIMAL(18,2)) AS Stored_PO_Value,
    CAST(
        PO_Quantity * PO_Unit_Price_INR
        AS DECIMAL(18,2)
    ) AS Calculated_PO_Value,
    CAST(
        PO_Value_INR -
        (PO_Quantity * PO_Unit_Price_INR)
        AS DECIMAL(18,2)
    ) AS Difference
FROM ForgeFlow_360_Continuous_Stock
ORDER BY ABS(
    PO_Value_INR -
    (PO_Quantity * PO_Unit_Price_INR)
) DESC;






SELECT
    CASE
        WHEN PO_Value_INR >
             PO_Quantity * PO_Unit_Price_INR
            THEN 'Stored Value Higher'
        WHEN PO_Value_INR <
             PO_Quantity * PO_Unit_Price_INR
            THEN 'Stored Value Lower'
        ELSE 'Equal'
    END AS Difference_Type,
    COUNT(*) AS Record_Count,
    AVG(ABS(
        PO_Value_INR -
        (PO_Quantity * PO_Unit_Price_INR)
    )) AS Average_Absolute_Difference
FROM ForgeFlow_360_Continuous_Stock
GROUP BY
    CASE
        WHEN PO_Value_INR >
             PO_Quantity * PO_Unit_Price_INR
            THEN 'Stored Value Higher'
        WHEN PO_Value_INR <
             PO_Quantity * PO_Unit_Price_INR
            THEN 'Stored Value Lower'
        ELSE 'Equal'
    END;





    SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN Production_End_Date < Production_Start_Date
            THEN 1 ELSE 0
        END
    ) AS Invalid_Production_Date_Records,
    SUM(
        CASE
            WHEN Production_End_Date >= Production_Start_Date
            THEN 1 ELSE 0
        END
    ) AS Valid_Production_Date_Records
FROM ForgeFlow_360_Continuous_Stock;




SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN Actual_Production_Qty > Planned_Production_Qty
            THEN 1 ELSE 0
        END
    ) AS Actual_Above_Planned,
    SUM(
        CASE
            WHEN Actual_Production_Qty = Planned_Production_Qty
            THEN 1 ELSE 0
        END
    ) AS Actual_Equals_Planned,
    SUM(
        CASE
            WHEN Actual_Production_Qty < Planned_Production_Qty
            THEN 1 ELSE 0
        END
    ) AS Actual_Below_Planned
FROM ForgeFlow_360_Continuous_Stock;



SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN Accepted_Quantity + Rejected_Quantity <= GRN_Quantity
            THEN 1 ELSE 0
        END
    ) AS Valid_Records,
    SUM(
        CASE
            WHEN Accepted_Quantity + Rejected_Quantity > GRN_Quantity
            THEN 1 ELSE 0
        END
    ) AS Exceeding_Records
FROM ForgeFlow_360_Continuous_Stock;






SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN Closing_Stock =
                 Opening_Stock +
                 Goods_Receipt_Stock_Qty -
                 Goods_Issue_Qty
            THEN 1 ELSE 0
        END
    ) AS Reconciled_Records,
    SUM(
        CASE
            WHEN Closing_Stock <>
                 Opening_Stock +
                 Goods_Receipt_Stock_Qty -
                 Goods_Issue_Qty
            THEN 1 ELSE 0
        END
    ) AS Mismatch_Records
FROM ForgeFlow_360_Continuous_Stock;







SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN Closing_Stock < Reorder_Level
                 AND Stock_Status = 'Below Reorder Level'
            THEN 1
            WHEN Closing_Stock >= Reorder_Level
                 AND Stock_Status = 'Adequate'
            THEN 1
            ELSE 0
        END
    ) AS Correct_Status_Records,
    SUM(
        CASE
            WHEN NOT (
                (Closing_Stock < Reorder_Level
                 AND Stock_Status = 'Below Reorder Level')
                OR
                (Closing_Stock >= Reorder_Level
                 AND Stock_Status = 'Adequate')
            )
            THEN 1 ELSE 0
        END
    ) AS Incorrect_Status_Records
FROM ForgeFlow_360_Continuous_Stock;





SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN Defect_Quantity <= Rejected_Quantity
            THEN 1 ELSE 0
        END
    ) AS Valid_Records,
    SUM(
        CASE
            WHEN Defect_Quantity > Rejected_Quantity
            THEN 1 ELSE 0
        END
    ) AS Exceeding_Records
FROM ForgeFlow_360_Continuous_Stock;





SELECT TOP 10
    Record_ID,
    Rejected_Quantity,
    Defect_Quantity,
    Defect_Quantity - Rejected_Quantity AS Difference,
    Finished_Good_Inspection_Result
FROM ForgeFlow_360_Continuous_Stock
WHERE Defect_Quantity > Rejected_Quantity
ORDER BY Difference DESC;





SELECT TOP 10
    Record_ID,
    Actual_Production_Qty,
    Defect_Quantity,
    Defect_Rate_Percent,
    CAST(
        Defect_Quantity * 100.0 /
        NULLIF(Actual_Production_Qty, 0)
        AS DECIMAL(10,2)
    ) AS Calculated_Defect_Rate,
    CAST(
        Defect_Rate_Percent -
        (Defect_Quantity * 100.0 /
         NULLIF(Actual_Production_Qty, 0))
        AS DECIMAL(10,2)
    ) AS Rate_Difference
FROM ForgeFlow_360_Continuous_Stock
WHERE Actual_Production_Qty > 0
ORDER BY Record_ID;


SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN ROUND(Defect_Rate_Percent, 2) =
                 ROUND(
                     Defect_Quantity * 100.0 /
                     NULLIF(Actual_Production_Qty, 0),
                     2
                 )
            THEN 1 ELSE 0
        END
    ) AS Matching_Records,
    SUM(
        CASE
            WHEN ROUND(Defect_Rate_Percent, 2) <>
                 ROUND(
                     Defect_Quantity * 100.0 /
                     NULLIF(Actual_Production_Qty, 0),
                     2
                 )
            THEN 1 ELSE 0
        END
    ) AS Mismatching_Records
FROM ForgeFlow_360_Continuous_Stock
WHERE Actual_Production_Qty > 0;




SELECT
    Record_ID,
    Actual_Production_Qty,
    Defect_Quantity,
    Defect_Rate_Percent AS Stored_Defect_Rate,
    CAST(
        Defect_Quantity * 100.0 /
        NULLIF(Actual_Production_Qty, 0)
        AS DECIMAL(10,2)
    ) AS Calculated_Defect_Rate,
    CAST(
        Defect_Rate_Percent -
        (Defect_Quantity * 100.0 /
         NULLIF(Actual_Production_Qty, 0))
        AS DECIMAL(10,2)
    ) AS Rate_Difference
FROM ForgeFlow_360_Continuous_Stock
WHERE Actual_Production_Qty > 0
  AND ROUND(Defect_Rate_Percent, 2) <>
      ROUND(
          Defect_Quantity * 100.0 /
          NULLIF(Actual_Production_Qty, 0),
          2
      );


      SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN Customer_Delivery_Delay_Days =
                 CASE
                     WHEN Actual_Customer_Delivery_Date >
                          Promised_Customer_Delivery_Date
                     THEN DATEDIFF(
                         DAY,
                         Promised_Customer_Delivery_Date,
                         Actual_Customer_Delivery_Date
                     )
                     ELSE 0
                 END
            THEN 1 ELSE 0
        END
    ) AS Matching_Records,
    SUM(
        CASE
            WHEN Customer_Delivery_Delay_Days <>
                 CASE
                     WHEN Actual_Customer_Delivery_Date >
                          Promised_Customer_Delivery_Date
                     THEN DATEDIFF(
                         DAY,
                         Promised_Customer_Delivery_Date,
                         Actual_Customer_Delivery_Date
                     )
                     ELSE 0
                 END
            THEN 1 ELSE 0
        END
    ) AS Mismatching_Records
FROM ForgeFlow_360_Continuous_Stock;






SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN Actual_Customer_Delivery_Date >
                 Promised_Customer_Delivery_Date
                 AND Customer_Delivery_Status = 'Delayed'
            THEN 1
            WHEN Actual_Customer_Delivery_Date <=
                 Promised_Customer_Delivery_Date
                 AND Customer_Delivery_Status = 'On Time'
            THEN 1
            ELSE 0
        END
    ) AS Matching_Records,
    SUM(
        CASE
            WHEN NOT (
                (Actual_Customer_Delivery_Date >
                 Promised_Customer_Delivery_Date
                 AND Customer_Delivery_Status = 'Delayed')
                OR
                (Actual_Customer_Delivery_Date <=
                 Promised_Customer_Delivery_Date
                 AND Customer_Delivery_Status = 'On Time')
            )
            THEN 1 ELSE 0
        END
    ) AS Mismatching_Records
FROM ForgeFlow_360_Continuous_Stock;




SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN GRN_Date <= Expected_GRN_Date
                 AND Supplier_On_Time = 1
            THEN 1
            WHEN GRN_Date > Expected_GRN_Date
                 AND Supplier_On_Time = 0
            THEN 1
            ELSE 0
        END
    ) AS Matching_Records,
    SUM(
        CASE
            WHEN NOT (
                (GRN_Date <= Expected_GRN_Date
                 AND Supplier_On_Time = 1)
                OR
                (GRN_Date > Expected_GRN_Date
                 AND Supplier_On_Time = 0)
            )
            THEN 1 ELSE 0
        END
    ) AS Mismatching_Records
FROM ForgeFlow_360_Continuous_Stock;






SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN Supplier_Lead_Time_Days =
                 DATEDIFF(DAY, PO_Date, GRN_Date)
            THEN 1 ELSE 0
        END
    ) AS Matching_Records,
    SUM(
        CASE
            WHEN Supplier_Lead_Time_Days <>
                 DATEDIFF(DAY, PO_Date, GRN_Date)
            THEN 1 ELSE 0
        END
    ) AS Mismatching_Records
FROM ForgeFlow_360_Continuous_Stock;



SELECT TOP 10
    Record_ID,
    Production_Start_Date,
    Production_End_Date,
    DATEDIFF(
        DAY,
        Production_Start_Date,
        Production_End_Date
    ) AS Production_Duration_Days,
    Production_Status
FROM ForgeFlow_360_Continuous_Stock
ORDER BY Production_Duration_Days DESC;






SELECT
    COUNT(*) AS Total_Records,
    MIN(DATEDIFF(
        DAY,
        Production_Start_Date,
        Production_End_Date
    )) AS Minimum_Duration_Days,
    MAX(DATEDIFF(
        DAY,
        Production_Start_Date,
        Production_End_Date
    )) AS Maximum_Duration_Days,
    AVG(CAST(
        DATEDIFF(
            DAY,
            Production_Start_Date,
            Production_End_Date
        ) AS DECIMAL(10,2)
    )) AS Average_Duration_Days
FROM ForgeFlow_360_Continuous_Stock;














SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN Freight_Cost_INR = 0 THEN 1
            ELSE 0
        END
    ) AS Zero_Freight_Cost_Records,
    SUM(
        CASE
            WHEN Freight_Cost_INR > 0 THEN 1
            ELSE 0
        END
    ) AS Positive_Freight_Cost_Records
FROM ForgeFlow_360_Continuous_Stock;





SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN ABS(
                Invoice_Value_INR -
                (Invoice_Quantity * PO_Unit_Price_INR)
            ) < 0.01
            THEN 1 ELSE 0
        END
    ) AS Matching_Records,
    SUM(
        CASE
            WHEN ABS(
                Invoice_Value_INR -
                (Invoice_Quantity * PO_Unit_Price_INR)
            ) >= 0.01
            THEN 1 ELSE 0
        END
    ) AS Mismatching_Records
FROM ForgeFlow_360_Continuous_Stock;




SELECT TOP 10
    Record_ID,
    Invoice_Quantity,
    PO_Unit_Price_INR,
    Invoice_Value_INR,
    CAST(
        Invoice_Quantity * PO_Unit_Price_INR
        AS DECIMAL(18,2)
    ) AS Calculated_Invoice_Value,
    CAST(
        Invoice_Value_INR -
        (Invoice_Quantity * PO_Unit_Price_INR)
        AS DECIMAL(18,2)
    ) AS Difference
FROM ForgeFlow_360_Continuous_Stock
WHERE ABS(
    Invoice_Value_INR -
    (Invoice_Quantity * PO_Unit_Price_INR)
) >= 0.01
ORDER BY ABS(
    Invoice_Value_INR -
    (Invoice_Quantity * PO_Unit_Price_INR)
) DESC;







SELECT
    COUNT(*) AS Total_Records,

    CAST(
        MIN(ABS(Invoice_Value_INR -
        (Invoice_Quantity * PO_Unit_Price_INR)))
        AS DECIMAL(18,4)
    ) AS Minimum_Absolute_Difference,

    CAST(
        MAX(ABS(Invoice_Value_INR -
        (Invoice_Quantity * PO_Unit_Price_INR)))
        AS DECIMAL(18,4)
    ) AS Maximum_Absolute_Difference,

    CAST(
        AVG(ABS(Invoice_Value_INR -
        (Invoice_Quantity * PO_Unit_Price_INR)))
        AS DECIMAL(18,4)
    ) AS Average_Absolute_Difference,

    SUM(CASE
        WHEN Invoice_Value_INR >
             Invoice_Quantity * PO_Unit_Price_INR
        THEN 1 ELSE 0
    END) AS Stored_Value_Higher,

    SUM(CASE
        WHEN Invoice_Value_INR <
             Invoice_Quantity * PO_Unit_Price_INR
        THEN 1 ELSE 0
    END) AS Stored_Value_Lower

FROM ForgeFlow_360_Continuous_Stock;






SELECT
    Invoice_Match_Status,
    COUNT(*) AS Total_Records,

    CAST(
        SUM(Invoice_Value_INR)
        AS DECIMAL(18,2)
    ) AS Total_Invoice_Value,

    CAST(
        AVG(ABS(
            Invoice_Value_INR -
            (Invoice_Quantity * PO_Unit_Price_INR)
        ))
        AS DECIMAL(18,4)
    ) AS Average_Absolute_Difference,

    SUM(
        CASE
            WHEN ABS(
                Invoice_Value_INR -
                (Invoice_Quantity * PO_Unit_Price_INR)
            ) >= 0.01
            THEN 1 ELSE 0
        END
    ) AS Mismatch_Records

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Invoice_Match_Status
ORDER BY Invoice_Match_Status;







SELECT TOP 10
    Record_ID,
    Invoice_Quantity,
    PO_Unit_Price_INR,
    Invoice_Value_INR,

    CAST(
        Invoice_Value_INR / NULLIF(Invoice_Quantity, 0)
        AS DECIMAL(18,4)
    ) AS Implied_Invoice_Unit_Price,

    CAST(
        (Invoice_Value_INR / NULLIF(Invoice_Quantity, 0))
        - PO_Unit_Price_INR
        AS DECIMAL(18,4)
    ) AS Unit_Price_Difference

FROM ForgeFlow_360_Continuous_Stock
WHERE Invoice_Quantity > 0
ORDER BY ABS(
    (Invoice_Value_INR / NULLIF(Invoice_Quantity, 0))
    - PO_Unit_Price_INR
) DESC;



SELECT
    COUNT(*) AS Total_Records,

    CAST(
        MIN(
            ABS(
                (Invoice_Value_INR / NULLIF(Invoice_Quantity, 0))
                - PO_Unit_Price_INR
            )
        ) AS DECIMAL(18,6)
    ) AS Minimum_Unit_Price_Difference,

    CAST(
        MAX(
            ABS(
                (Invoice_Value_INR / NULLIF(Invoice_Quantity, 0))
                - PO_Unit_Price_INR
            )
        ) AS DECIMAL(18,6)
    ) AS Maximum_Unit_Price_Difference,

    CAST(
        AVG(
            ABS(
                (Invoice_Value_INR / NULLIF(Invoice_Quantity, 0))
                - PO_Unit_Price_INR
            )
        ) AS DECIMAL(18,6)
    ) AS Average_Unit_Price_Difference

FROM ForgeFlow_360_Continuous_Stock
WHERE Invoice_Quantity > 0;



SELECT
    COUNT(*) AS Total_Records,

    SUM(
        CASE
            WHEN ABS(
                Invoice_Value_INR -
                (
                    Invoice_Quantity *
                    ROUND(PO_Unit_Price_INR, 2)
                )
            ) < 0.01
            THEN 1 ELSE 0
        END
    ) AS Matching_Records,

    SUM(
        CASE
            WHEN ABS(
                Invoice_Value_INR -
                (
                    Invoice_Quantity *
                    ROUND(PO_Unit_Price_INR, 2)
                )
            ) >= 0.01
            THEN 1 ELSE 0
        END
    ) AS Mismatching_Records

FROM ForgeFlow_360_Continuous_Stock;






SELECT
    Transport_Mode,
    COUNT(*) AS Total_Records,
    CAST(SUM(Freight_Cost_INR) AS DECIMAL(18,2)) AS Total_Freight_Cost,
    CAST(AVG(Freight_Cost_INR) AS DECIMAL(18,2)) AS Average_Freight_Cost,
    CAST(MIN(Freight_Cost_INR) AS DECIMAL(18,2)) AS Minimum_Freight_Cost,
    CAST(MAX(Freight_Cost_INR) AS DECIMAL(18,2)) AS Maximum_Freight_Cost
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Transport_Mode
ORDER BY Average_Freight_Cost DESC;




SELECT TOP 10
    Record_ID,
    Dispatch_No,
    Transport_Mode,
    Transporter,
    Freight_Cost_INR,
    Invoice_Quantity,
    Plant_Name,
    Vendor_City
FROM ForgeFlow_360_Continuous_Stock
ORDER BY Freight_Cost_INR DESC;








SELECT TOP 10
    Record_ID,
    Transport_Mode,
    Transporter,
    Invoice_Quantity,
    Freight_Cost_INR,

    CAST(
        Freight_Cost_INR / NULLIF(Invoice_Quantity, 0)
        AS DECIMAL(18,2)
    ) AS Freight_Cost_Per_Unit

FROM ForgeFlow_360_Continuous_Stock
ORDER BY Freight_Cost_Per_Unit DESC;



SELECT
    Transport_Mode,
    COUNT(*) AS Total_Records,

    CAST(
        AVG(Freight_Cost_INR / NULLIF(Invoice_Quantity, 0))
        AS DECIMAL(18,2)
    ) AS Average_Freight_Cost_Per_Unit,

    CAST(
        MIN(Freight_Cost_INR / NULLIF(Invoice_Quantity, 0))
        AS DECIMAL(18,2)
    ) AS Minimum_Cost_Per_Unit,

    CAST(
        MAX(Freight_Cost_INR / NULLIF(Invoice_Quantity, 0))
        AS DECIMAL(18,2)
    ) AS Maximum_Cost_Per_Unit

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Transport_Mode
ORDER BY Average_Freight_Cost_Per_Unit DESC;



SELECT
    Transporter,
    COUNT(*) AS Total_Records,

    CAST(
        AVG(Freight_Cost_INR)
        AS DECIMAL(18,2)
    ) AS Average_Freight_Cost,

    CAST(
        AVG(Freight_Cost_INR / NULLIF(Invoice_Quantity, 0))
        AS DECIMAL(18,2)
    ) AS Average_Freight_Cost_Per_Unit

FROM ForgeFlow_360_Continuous_Stock
GROUP BY Transporter
ORDER BY Average_Freight_Cost_Per_Unit DESC;








SELECT
    Transporter,
    Transport_Mode,
    COUNT(*) AS Total_Records,

    CAST(
        AVG(Freight_Cost_INR / NULLIF(Invoice_Quantity, 0))
        AS DECIMAL(18,2)
    ) AS Average_Freight_Cost_Per_Unit

FROM ForgeFlow_360_Continuous_Stock
GROUP BY
    Transporter,
    Transport_Mode
ORDER BY
    Transport_Mode,
    Average_Freight_Cost_Per_Unit DESC;








    SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN Dispatch_No IS NULL
                 OR LTRIM(RTRIM(Dispatch_No)) = ''
            THEN 1 ELSE 0
        END
    ) AS Missing_Dispatch_Numbers
FROM ForgeFlow_360_Continuous_Stock;


========================================================================================================================================================================================================



                 ==================================== Subqueries ===============================================

SELECT AVG(Invoice_Value_INR)
FROM ForgeFlow_360_Continuous_Stock;




SELECT
    Record_ID,
    Vendor_Name,
    Invoice_Value_INR
FROM ForgeFlow_360_Continuous_Stock
WHERE Invoice_Value_INR >
(
    SELECT AVG(Invoice_Value_INR)
    FROM ForgeFlow_360_Continuous_Stock
)
ORDER BY Invoice_Value_INR DESC;




==================================================== Subquery with IN =============================






SELECT
    Record_ID,
    Vendor_Name,
    Invoice_Value_INR
FROM ForgeFlow_360_Continuous_Stock
WHERE Vendor_Name IN
(
    SELECT Vendor_Name
    FROM ForgeFlow_360_Continuous_Stock
    GROUP BY Vendor_Name
    HAVING AVG(Invoice_Value_INR) >
    (
        SELECT AVG(Invoice_Value_INR)
        FROM ForgeFlow_360_Continuous_Stock
    )
)
ORDER BY Vendor_Name, Invoice_Value_INR DESC;




SELECT
    T1.Record_ID,
    T1.Vendor_Name,
    T1.Invoice_Value_INR
FROM ForgeFlow_360_Continuous_Stock T1
WHERE T1.Invoice_Value_INR >
(
    SELECT AVG(T2.Invoice_Value_INR)
    FROM ForgeFlow_360_Continuous_Stock T2
    WHERE T2.Vendor_Name = T1.Vendor_Name
)
ORDER BY
    T1.Vendor_Name,
    T1.Invoice_Value_INR DESC;


    ==========================================================================================================================




    SELECT
    T1.Record_ID,
    T1.Vendor_Name,
    T1.GRN_Date,
    T1.Expected_GRN_Date,
    T1.Supplier_On_Time
FROM ForgeFlow_360_Continuous_Stock T1
WHERE EXISTS
(
    SELECT 1
    FROM ForgeFlow_360_Continuous_Stock T2
    WHERE T2.Vendor_Name = T1.Vendor_Name
      AND T2.Supplier_On_Time = 0
)
ORDER BY
    T1.Vendor_Name,
    T1.GRN_Date;

    ============================================================================================================================================================================================



    SELECT DISTINCT
    T1.Vendor_Name
FROM ForgeFlow_360_Continuous_Stock T1
WHERE NOT EXISTS
(
    SELECT 1
    FROM ForgeFlow_360_Continuous_Stock T2
    WHERE T2.Vendor_Name = T1.Vendor_Name
      AND T2.Supplier_On_Time = 0
);

SELECT
    Record_ID,
    Vendor_Name,
    Invoice_Value_INR
FROM ForgeFlow_360_Continuous_Stock
WHERE Invoice_Value_INR > ANY
(
    SELECT AVG(Invoice_Value_INR)
    FROM ForgeFlow_360_Continuous_Stock
    GROUP BY Vendor_Name
)
ORDER BY Invoice_Value_INR DESC;




SELECT
    Record_ID,
    Vendor_Name,
    Invoice_Value_INR
FROM ForgeFlow_360_Continuous_Stock
WHERE Invoice_Value_INR > ALL
(
    SELECT AVG(Invoice_Value_INR)
    FROM ForgeFlow_360_Continuous_Stock
    GROUP BY Vendor_Name
)
ORDER BY Invoice_Value_INR DESC;

==================================================================================================================================================================================================================================


==================================== Window Functions — Lesson 1 ====================================================



SELECT
    Record_ID,
    Vendor_Name,
    Invoice_Value_INR,
    AVG(Invoice_Value_INR) OVER (
        PARTITION BY Vendor_Name
    ) AS Vendor_Avg_Invoice_Value
FROM ForgeFlow_360_Continuous_Stock
ORDER BY
    Vendor_Name,
    Invoice_Value_INR DESC;


======================================================================= Window Functions — Lesson 2: ROW_NUMBER() ===========================





SELECT
    Record_ID,
    Vendor_Name,
    Invoice_Value_INR,
    ROW_NUMBER() OVER (
        PARTITION BY Vendor_Name
        ORDER BY Invoice_Value_INR DESC, Record_ID
    ) AS Invoice_Row_Number
FROM ForgeFlow_360_Continuous_Stock
ORDER BY
    Vendor_Name,
    Invoice_Row_Number;

    ======================================================================= Window Functions — Lesson 3: RANK() ================================================================



    SELECT
    Record_ID,
    Vendor_Name,
    Invoice_Value_INR,
    RANK() OVER (
        PARTITION BY Vendor_Name
        ORDER BY Invoice_Value_INR DESC
    ) AS Invoice_Rank
FROM ForgeFlow_360_Continuous_Stock
ORDER BY
    Vendor_Name,
    Invoice_Rank,
    Record_ID;




    ====================================================================  Window Functions — Lesson 4: DENSE_RANK() ====================================



    SELECT
    Record_ID,
    Vendor_Name,
    Invoice_Value_INR,
    DENSE_RANK() OVER (
        PARTITION BY Vendor_Name
        ORDER BY Invoice_Value_INR DESC
    ) AS Dense_Invoice_Rank
FROM ForgeFlow_360_Continuous_Stock
ORDER BY
    Vendor_Name,
    Dense_Invoice_Rank,
    Record_ID;



    ===========================================================  Window Functions — Lesson 5: LAG() =============================


    SELECT
    Record_ID,
    Vendor_Name,
    GRN_Date,
    Invoice_Value_INR,
    LAG(Invoice_Value_INR) OVER (
        PARTITION BY Vendor_Name
        ORDER BY GRN_Date, Record_ID
    ) AS Previous_Invoice_Value
FROM ForgeFlow_360_Continuous_Stock
ORDER BY
    Vendor_Name,
    GRN_Date,
    Record_ID;



    =====================================================   Window Functions — Lesson 6: LEAD() ===============================================================

    SELECT
    Record_ID,
    Vendor_Name,
    GRN_Date,
    Invoice_Value_INR,
    LEAD(Invoice_Value_INR) OVER (
        PARTITION BY Vendor_Name
        ORDER BY GRN_Date, Record_ID
    ) AS Next_Invoice_Value
FROM ForgeFlow_360_Continuous_Stock
ORDER BY
    Vendor_Name,
    GRN_Date,
    Record_ID;



    ================================================================   Window Functions — Lesson 7: Running Total =================================================================



    SELECT
    Record_ID,
    Vendor_Name,
    GRN_Date,
    Invoice_Value_INR,
    SUM(Invoice_Value_INR) OVER (
        PARTITION BY Vendor_Name
        ORDER BY GRN_Date, Record_ID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS Running_Invoice_Total
FROM ForgeFlow_360_Continuous_Stock
ORDER BY
    Vendor_Name,
    GRN_Date,
    Record_ID;


    =====================================================   Window Functions — Lesson 8: Moving Average ========================================



    SELECT
    Record_ID,
    Vendor_Name,
    GRN_Date,
    Invoice_Value_INR,
    AVG(Invoice_Value_INR) OVER (
        PARTITION BY Vendor_Name
        ORDER BY GRN_Date, Record_ID
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS Moving_Avg_3_Invoices
FROM ForgeFlow_360_Continuous_Stock
ORDER BY
    Vendor_Name,
    GRN_Date,
    Record_ID;



    ==========================================================================================================================================================================================================================================




    ============================================================== Temporary Tables — Lesson 1 ============================




    SELECT
    Vendor_Name,
    COUNT(*) AS Invoice_Count,
    SUM(Invoice_Value_INR) AS Total_Invoice_Value,
    AVG(Invoice_Value_INR) AS Average_Invoice_Value
INTO #VendorInvoiceSummary
FROM ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name;

SELECT *
FROM #VendorInvoiceSummary
ORDER BY Total_Invoice_Value DESC;



======================================================================  Lesson 2: INSERT INTO  ===========================================



INSERT INTO #VendorInvoiceSummary
(
    Vendor_Name,
    Invoice_Count,
    Total_Invoice_Value,
    Average_Invoice_Value
)
SELECT
    'ALL VENDORS',
    COUNT(*),
    SUM(Invoice_Value_INR),
    AVG(Invoice_Value_INR)
FROM ForgeFlow_360_Continuous_Stock;

SELECT *
FROM #VendorInvoiceSummary
ORDER BY Total_Invoice_Value DESC;



=================================================   Lesson 3: ALTER TABLE and UPDATE  ======================================



ALTER TABLE #VendorInvoiceSummary
ADD Invoice_Value_Category VARCHAR(30);

UPDATE #VendorInvoiceSummary
SET Invoice_Value_Category =
    CASE
        WHEN Vendor_Name = 'ALL VENDORS' THEN 'Overall Summary'
        WHEN Average_Invoice_Value >= 100000 THEN 'High Average'
        ELSE 'Standard Average'
    END;

SELECT *
FROM #VendorInvoiceSummary
ORDER BY Total_Invoice_Value DESC;



UPDATE #VendorInvoiceSummary
SET Invoice_Value_Category =
    CASE
        WHEN Vendor_Name = 'ALL VENDORS' THEN 'Overall Summary'
        WHEN Average_Invoice_Value >= 100000 THEN 'High Average'
        ELSE 'Standard Average'
    END;

SELECT *
FROM #VendorInvoiceSummary
ORDER BY Total_Invoice_Value DESC;
SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM tempdb.INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME LIKE '#VendorInvoiceSummary%';


ALTER TABLE #VendorInvoiceSummary
ADD Invoice_Value_Category VARCHAR(30);


SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM tempdb.INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME LIKE '#VendorInvoiceSummary%';





======================================================================================================================================================================================================================



===================================Step 2: UPDATE the category column =========================================



UPDATE #VendorInvoiceSummary
SET Invoice_Value_Category =
    CASE
        WHEN Vendor_Name = 'ALL VENDORS' THEN 'Overall Summary'
        WHEN Average_Invoice_Value >= 100000 THEN 'High Average'
        ELSE 'Standard Average'
    END;

SELECT
    Vendor_Name,
    Average_Invoice_Value,
    Invoice_Value_Category
FROM #VendorInvoiceSummary
ORDER BY Total_Invoice_Value DESC;


==========================================================================  Temporary Tables — Lesson 4: DROP TABLE ===============================





DROP TABLE IF EXISTS #VendorInvoiceSummary;

SELECT
    OBJECT_ID('tempdb..#VendorInvoiceSummary')
    AS TempTableStatus;


    ===============================================================================================================================================================================================================


                             ===========================================   SQL Views — Lesson 1: CREATE VIEW ==================================

  CREATE VIEW dbo.vw_ForgeFlow_VendorInvoiceSummary
AS
SELECT
    Vendor_Name,
    COUNT(*) AS Invoice_Count,
    SUM(Invoice_Value_INR) AS Total_Invoice_Value,
    AVG(Invoice_Value_INR) AS Average_Invoice_Value
FROM dbo.ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name;


SELECT *
FROM dbo.vw_ForgeFlow_VendorInvoiceSummary
ORDER BY Total_Invoice_Value DESC;


====================================================================================================================================================================================================



                        =====================================   Step 1 — Alter the existing view ================================

  ALTER VIEW dbo.vw_ForgeFlow_VendorInvoiceSummary
AS
SELECT
    Vendor_Name,
    COUNT(*) AS Invoice_Count,
    SUM(Invoice_Value_INR) AS Total_Invoice_Value,
    AVG(Invoice_Value_INR) AS Average_Invoice_Value,
    MAX(Invoice_Value_INR) AS Highest_Invoice_Value
FROM dbo.ForgeFlow_360_Continuous_Stock
GROUP BY Vendor_Name;



SELECT *
FROM dbo.vw_ForgeFlow_VendorInvoiceSummary
ORDER BY Highest_Invoice_Value DESC;



=========================================================================================================================================================================================================================================



======================================================  Views — Lesson 3: Create an MIS exception report ============================================================



CREATE VIEW dbo.vw_ForgeFlow_LateSupplierDeliveries
AS
SELECT
    Record_ID,
    Vendor_Name,
    GRN_Date,
    Expected_GRN_Date,
    Supplier_On_Time
FROM dbo.ForgeFlow_360_Continuous_Stock
WHERE Supplier_On_Time = 0;



SELECT *
FROM dbo.vw_ForgeFlow_LateSupplierDeliveries
ORDER BY Vendor_Name, GRN_Date;


=================================================================================================================================================



 =======================================================   Stored Procedures — Lesson 1 =============================================================================


 CREATE PROCEDURE dbo.usp_ForgeFlow_VendorInvoiceSummary
AS
BEGIN
    SELECT
        Vendor_Name,
        COUNT(*) AS Invoice_Count,
        SUM(Invoice_Value_INR) AS Total_Invoice_Value,
        AVG(Invoice_Value_INR) AS Average_Invoice_Value,
        MAX(Invoice_Value_INR) AS Highest_Invoice_Value
    FROM dbo.ForgeFlow_360_Continuous_Stock
    GROUP BY Vendor_Name;
END;


EXEC dbo.usp_ForgeFlow_VendorInvoiceSummary;



========================================================   Lesson 2: Input Parameters  =============================================





ALTER PROCEDURE dbo.usp_ForgeFlow_VendorInvoiceSummary
    @Vendor_Name NVARCHAR(100)
AS
BEGIN
    SELECT
        Vendor_Name,
        COUNT(*) AS Invoice_Count,
        SUM(Invoice_Value_INR) AS Total_Invoice_Value,
        AVG(Invoice_Value_INR) AS Average_Invoice_Value,
        MAX(Invoice_Value_INR) AS Highest_Invoice_Value
    FROM dbo.ForgeFlow_360_Continuous_Stock
    WHERE Vendor_Name = @Vendor_Name
    GROUP BY Vendor_Name;
END;


EXEC dbo.usp_ForgeFlow_VendorInvoiceSummary
    @Vendor_Name = 'Precision Components';




===================================   Stored Procedures — Lesson 3: Variables and IF...ELSE ==========================================================================



ALTER PROCEDURE dbo.usp_ForgeFlow_VendorInvoiceSummary
    @Vendor_Name NVARCHAR(100)
AS
BEGIN
    DECLARE @Total_Invoice_Value DECIMAL(18,2);

    SELECT
        @Total_Invoice_Value = SUM(Invoice_Value_INR)
    FROM dbo.ForgeFlow_360_Continuous_Stock
    WHERE Vendor_Name = @Vendor_Name;

    IF @Total_Invoice_Value >= 4000000
    BEGIN
        SELECT
            @Vendor_Name AS Vendor_Name,
            @Total_Invoice_Value AS Total_Invoice_Value,
            'High Invoice Value' AS Vendor_Category;
    END
    ELSE
    BEGIN
        SELECT
            @Vendor_Name AS Vendor_Name,
            @Total_Invoice_Value AS Total_Invoice_Value,
            'Standard Invoice Value' AS Vendor_Category;
    END
END;

EXEC dbo.usp_ForgeFlow_VendorInvoiceSummary
    @Vendor_Name = 'Precision Components';





    EXEC dbo.usp_ForgeFlow_VendorInvoiceSummary
    @Vendor_Name = 'Reliable Bearings';





    ===================================================   Stored Procedures — Lesson 4: Handle invalid vendor names =================================



    ALTER PROCEDURE dbo.usp_ForgeFlow_VendorInvoiceSummary
    @Vendor_Name NVARCHAR(100)
AS
BEGIN
    DECLARE @Total_Invoice_Value DECIMAL(18,2);

    SELECT
        @Total_Invoice_Value = SUM(Invoice_Value_INR)
    FROM dbo.ForgeFlow_360_Continuous_Stock
    WHERE Vendor_Name = @Vendor_Name;

    IF @Total_Invoice_Value IS NULL
    BEGIN
        SELECT
            @Vendor_Name AS Vendor_Name,
            'Vendor Not Found' AS Vendor_Category;
    END
    ELSE IF @Total_Invoice_Value >= 4000000
    BEGIN
        SELECT
            @Vendor_Name AS Vendor_Name,
            @Total_Invoice_Value AS Total_Invoice_Value,
            'High Invoice Value' AS Vendor_Category;
    END
    ELSE
    BEGIN
        SELECT
            @Vendor_Name AS Vendor_Name,
            @Total_Invoice_Value AS Total_Invoice_Value,
            'Standard Invoice Value' AS Vendor_Category;
    END
END;





EXEC dbo.usp_ForgeFlow_VendorInvoiceSummary
    @Vendor_Name = 'ABC Traders';






    ====================================   Next: Lesson 5 — Test a blank vendor parameter ========================



    EXEC dbo.usp_ForgeFlow_VendorInvoiceSummary
    @Vendor_Name = '';


    =======================================================================================================================================================================================================================


    EXEC dbo.usp_ForgeFlow_VendorInvoiceSummary
    @Vendor_Name = '';






    EXEC sp_helptext
    'dbo.usp_ForgeFlow_VendorInvoiceSummary';




    IF NULLIF(LTRIM(RTRIM(@Vendor_Name)), '') IS NULL




    ALTER PROCEDURE dbo.usp_ForgeFlow_VendorInvoiceSummary
    @Vendor_Name NVARCHAR(100)
AS
BEGIN
    IF NULLIF(LTRIM(RTRIM(@Vendor_Name)), '') IS NULL
    BEGIN
        SELECT 'Vendor Name Required' AS Message;
        RETURN;
    END;

    DECLARE @Total_Invoice_Value DECIMAL(18,2);

    SELECT
        @Total_Invoice_Value = SUM(Invoice_Value_INR)
    FROM dbo.ForgeFlow_360_Continuous_Stock
    WHERE Vendor_Name = @Vendor_Name;

    IF @Total_Invoice_Value IS NULL
    BEGIN
        SELECT
            @Vendor_Name AS Vendor_Name,
            'Vendor Not Found' AS Vendor_Category;
    END
    ELSE IF @Total_Invoice_Value >= 4000000
    BEGIN
        SELECT
            @Vendor_Name AS Vendor_Name,
            @Total_Invoice_Value AS Total_Invoice_Value,
            'High Invoice Value' AS Vendor_Category;
    END
    ELSE
    BEGIN
        SELECT
            @Vendor_Name AS Vendor_Name,
            @Total_Invoice_Value AS Total_Invoice_Value,
            'Standard Invoice Value' AS Vendor_Category;
    END
END;




EXEC dbo.usp_ForgeFlow_VendorInvoiceSummary
    @Vendor_Name = '';


    ==============================================================================================================================================================================================================================






































































































































































