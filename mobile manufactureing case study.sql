use mobile_manufacturing
select * from DIM_MANUFACTURER
SELECT * from DIM_MODEL
SELECT*  from DIM_CUSTOMER
SELECT*  from DIM_LOCATION
SELECT * from DIM_DATE  
SELECT * from FACT_TRANSACTIONS
--1)1 . List all the states in which we have customers who have bought cellphones from 2005 till today.
select l.State,sum(t.Quantity)as quantity,year(t.Date)as [years2005 to today] from FACT_TRANSACTIONS as t
inner join DIM_LOCATION as l
on t.IDLocation = l.IDLocation
where year(t.Date) >=2005
group by l.State,year(t.Date)

--2) What state in the US is buying the most 'Samsung' cell phones? 
select top 1 x.Country,x.State,y.Manufacturer_Name,sum(x.quantity)as total_qtantity from (
               select l.State,sum(t.Quantity)as quantity,t.IDModel,Country from FACT_TRANSACTIONS as t
               inner join DIM_LOCATION as l
               on t.IDLocation = l.IDLocation
               where Country = 'us'
               group by l.State,t.IDModel,Country)as x
join 
              (select idmodel,Manufacturer_Name from DIM_MANUFACTURER as m
              left join DIM_MODEL as mo
              on m.IDManufacturer=mo.IDManufacturer
              where Manufacturer_Name = 'samsung'
              group by idmodel,Manufacturer_Name)as y
on x.IDModel=y.IDModel
group by x.Country,x.State,y.Manufacturer_Name
order by total_qtantity desc

--3)Show the number of transactions for each model per zip code per state. 
select l.State,l.zipcode, m.Model_Name,count(t.IDCustomer)as transactions_count from FACT_TRANSACTIONS as t
left join DIM_MODEL as m
on t.IDModel = m.IDModel
left join DIM_LOCATION as l
on t.IDLocation = l.IDLocation
group by l.State, l.ZipCode,m.Model_Name
--4) Show the cheapest cellphone (Output should contain the price also) .
select top 1 ma.Manufacturer_Name,m.Model_Name,m.Unit_price from DIM_MODEL as m
inner join DIM_MANUFACTURER as ma
on m.IDManufacturer = ma.IDManufacturer
group by ma.Manufacturer_Name,m.Model_Name,m.Unit_price
order by m.Unit_price;

--5)Find out the average price for each model in the top5 manufacturers in terms of sales quantity and order by average price.  
with top_5_manufacturer_pre_soldqty    ---cte Ist
as
(select top 5 ma.Manufacturer_Name,sum(quantity)as sold_qty from FACT_TRANSACTIONS as t
inner join DIM_MODEL as m
on t.IDModel = m.IDModel                               --(stant_alone non-Recursive cte)
inner join DIM_MANUFACTURER as ma
on m.IDManufacturer = ma.IDManufacturer
group by ma.Manufacturer_Name
order by sold_qty desc),
Avg_price_of_top5_manufactere      ---ctes 2nd
as  
(select top 24 m.IDModel,avg(totalprice)as avg_price from FACT_TRANSACTIONS as t
inner join DIM_MODEL as m 
on t.IDModel = m.IDModel
inner join DIM_MANUFACTURER as ma
on m.IDManufacturer = ma.IDManufacturer
where Manufacturer_Name in (select Manufacturer_Name from  top_5_manufacturer_pre_soldqty)    --(Nested non-Recursive cte)
group by  m.IDModel
order by avg_price desc)
select * from Avg_price_of_top5_manufactere

--6)List the names of the customers and the average amount spent in 2009,where the average is higher than 500 ?  
select c.Customer_Name,avg(totalprice)as avg_total_price,year(t.Date )as years
from DIM_CUSTOMER as c
inner join FACT_TRANSACTIONS as t
on c.IDCustomer = t.IDCustomer
where year(t.Date ) = 2009
group by  c.Customer_Name,year(t.Date )
having avg(totalprice) > 500

