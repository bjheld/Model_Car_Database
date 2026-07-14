-- review the Warehouse table
SELECT * FROM MintClassics.Warehouses;

-- review the orders table
SELECT * FROM MintClassics.orders;

-- review the orderdetails table
SELECT * FROM MintClassics.orderdetails;

-- review the products table
SELECT * FROM MintClassics.products;

-- create new table that combines orderdetail tables with products table so 
-- number of products purchased in each warehouse can be determined
DROP TABLE IF EXISTS MintClassics.orderdetailproduct;
CREATE TABLE MintClassics.orderdetailproduct AS
SELECT t1.*, t2.productname, t2.quantityinstock, t2.warehousecode
FROM MintClassics.orderdetails t1
LEFT JOIN MintClassics.products t2 ON t1.productCode = t2.productCode;


SELECT * FROM MintClassics.orderdetailproduct;

-- summary data for warehouse North
SELECT sum(quantityOrdered) as 'Quantity_Ordered_Warehouse_North',
       sum(quantityOrdered*priceEach) as 'Total_Dollars_Ordered_Warehouse_North'
FROM MintClassics.orderdetailproduct
WHERE warehousecode='a';

-- summary data for warehouse East
SELECT sum(quantityOrdered) as 'Quantity_Ordered_Warehouse_East',
       sum(quantityOrdered*priceEach) as 'Total_Dollars_Ordered_Warehouse_East'
FROM MintClassics.orderdetailproduct
WHERE warehousecode='b';

-- summary data for warehouse West
SELECT sum(quantityOrdered) as 'Quantity_Ordered_Warehouse_West',
       sum(quantityOrdered*priceEach) as 'Total_Dollars_Ordered_Warehouse_West'
FROM MintClassics.orderdetailproduct
WHERE warehousecode='c';

-- Summary data for warehouse South
SELECT sum(quantityOrdered) as 'Quantity_Ordered_Warehouse_South',
       sum(quantityOrdered*priceEach) as 'Total_Dollars_Ordered_Warehouse_South'
FROM MintClassics.orderdetailproduct
WHERE warehousecode='d';
