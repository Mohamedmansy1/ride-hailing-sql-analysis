use company;

select top 10 *
from trips
ORDER BY trips.requested_at Asc;

-- TOP 10 TRIPS BY DATE

select *
from trips
where surge_multiplier >= 2.0 ; 

-- all trips greater than (2.0) by surge_multiplier

select count (*) as riders_joind_at_2023
from riders
where year(created_at) = 2023 ;
-- num of riders joined at 2023

select count (*) as users_joind_at_2023
from users
where year(date_joined) = 2023 ;
-- num of users joined at 2023

select count(*) as num_of_cancelled_trips
from trips 
where status ='cancelled';

-- num_of_cancelled_trips

select top 10 comment , rating
from reviews
order by reviewed_at DESC
--top 10 of comment and rating by the dataset


select AVG(total_fare) as avg_revenue_for_cash
from trips
WHERE payment_method ='cash';
--avg_revenue_for_payment_method(cash)


select AVG(total_fare) as avg_revenue_for_card
from trips
WHERE payment_method ='card';

--avg_revenue_for_payment_method(caed)

select AVG(total_fare) as avg_revenue_for_wallet
from trips
WHERE payment_method ='wallet';


--avg_revenue_for_payment_method(wallet)

select count(*) * 1.0 / count(distinct rider_id) as avg_completed_trips_per_rider
from trips
WHERE status ='completed';
--avg completed_tripsfor all rders


select count (*) as num_of_drivers_is_not_active
from drivers
WHERE is_active ='false';
--num_of_drivers_is_not_active

SELECT TOP 1 vehicle_make, COUNT(*) AS drivers
FROM drivers
WHERE is_active = 1
GROUP BY vehicle_make
ORDER BY drivers DESC;
-- Which vehicle make is most common among active drivers?


SELECT YEAR(paid_at) AS year, MONTH(paid_at) AS month, SUM(amount) AS total_refunded
FROM payments
WHERE status = 'refunded'
GROUP BY YEAR(paid_at), MONTH(paid_at)
ORDER BY year, month;
--What is the total refunded amount per month?

SELECT rider_id, MIN(requested_at) AS first_trip, MAX(requested_at) AS last_trip
FROM trips
GROUP BY rider_id
ORDER BY rider_id;

--For each rider, show their first and most recent trip date

select top 10 *
from riders
ORDER BY rating DESC ;
-- top 10 riders by rating
select top 10 *
from riders
ORDER BY rating asc ;
-- bottom 10 riders by rating

select AVG(riders.rating) as avg_rating
from riders ;
-- avg rating (riders)

SELECT riders.rider_id, users.name, riders.rating
FROM riders 
join users on users.user_id = riders.user_id
WHERE riders.rating > (SELECT AVG(rating) FROM dbo.riders)
ORDER BY riders.rating DESC;
-- riders his rating better than avg 


SELECT riders.rider_id, users.name, riders.rating
FROM riders 
join users on users.user_id = riders.user_id
WHERE riders.rating < (SELECT AVG(rating) FROM dbo.riders)
ORDER BY riders.rating DESC;

-- riders his rating bad than avg
select count(*) as totalin_progress
from trips
WHERE status = 'in_progress' ;
-- total in_progress trips 

select count(*) as totalcancelled
from trips
WHERE status = 'cancelled' ;
-- total canceled trips

select count(*) as totalcompleted
from trips
WHERE status = 'completed' ;
-- total number of completed trips

select count(*) as total_users_in_Chicago
from users
WHERE city = 'Chicago' ;
--total_users_in_Chicago

select count(*) as total_users_in_Los_Angeles
from users
WHERE city = 'Los Angeles' ;
--total_users_in_Los_Angeles

select count(*) as total_users_in_New_York
from users
WHERE city = 'New York' ;
-- total_users_in_New_York

select count(*) as total_users_in_Houston
from users
WHERE city = 'Houston' ;
-- total_users_in_Houston

