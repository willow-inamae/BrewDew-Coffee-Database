CREATE USER IF NOT EXISTS 'administrator'@'localhost'
IDENTIFIED BY 'brewdewadmi';

CREATE USER IF NOT EXISTS 'SalesStaff'@'localhost'
IDENTIFIED BY 'brewdewstaff';

CREATE USER IF NOT EXISTS 'InventoryStaff'@'localhost'
IDENTIFIED BY 'brewdewinven';

GRANT SELECT, INSERT, UPDATE, DELETE
ON brewdew.*
TO 'administrator'@'localhost';

GRANT INSERT, SELECT, UPDATE
ON brewdew.Customers
TO 'SalesStaff'@'localhost';

GRANT SELECT
ON brewdew.Branches
TO 'SalesStaff'@'localhost';

GRANT SELECT
ON brewdew.Products
TO 'SalesStaff'@'localhost';

GRANT INSERT, SELECT
ON brewdew.Orders
TO 'SalesStaff'@'localhost';

GRANT INSERT, SELECT
ON brewdew.OrderDetails
TO 'SalesStaff'@'localhost';

GRANT SELECT
ON brewdew.Inventory
TO 'SalesStaff'@'localhost';

GRANT SELECT
ON brewdew.Branches
TO 'InventoryStaff'@'localhost';

GRANT INSERT, SELECT, UPDATE
ON brewdew.Products
TO 'InventoryStaff'@'localhost';

GRANT SELECT
ON brewdew.Orders
TO 'InventoryStaff'@'localhost';

GRANT SELECT
ON brewdew.OrderDetails
TO 'InventoryStaff'@'localhost';

GRANT SELECT, UPDATE
ON brewdew.Inventory
TO 'InventoryStaff'@'localhost';

