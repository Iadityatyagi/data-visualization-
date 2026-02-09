CREATE DATABASE PROD

USE PROD

SELECT * FROM [dbo].[Prod+Env+Inventory+Dataset]

SELECT DISTINCT [Order_Date_DD_MM_YYYY] FROM [dbo].[Prod+Env+Inventory+Dataset]
WHERE [Order_Date_DD_MM_YYYY] IS NULL OR [Order_Date_DD_MM_YYYY]=''

SELECT DISTINCT[Product_ID] FROM [dbo].[Prod+Env+Inventory+Dataset]
WHERE [Product_ID] IS NULL OR [Product_ID]=''

SELECT DISTINCT [Availability] FROM [dbo].[Prod+Env+Inventory+Dataset]
WHERE [Availability]  IS NULL OR [Availability] =''

SELECT Availability FROM [dbo].[Prod+Env+Inventory+Dataset]

SELECT DISTINCT Product_ID FROM [dbo].[Prod+Env+Inventory+Dataset] ORDER BY Product_ID

-- NOW WE HAVE TO UPDATE FROM 22 TO 7
-- AND 22 TO 11 IN PRODUCT ID 

UPDATE [dbo].[Prod+Env+Inventory+Dataset]
SET Product_ID = 7 WHERE Product_ID =22

UPDATE [dbo].[Prod+Env+Inventory+Dataset]
SET Product_ID = 11 WHERE Product_ID=22



--LEFT JOIN 
SELECT  A.[Order_Date_DD_MM_YYYY],A.[Availability],A.[Demand],A.Product_ID,B.Product_Name,B.Unit_Price INTO TABLE1 
FROM [dbo].[Prod+Env+Inventory+Dataset] AS A LEFT JOIN Products AS B ON A.Product_ID=B.Product_ID

SELECT * FROM TABLE1

SELECT * INTO TABLE2 FROM ( SELECT A.[Order_Date_DD_MM_YYYY],A.[Product_ID],A.[Availability],A.[Demand],
B.[Product_Name],B.[Unit_Price] FROM [dbo].[Prod+Env+Inventory+Dataset] AS A LEFT JOIN PRODUCTS AS B ON A.Product_ID=B.Product_ID
)X


SELECT * FROM TABLE1


SELECT * FROM TABLE2