select users.city , users.name , SUM (payments.amount) as revenue 
from payments 
JOIN trips ON trips.trip_id = payments.trip_id
join drivers on drivers.driver_id = trips.driver_id
join users on users.user_id = drivers.user_id
WHERE payments.status = 'success'
GROUP BY users.city, drivers.driver_id, users.name
ORDER BY users.city, revenue DESC;

--top 10 drivers by revnue
select TOP 10 *
from drivers
ORDER BY rating DESC;
-- top 10 drivers by rating

select TOP 10 *
from drivers
ORDER BY rating ASC;
 
--bottom 10 drivers by rating

SELECT trips.total_fare ,users.name
FROM trips
JOIN payments ON trips.trip_id = payments.trip_id
join drivers on drivers.driver_id = trips.driver_id
join users on users.user_id = drivers.user_id
WHERE trips.status = 'completed'
  AND total_fare > (SELECT AVG(total_fare) FROM dbo.trips WHERE status = 'completed')
ORDER BY total_fare DESC;
-- drivers better than avg


SELECT trips.total_fare ,users.name
FROM trips
JOIN payments ON trips.trip_id = payments.trip_id
join drivers on drivers.driver_id = trips.driver_id
join users on users.user_id = drivers.user_id
WHERE trips.status = 'completed'
  AND total_fare < (SELECT AVG(total_fare) FROM dbo.trips WHERE status = 'completed')
ORDER BY total_fare DESC;

-- drivers bad then avg

select avg(total_fare) as avg_total_fare
from trips
WHERE status ='completed';
-- avg_total_fare

select avg(duration_mins) as avg_duration_mins
from trips 
WHERE status ='completed';
-- avg_duration_mins
select avg(distance_km) as avg_distance_km
from trips 
WHERE status ='completed';
-- avg_distance_km
select count(*) as num_cash_pay
from trips
WHERE payment_method = 'cash'   and status ='completed';
-- count of trips payment is cash_pay
select count(*) as num_card_pay
from trips
WHERE payment_method = 'card' and status ='completed';
-- count of trips payment is card_pay

select count(*) as num_wallet_pay
from trips
WHERE payment_method = 'wallet' and status ='completed';
-- count of trips payment is wallet_pay

select SUM(total_fare) as gross_revenue
from trips
WHERE status ='completed';
-- revenue

SELECT
    DATEPART(HOUR, requested_at)   AS hour_of_day,
    COUNT(*)                       AS total_trips,
    SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) AS completed_trips
FROM dbo.trips
GROUP BY DATEPART(HOUR, requested_at)
ORDER BY total_trips DESC;
--Which hours of the day are the busiest (peak hours)?

SELECT
    DATEPART(HOUR, requested_at)   AS hour_of_day,
    COUNT(*)                       AS total_trips,
    SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_trips
FROM dbo.trips
GROUP BY DATEPART(HOUR, requested_at)
ORDER BY total_trips DESC ;
-- Q: Which hour has the highest cancellation rate (worst hour)?

select top 10
trip_id, status, total_fare, zone_name AS pickup_zone, city
from trips
INNER JOIN locations 
ON	trips.pickup_location_id = locations.location_id;
--What are the top 10 pickup zone and city for each trip?

select top 10
trip_id, status, total_fare, zone_name AS dropoff, city
from trips
INNER JOIN locations 
ON	trips.dropoff_location_id = locations.location_id;
-- What are the top 10 dropoff zone and city for each trip?


SELECT YEAR(requested_at) AS yr, MONTH(requested_at) AS mn,
       COUNT(*) AS trips, SUM(total_fare) AS gross_revenue
FROM dbo.trips WHERE status = 'completed'
GROUP BY YEAR(requested_at), MONTH(requested_at)
ORDER BY yr, mn;
-- monthly trips and revenue

SELECT cancelled_by, reason, COUNT(*) AS n
FROM dbo.cancellations
GROUP BY cancelled_by, reason
ORDER BY n DESC;
-- most common cancellation reasons
