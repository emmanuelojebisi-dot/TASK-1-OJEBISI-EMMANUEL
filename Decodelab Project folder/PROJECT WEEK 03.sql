create DATABASE DECOCODELABS;
## IMPORT TABLE INTO DATABASE
use decocodelabs;
SELECT SUM(UNITPRICE)							##SUM OF PRICES
FROM decocodelabs.`decode lab data set`;
SELECT SUM(TOTALPRICE)					##SUM OF TOTALPRICE 
FROM decocodelabs.`decode lab data set`;
SELECT AVG(TOTALPRICE)				##AVG total price
FROM decocodelabs.`decode lab data set`;
select sum(quantity)				##sum of monitor
FROM decocodelabs.`decode lab data set`
where product = "Monitor";
select sum(quantity)				##sum of phone quantity
FROM decocodelabs.`decode lab data set`
where product = "phone";
select sum(quantity)				##sum of tablets quantity
FROM decocodelabs.`decode lab data set`
where product = "tablet";
select sum(quantity)				##sum of chairs quantity
FROM decocodelabs.`decode lab data set`
where product = "chair";
select sum(quantity)				##sum of printers quantity
FROM decocodelabs.`decode lab data set`
where product = "printer";
select  avg(quantity)				##avg quantity of printers
FROM decocodelabs.`decode lab data set`
where product = "printer";
select  avg(quantity)				##avg quantity of monitors
FROM decocodelabs.`decode lab data set`
where product = "monitor";
select avg(quantity)				##avg qunatity of tablets
FROM decocodelabs.`decode lab data set`
where product = "tablet";
select avg(quantity)				##avg of phone quantity
FROM decocodelabs.`decode lab data set`
where product = "phone";
select product, sum(totalprice) 
FROM decocodelabs.`decode lab data set`				##Top 2 product with the highest total price
group by product
order by sum(totalprice) desc
limit 2;
select product, sum(totalprice) 
FROM decocodelabs.`decode lab data set`				##Bottom 2 product with the lowest total price
group by product
order by sum(totalprice) asc
limit 2;
select count(product)
FROM decocodelabs.`decode lab data set`				##Total number of chairs
where product = "printer";
select count(product)
FROM decocodelabs.`decode lab data set`				##Total number of phones
where product = "phone";
select count(product)
FROM decocodelabs.`decode lab data set`				##Total number of monitor
where product = "monitor";
select count(product)
FROM decocodelabs.`decode lab data set`				##Total number of tablet
where product = "tablet";
select *
FROM decocodelabs.`decode lab data set`;	
select customerid, sum(totalprice) as total_price			#Customer with the highest total price
FROM decocodelabs.`decode lab data set`
group by customerid
order by total_price desc
limit 1;	