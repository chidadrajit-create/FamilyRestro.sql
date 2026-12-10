Create Table FamilyRestro(
Customer_Id int primary key,
Name varchar(50) not null,
Gender char(20) not null,
Food_name varchar(50) not null,
Food_category varchar(50) not null,
Sales int,
Price numeric(10,2),
Total_amount numeric(10,2),
City varchar(50),
State varchar(50),
Month char(20),
Year int
);
select*from FamilyRestro

# What is the total revenue generated?
select sum(Total_amount) as Total_revenue 
from FamilyRestro;


# What is the total number of food items sold?
select sum(Sales) as Total_sales 
from FamilyRestro;

# What is the average order value?
select
sum(Total_amount) as Total_revenue,
count(Customer_Id) as Total_order,
Round
(
sum(Total_amount):: numeric/
nullif(count(Customer_Id),0),2
) As avrage_order
From FamilyRestro;

#Which month generated the highest revenue?
select Month,sum(Total_amount) as revenue
from FamilyRestro 
Group by Month
order by revenue Desc
limit 1;

# Which food item has the highest sales?
select Food_name ,
sum(sales) as Total_sales
from FamilyRestro
Group by Food_name
order by Total_sales
limit 5;


# Which food category generates the highest revenue?
select Food_category,
sum(Total_amount) as Revenue
From FamilyRestro
Group by Food_category
order by revenue Desc;


# What are the top 5 best-selling food items?
select  Food_name ,
sum(Total_amount) as revenue
from FamilyRestro
group by Food_name
order by revenue desc
limit 5

#Which food items generate the lowest revenue?
select Food_name ,
sum(Total_amount) as revenue
from FamilyRestro
Group by Food_name
order by revenue asc
limit 5; 

#  Which food category has the highest average price?
select Food_category ,
Round(avg(Total_amount),2 )as avg_revenue
from FamilyRestro 
Group by Food_category
order by avg_revenue;


# What is the male vs female customer distribution?
Select Gender,
count(*) as Customer,
Round(count(*)*100.0/sum(count(*))over(),2) as percentage
From FamilyRestro
Group by Gender
order by customer Desc;

# Which city generates the highest revenue?
select city,
sum(Total_amount) as revenue
from FamilyRestro 
Group by  city
order by revenue desc;

#Which state has the highest sales?
select state,
sum(sales) as Total_sales
from FamilyRestro
Group by state
order by Total_sales desc;

#Which cities have the lowest sales?
select city,
sum(sales) as min_sales
from FamilyRestro
Group by city
order by min_sales asc;


