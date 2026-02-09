CREATE DATABASE TEST_ENV

USE TEST_ENV1

SELECT * FROM [dbo].[Products]
SELECT * FROM [dbo].[Test+Environment+Inventory+Dataset]

SELECT DISTINCT Product_ID FROM [dbo].[Test+Environment+Inventory+Dataset]
SELECT DISTINCT [Order_Date_DD_MM_YYYY] FROM [dbo].[Test+Environment+Inventory+Dataset]
SELECT DISTINCT [Product_ID] FROM [dbo].[Test+Environment+Inventory+Dataset]


SELECT A.[Order_Date_DD_MM_YYYY],A.[Product_ID],A.[Availability],A.[Demand],B.[Product_Name],B.Unit_Price
FROM  [dbo].[Test+Environment+Inventory+Dataset] AS A LEFT JOIN PRODUCTS AS B ON A.Product_ID=B.Product_ID



SELECT 
    A.[Order_Date_DD_MM_YYYY],
    A.[Product_ID],
    A.[Availability],
    A.[Demand],
    B.[Product_Name],
    B.Unit_Price
INTO TABLE1
FROM [dbo].[Test+Environment+Inventory+Dataset] AS A
LEFT JOIN PRODUCTS AS B 
    ON A.Product_ID = B.Product_ID;


SELECT * FROM TABLE1