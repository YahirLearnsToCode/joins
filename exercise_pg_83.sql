/** 
1. List the product id, product name, unit price and category name of all products.
Order by category name and within that, by product name.
**/

SELECT ProductID, ProductName,UnitPrice, p.categoryid, c.CategoryName
FROM Products as p
LEFT JOIN Categories as c ON p.CategoryID = c.CategoryID
ORDER BY c.CategoryName, p.ProductName;

/** 
2. List the product id, product name, unit price and supplier name of all products
that cost more than $75. Order by product name.
**/

SELECT ProductID, ProductName, UnitPrice, s.ContactName
FROM Products as p
LEFT JOIN Suppliers as s ON p.SupplierID = s.SupplierID
WHERE UnitPrice >= 75
ORDER BY ProductName;

/** 
3. List the product id, product name, unit price, category name, and supplier name
of every product. Order by product name.
**/

