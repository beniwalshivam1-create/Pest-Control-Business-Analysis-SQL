CREATE DATABASE PestControlDB;

use PestControlDB

select * from Bookings;

select * from Customers

select * from Partners;

--Level 1 — Basic SQL--
--Q1 :- Show all customers.
SELECT 
	customer_id,
	customer_name
FROM Customers;

--Q2 :- Show only customer name and phone number.
SELECT 
	customer_name,
	phone_number
FROM Customers;

--Q3 :-Find all partners whose rating is greater than 4.5.
SELECT 
	partner_id,
	partner_rating
FROM Partners
WHERE partner_rating >4.5;

--Q4 :- Find partners belonging to the Gold tier.
SELECT 
	partner_id,
	partner_name,
	partner_tier
FROM Partners
WHERE partner_tier = 'GOLD'

--Q5 :- Find bookings where the booking amount is greater than ₹1,000
SELECT 
	booking_id
FROM Bookings
WHERE booking_price >1000;

--Q6 :- Show all completed bookings.
SELECT 
	booking_id
FROM Bookings
WHERE booking_status = 'Completed';

--Q7:- Find customers from a particular area.
SELECT 
city,
COUNT(*) AS City_wise_customer
FROM Customers
WHERE city IN ('Gurugram','Faridabad','Delhi')
group by city

--Q8 :- Find partners whose cancellations are greater than 5.
SELECT 
    partner_id,
    COUNT(*) AS cancellation_count
FROM Bookings
WHERE booking_status = 'Cancelled'
GROUP BY partner_id
HAVING COUNT(*) > 5;

--Q9 Display bookings from a particular service type.
SELECT 
	booking_id,
	booking_type
FROM Bookings
WHERE booking_type IN ('ANTS','TERMITE','COCKROACHES')
GROUP BY booking_id,
        booking_type;

--Q10 :- Find partners whose rating is between 3 and 5.
SELECT 
	partner_id,
	partner_name
FROM Partners
WHERE partner_rating BETWEEN 3 AND 5;

--Level 2 — Sorting & Filtering-
--Q11 :- Show partners ordered by rating from highest to lowest.
SELECT  
partner_id
FROM Partners
ORDER BY partner_rating DESC

--Q12 :- Show the 10 highest-value bookings.
SELECT TOP 10
    booking_id,
    booking_price
FROM Bookings
ORDER BY booking_price DESC;

/*Q13 :- Find partners with:
rating > 4
cancellations < 5*/
SELECT 
    p.partner_id,
    p.partner_name,
    p.partner_rating,
    COUNT(b.booking_id) AS cancellations
FROM Partners AS p
LEFT JOIN Bookings AS b
    ON p.partner_id = b.partner_id
    AND b.booking_status = 'Cancelled'
WHERE p.partner_rating > 4
GROUP BY 
    p.partner_id,
    p.partner_name,
    p.partner_rating
HAVING COUNT(b.booking_id) < 5;

--Q14 :-Find bookings that are either Completed or Cancelled.
SELECT *
FROM Bookings
WHERE booking_status IN ('Completed', 'Cancelled');

--Q15 :- Find customers whose name starts with "A".
SELECT 
customer_name
FROM Customers
WHERE customer_name LIKE 'A%'

--Q16 :- Find partners whose name contains "Raj".
SELECT 
partner_name
FROM Partners
WHERE partner_name LIKE 'Raj%'

--Q17 :- Find bookings between two dates.
SELECT *
FROM Bookings
WHERE booking_time BETWEEN 2026-07-13 AND 2026-05-16
 
--Q18 :- Find partners who are NOT in Bronze tier.
SELECT 
	partner_name,
	partner_tier
FROM Partners
where partner_tier <>  'Bronze'

--Level 3 — Aggregate Functions--
--Q19 :- Find the total number of bookings.
select 
count(booking_id) as total_bookings
from Bookings

--Q20 :-Find total booking revenue.
SELECT 
SUM(Booking_price) as total_revenue
FROM Bookings