--7) . List if there is any model that was in the top 5 in terms of quantity,simultaneously in 2008, 2009 and 2010?   
select* from(
        select top 5 m.Model_Name,t.IDModel
        from FACT_TRANSACTIONS as t
        inner join DIM_MODEL as m 
        on t.IDModel = m.IDModel
        where year(date) = 2008
        group by m.Model_Name,year(date),t.IDModel
        order by sum(t.quantity) desc)as a
intersect                                                       --appending is only working b/w two table not b/w
        select* from(                                           --two query so,write query as subquery
        select top 5 m.Model_Name,t.IDModel
        from FACT_TRANSACTIONS as t
        inner join DIM_MODEL as m 
        on t.IDModel = m.IDModel
        where year(date) = 2009
        group by m.Model_Name,year(date),t.IDModel
        order by sum(t.quantity)desc)as b
intersect
        select* from(
        select top 5 m.Model_Name,t.IDModel
        from FACT_TRANSACTIONS as t
        inner join DIM_MODEL as m 
        on t.IDModel = m.IDModel
        where year(date) = 2010
        group by m.Model_Name,year(date),t.IDModel
        order by sum(t.quantity) desc)as c
      
--8)Show the manufacturer with the 2nd top sales in the year of 2009 and the manufacturer with the 2nd top sales in the year of 2010.   

select Manufacturer_Name,price,years from
          (select ma.Manufacturer_Name,sum(TotalPrice)as price ,year(date)as years,DENSE_RANK()over(order by sum(TotalPrice)desc)as ranks 
          from FACT_TRANSACTIONS as t
          inner join DIM_MODEL as m
          on t.IDModel = m.IDModel                        
          inner join DIM_MANUFACTURER as ma                    --with window function
          on m.IDManufacturer = ma.IDManufacturer
          where year(date) = 2009
          group by ma.Manufacturer_Name,year(date)) as x
where ranks =2
union all
select* from
     (select ma.Manufacturer_Name,sum(TotalPrice)as price ,year(date)as years
     from FACT_TRANSACTIONS as t
     inner join DIM_MODEL as m
     on t.IDModel = m.IDModel                        
     inner join DIM_MANUFACTURER as ma
     on m.IDManufacturer = ma.IDManufacturer                      --with offset
     where year(date) = 2010
     group by ma.Manufacturer_Name,year(date)
     order by price desc
     offset 1 row
     fetch next 1 row only)as y

--9)Show the manufacturers that sold cellphones in 2010 but did not in 2009?
select * from
     (select ma.Manufacturer_Name
     from FACT_TRANSACTIONS as t
     inner join DIM_MODEL as m
     on t.IDModel = m.IDModel                        
     inner join DIM_MANUFACTURER as ma
     on m.IDManufacturer = ma.IDManufacturer                      
     where year(date) = 2010
     group by ma.Manufacturer_Name)as x
except
select* from
     (select ma.Manufacturer_Name
     from FACT_TRANSACTIONS as t
     inner join DIM_MODEL as m
     on t.IDModel = m.IDModel                        
     inner join DIM_MANUFACTURER as ma
     on m.IDManufacturer = ma.IDManufacturer                      
     where year(date) = 2009
     group by ma.Manufacturer_Name)as y;

--10)Find top 100 customers and their average spend, average quantity by each year. Also find the percentage of change in their spend. 
with top_100_cus_spend as
( select top 100 IDCustomer,avg(totalprice)as avg_spend ,year(date)as years from FACT_TRANSACTIONS
  group by IDCustomer, year(date)
  order by avg_spend desc
),
top_100_cus_quantity as
(select IDCustomer,avg(totalprice)as avg_spend,avg(Quantity)as avg_quantity ,year(date)as years
from FACT_TRANSACTIONS
where IDCustomer in (select IDCustomer from top_100_cus_spend)
group by IDCustomer, year(date)
)
select*,lag(avg_spend,1)over(partition by idcustomer order by years)as pre_spend,(avg_spend-lag(avg_spend,1)over(partition by idcustomer order by years))/avg_spend*100as [spend_%change]
from top_100_cus_quantity 
