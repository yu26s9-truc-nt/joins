-- 1
SELECT Products.ProductID, Products.ProductName, Products.UnitPrice, Categories.CategoryName
FROM Products
JOIN Categories ON Categories.CategoryID = Products.CategoryID
ORDER BY Categories.CategoryName, Products.ProductName;

-- 2
SELECT Products.ProductID, Products.ProductName, Products.UnitPrice, Suppliers.CompanyName
FROM Products
JOIN Suppliers ON Suppliers.SupplierID = Products.SupplierID
WHERE Products.UnitPrice >= 75
ORDER BY Products.ProductName;

-- 3
SELECT Products.ProductID, Products.ProductName, Products.UnitPrice, Categories.CategoryName, Suppliers.CompanyName
FROM Products
JOIN Categories ON Categories.CategoryID = Products.CategoryID
JOIN Suppliers ON Suppliers.SupplierID = Products.SupplierID
ORDER BY Products.ProductName;

-- 4
SELECT Products.ProductName, Categories.CategoryName
FROM Products
JOIN Categories ON Categories.CategoryID = Products.CategoryID
WHERE Products.UnitPrice = (
	SELECT MAX(Products.UnitPrice)
	FROM Products
);

-- 5
SELECT Orders.OrderID, Orders.ShipName, Orders.ShipAddress, Shippers.CompanyName
FROM Orders
JOIN Shippers ON Shippers.ShipperID = Orders.ShipVia
WHERE Orders.ShipCountry = "Germany";

-- 6
SELECT `Order Details`.OrderID, Orders.OrderDate, Orders.ShipName, Orders.ShipAddress
FROM `Order Details`
JOIN Products ON Products.ProductID = `Order Details`.ProductID
JOIN Orders ON `Order Details`.OrderID = Orders.OrderID
WHERE Products.ProductName LIKE "%Sasquatch Ale%";