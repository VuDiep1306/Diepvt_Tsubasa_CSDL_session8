create database SalesDB_Session8;
Use SalesDB_Session8;
create table Customers (
CustomerID int primary key auto_increment,
FirstName varchar(50) not null,
Lastname varchar(50) not null,
Email varchar(100) not null
);
create table Promotions (
PromotionID int primary key auto_increment,
PromotionName varchar(100) not null,
DiscountPercentage decimal(5,2) not null
);
create table Products (
ProductID int primary key auto_increment,
ProductName varchar(100) not null,
Price decimal(10,2) not null,
PromotionID int,
foreign key (PromotionID) references Promotions(PromotionID)
);
create table Orders (
OrderID int primary key auto_increment,
CustomerID int,
OrderDate datetime,
TotalAmount decimal(10,2) not null,
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
);
create table OrderDetails (
OrderDetailID int primary key auto_increment,
OrderID int,
ProductID int,
Quantity int not null,
UnitPrice decimal(10,2) not null,
foreign key (OrderID) references Orders (OrderID),
foreign key (ProductID) references Products (ProductID)
);
create table Sales (
SaleID int primary key auto_increment,
OrderID int,
SaleDate date,
SaleAmount decimal(10,2) not null,
foreign key (OrderID) references Orders (OrderID)
);

-- Tạo stored procedure GetCustomerTotalRevenue 
DELIMITER $$
create procedure GetCustomerTotalRevenue(
	IN inCustomerID int,
    IN inStartDate date,
    IN inEndDate date
)
Begin
	Select
		Sum (s.SaleAmount) AS TotalRevenue
	from Sales s
    Join Orders o ON s.OrderID = o.OrderID
    where o.CustomerID = inCustomerID
		and s.SaleDate Between inStartDate And inEndDate;
End $$
DELIMITER ;

-- Tạo stored procedure AddNewCustomer
DELIMITER $$
create procedure AddNewCustomer(
	IN inFirstName varchar(50),
	IN inLastName varchar(50),
	IN inEmail varchar(100)
)
begin
	insert into Customers (FirstName, LastName, Email)
    values (inFirstName, inLastName, inEmail);
end $$
DELIMITER ;

-- Tạo stored procedure UpdateOrderTotalAmount
DELIMITER $$
create procedure UpdateOrderTotalAmount(
	IN inOrderID int,
	IN inNewTotalAmount decimal(10,2)
)
begin
	update Orders
    set TotalAmount = inNewTotalAmount
    where OrderID = inOrderID;
end $$
DELIMITER ;

-- Tạo stored procedure DeleteOrderAndSales
DELIMITER $$
create procedure DeleteOrderAndSales(
	IN inOrderID int
)
begin
	delete from Sales
    where OrderID = inOrderID;
    delete from Orders
    where OrderID = inOrderID;
end $$
DELIMITER ;