--Q21 :- Find average booking value.
SELECT 
AVG(Booking_price) as Average_price
FROM Bookings

--Q22 :- Find the highest booking amount.
SELECT 
MAX(Booking_price) as Higest_price
FROM Bookings

--Q23 :- Find the lowest booking amount.
SELECT 
MIN(Booking_price) as Lowest_price
FROM Bookings

--Q24 :- Find total bookings by status.
SELECT 
booking_status,
count(*) as total_bookings
FROM Bookings
group by booking_status

--Q25 :- Find total revenue by service type.
SELECT
booking_type,
SUM(Booking_price) as revenue_by_services
FROM Bookings
group by booking_type

--Q26 :- Find average rating by partner tier.
SELECT 
partner_tier,
AVG(Partner_rating) as avg_rating
FROM Partners
group by partner_tier

--Q27 :- Find the number of partners in each tier.
SELECT 
partner_tier,
COUNT(Partner_id) as each_tire_partners
FROM Partners
group by partner_tier

--28 :- Find total cancellations by tier.
SELECT
    p.partner_tier,
    p.partner_name,
    COUNT(b.booking_id) AS total_cancellations
FROM Partners AS p
JOIN Bookings AS b
    ON p.partner_id = b.partner_id
WHERE b.booking_status = 'Cancelled' 
GROUP BY p.partner_tier,
        p.partner_name
ORDER BY total_cancellations DESC;

-- 🟡 Level 4 — GROUP BY + HAVING--
--Q29 :- Find partners who have completed more than 20 bookings.
SELECT 
    partner_id
FROM Bookings
where booking_status = 'Completed'
group by partner_id
having count(*) > 20;

--Q30 :- Find service types generating more than ₹50,000 revenue.
SELECT 
    booking_type,
SUM(booking_price) as total_revenue
FROM Bookings
GROUP BY booking_type
HAVING SUM(booking_price) >50000

--Q31 :- Find customers who have made more than 3 bookings.
SELECT 
    customer_id,
count(booking_id) as total_bookings
FROM Bookings
GROUP BY customer_id
HAVING COUNT(booking_id) >3
         /*-*/
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(b.booking_id) AS total_bookings
FROM Customers AS c
JOIN Bookings AS b
    ON c.customer_id = b.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING COUNT(b.booking_id) < 5;

--Q32 :-Find partners whose average booking value is greater than ₹1,000.
SELECT 
    partner_id,
    AVG(booking_price) as avg_booking_price
FROM Bookings
group by partner_id
having avg(booking_price) >1000
          /*--*/
select
    p.partner_id,
    avg(b.booking_price) as avg_booking
from Partners as p
left join Bookings as b
    on p.partner_id = b.partner_id
    group by p.partner_id
having avg(b.booking_price) >1000

--Q33 :- Find areas having more than 20 customers.
SELECT
    city,
    COUNT(customer_id) AS total_customers
FROM Customers
GROUP BY city
HAVING COUNT(customer_id) > 20;

select partner_name
from Partners

select * from partners
select * from customers
select * from bookings

CREATE INDEX IX_PARTNERS
ON PARTNERS(PARTNER_NAME)

SELECT *
FROM Partners
WHERE partner_name = 'Manoj Sharma'

drop index IX_PARTNERS
ON PARTNERS;

Create view termite_Bookings as
select
booking_id,
customer_id,
partner_id
from Bookings
where booking_type ='Termite'

select *
from termite_Bookings

ALTER VIEW Termite_Bookings as
select
booking_id,
customer_id,
partner_id,
booking_status
from Bookings
where booking_type ='Termite'

select *
from termite_Bookings

Create index IX_Bookings 
on bookings(service_variant,booking_price)

select
service_variant,
booking_price
from bookings 
where service_variant = '1 BHK' and booking_price >1500


select
service_variant,
sum(booking_price) 
from bookings 
where service_variant = '1 BHK'
group by service_variant
having sum(booking_price)>1500


