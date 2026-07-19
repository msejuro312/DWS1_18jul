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