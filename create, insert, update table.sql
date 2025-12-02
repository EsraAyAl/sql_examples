create table Customers (
CustomerID Int Primary Key Auto_Increment,
FirstName Varchar(50) NOT NULL, 
LastName Varchar(50) not null,
Email Varchar(100) not null unique,
JoinDate DATE not null
); 

INSERT INTO Customers(FirstName, LastName, Email, JoinDate)
VALUES
('Esra','Yilmaz','esra@hotmail.com','2025-01-01'),
('Harun','Oz','esjaj@hotmail.com','2024-01-01'),
('Ayal','Serhav','ehaka@hotmail.com','2023-01-01');

INSERT INTO Customers(FirstName, LastName, Email, JoinDate)
VALUES
('Alp','Serhat','alp@hotmail.com','2024-01-01');

INSERT INTO Customers(FirstName, LastName, Email, JoinDate)
VALUES
('Ayla','Yildiz','alpis@hotmail.com','2024-01-01');

select * from customers;

delete from Customers
where CustomerID=5;

UPDATE customers
SET FirstName = 'Ayse'
WHERE CustomerID=3;

create table Orders(
OrderID Int Primary Key auto_increment,
OrderDate Date not null,
ManagerID Int,
foreign key (ManagerID) references Customers(CustomerID)
);

create table Products(
ProductID Int Primary Key auto_increment,
ProductName varchar(50),
ManagerID Int,
foreign key (ManagerID) references Customers(CustomerID)
);
