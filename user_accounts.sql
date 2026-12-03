CREATE USER IF NOT EXISTS 'administrator'@'localhost'
IDENTIFIED BY 'brewdewadmi';

CREATE USER IF NOT EXISTS 'SalesStaff'@'localhost'
IDENTIFIED BY 'brewdewstaff';

CREATE USER IF NOT EXISTS 'InventoryStaff'@'localhost'
IDENTIFIED BY 'brewdewinven';

GRANT SELECT, INSERT, UPDATE, DELETE
ON brewdew.*
TO 'system_admin'@'localhost';

GRANT INSERT, SELECT, UPDATE
ON brewdew.Customers
TO 'sales_staff'@'localhost';

GRANT SELECT
ON brewdew.Branches
TO 'sales_staff'@'localhost';

GRANT SELECT
ON brewdew.Products
TO 'sales_staff'@'localhost';

GRANT INSERT, SELECT
ON brewdew.Orders
TO 'sales_staff'@'localhost';

GRANT INSERT, SELECT
ON brewdew.OrderDetails
TO 'sales_staff'@'localhost';

GRANT SELECT
ON brewdew.Inventory
TO 'sales_staff'@'localhost';

GRANT SELECT
ON brewdew.Branches
TO 'inventory_manager'@'localhost';

GRANT INSERT, SELECT, UPDATE
ON brewdew.Products
TO 'inventory_manager'@'localhost';

GRANT SELECT
ON brewdew.Orders
TO 'inventory_manager'@'localhost';

GRANT SELECT
ON brewdew.OrderDetails
TO 'inventory_manager'@'localhost';

GRANT SELECT, UPDATE
ON brewdew.Inventory
TO 'inventory_manager'@'localhost';

