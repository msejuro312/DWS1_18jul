use [Northwind]

select * from Products
select * from Categories





select * from Customers
go

create procedure sp_list_customers
as
begin
	select
	CustomerID,
	CompanyName,
	ContactName,
	Address,
	City,
	Country,
	Phone
	from Customers
end
go

exec sp_list_customers

create procedure sp_list_products_by_name
@ProductName varchar(80)
as
begin
	select 
	p.ProductID,
	p.ProductName,
	s.CompanyName,
	c.CategoryName,
	p.UnitPrice,
	p.UnitsInStock
	from Products p
	join Categories c on p.CategoryID = c.CategoryID
	join Suppliers s on p.SupplierID = s.SupplierID
	where p.ProductName like '%' + @ProductName + '%'
end

exec sp_list_products_by_name 'Chai'


create or alter procedure sp_insert_product
@ProductName nvarchar,
@SupplierID int,
@CategoryID int,
@UnitPrice money,
@UnitsInStock smallint
as
begin
	insert into Products (ProductName, SupplierID, CategoryID, UnitPrice, UnitsInStock, Discontinued)
	values (@ProductName, @SupplierID, @CategoryID, @UnitPrice, @UnitsInStock, 0)
end
go







create or alter procedure sp_update_product
@ProductID int,
@ProductName nvarchar,
@SupplierID int,
@CategoryID int,
@UnitPrice money,
@UnitsInStock smallint
as
begin 
	update Products
	set
	ProductName = @ProductName,
	SupplierID = @SupplierID,
	CategoryID = @CategoryID,
	UnitPrice = @UnitPrice,
	UnitsInStock = @UnitsInStock
	where ProductID = @ProductID
end
go


create or alter procedure sp_delete_product
@ProductID int
as
begin
	delete from Products where ProductID = @ProductID
end
GO


create or alter procedure sp_list_categories
as
begin
	select
	CategoryID,
	CategoryName
from Categories
end
go

create or alter procedure sp_list_suppliers
as
begin
	select
	SupplierID,
	CompanyName
from Suppliers
end
go