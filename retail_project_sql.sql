use sales_project;
show tables;
select * from retail;

# 1.Total sales and Profit?
select sum(sales) as total_sales,
sum(profit) as total_profit
from retail;

# 2.sales by reagion?
select region ,sum(sales) as total_sales
from retail
group by Region ;

# 3. Which products contribute most to total revenue?
select product_name,sum(sales) as revenue 
from retail
group by Product_Name
order by revenue desc
limit 10;

# 4.monthiy sales trend?
select Month,sum(sales) as total_sales 
from retail
group by Month
order by total_sales desc;

# 5.Profit by Category?
select category , sum(profit) as total_profit
from retail
group by Category
order by total_profit desc ;

# 6.Loss-making products?
select product_name,sum(profit) as total_profit
from retail
group by Product_Name 
having total_profit<0;

# 7.Shipping Mode Performance?
select shipping_mode , count(*) 
from retail
group by Shipping_Mode
order by count(*) desc;

# 8.Top 5 Customers?
select Customer_ID ,sum(sales) as total_sales 
from retail 
group	by Customer_ID 
order by total_sales desc
limit 5;

# 9.Discount Impact?
select discount ,avg(profit) as avg_profit
from retail 
group by discount
order by  Discount,avg_profit desc;

# 10.Are high sales products always profitable?
SELECT Product_Name, SUM(Sales) AS sales, SUM(Profit) AS profit
FROM retail
GROUP BY Product_Name
ORDER BY sales DESC;

# 11.Which categories or products are causing losses?
SELECT Category,Product_Name, SUM(Profit) AS total_profit
FROM retail
GROUP BY Category,Product_Name
ORDER BY total_profit ASC;   # ---- some of the products are getting loss

# 12.How does discount affect profit?
SELECT Discount, AVG(Profit) AS avg_profit
FROM retail
GROUP BY Discount
ORDER BY Discount; #----- more discount getting more profite

# 13.Which region performs best and worst?
SELECT Region, SUM(Sales) AS sales,SUM(Profit) AS profit
FROM retail
GROUP BY Region
ORDER BY sales DESC; #---- all the regions are performing well

# 14.Who are the most valuable customers?
SELECT Customer_ID, SUM(Sales) AS total_spent
FROM retail
GROUP BY Customer_ID
ORDER BY total_spent DESC
LIMIT 10;

# 15.How do sales vary over time?
SELECT Month, SUM(Sales) AS total_sales
FROM retail
GROUP BY Month
ORDER BY Month;

# 16.Which shipping mode is most used?
SELECT Shipping_Mode, COUNT(*) AS orders
FROM retail
GROUP BY Shipping_Mode
order by orders desc;  #------ express mode or getting more orders

# 17.Which category has highest returns?
SELECT Category, SUM(Returns) AS total_returns
FROM retail
GROUP BY Category
ORDER BY total_returns DESC;  #---- Electronics are getting high returns

# 18.Which category has best profit margin?
SELECT Category, AVG(Profit_Margin) AS avg_margin
FROM retail
GROUP BY Category
ORDER BY avg_margin DESC;
