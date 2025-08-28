SELECT * FROM Customers
WHERE CustomerID in(
     SELECT CustomerID FROM Customers
	 WHERE CustomerID in ('ALFKI', 'ANATR', 'ANTON', 'AROUT', 'BERGS')
)


SELECT CategoryID, COUNT(*) FROM Products p
WHERE CategoryID IN(
      SELECT TOP 5 CategoryID FROM Categories
)

GROUP BY CategoryID
--1 =
SELECT 'PIAD-302' FROM Categories
UNION 
SELECT 'PIAD-303' FROM Categories

--2 = 77,
SELECT 'PIAD-302', 'PIAD-305' FROM Categories
UNION ALL
SELECT 'PIAD-303', 'PIAD-304' FROM Categories

-- unir todas las filas, id y nombre de las tablas productos y categorias 
SELECT CategoryId,CategoryName from Categories
UNION ALL
SELECT ProductID,ProductName from Products 

--Consulta - Uso de INER JOIN 
SELECT * FROM Products p
INNER JOIN Categories c ON p.CategoryID = c.CategoryID

--Mostrar el ProductID,ProductName,UnitPrice,CategoryName
SELECT p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName FROM Products p
INNER JOIN Categories c ON p.CategoryID = c.CategoryID

--ORDERS Y CUSTOMERS --> INNER (3 COLUMNAS DE CADA TABLA)
SELECT o.OrderID, o.OrderDATE, c.CompanyName, c.ContactName FROM Orders o
INNER JOIN Customers c ON o.CustomerID = C.CustomerID ORDER BY o.OrderDate DESC;

--ORDERS Y ORDERS DETAILS --> INNER (5 COLUMNAS DE CADA TABLA)
SELECT o.OrderID, o.OrderDATE, c.CompanyName, od.Quantity, od.UnitPrice FROM Orders o
INNER JOIN [Order Details] od ON o.OrderID = od.OrderID
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;

/*
1. Mostrar el total de los "orders" y agruparlos por Company Name
Nota: para calcular el total, lo obtienes de la tabla order details (UnitPrice * Quantity)
Ejemplo:
Alfreds Futterkiste                -600
Ana Trujillo Emparedades y helados -956

2. Mostrar la cantidad de "orders" afrupados por l nombre del empleado.
Ejemplo:
Nancy 20
Janet 88

*/
--1--
SELECT c.CompanyName, SUM(od.UnitPrice * od.Quantity) AS TotalOrder FROM Orders o
INNER JOIN [Order Details] od ON o.OrderID = od.OrderID
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.CompanyName 
ORDER BY TotalOrder;


--2--
SELECT e.FirstName + ' ' + e.LastName AS EmployeeName,
       COUNT(o.OrderID) AS TotalOrders FROM Orders o
INNER JOIN Employees e ON o.EmployeeID = e.EmployeeID
GROUP BY e.FirstName, e.LastName
ORDER BY TotalOrders;