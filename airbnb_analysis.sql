
--1. How many listings and what is the average price for each room type?

SELECT room_type,
       COUNT(*) AS total_listings,
       ROUND(AVG(price)::numeric, 2) AS avg_price
FROM listings
GROUP BY room_type
ORDER BY avg_price DESC;

/* insight:
room_type        total_listing avg-prive 
Entire home/apt	   4260	         375.68
Hotel room	         23	         226.67
Private room	    673	         204.28
Shared room	         22	          93.22
*/


--2. Which are the top 10 neighbourhoods by number of listings, and what is their average price?

SELECT neighbourhood_cleansed AS neighbourhood,
       COUNT(*) AS total_listings,
       ROUND(AVG(price)::numeric, 2) AS avg_price
FROM listings
GROUP BY neighbourhood_cleansed
ORDER BY total_listings DESC
LIMIT 10;



--3. Which neighbourhoods are the most expensive (20 listings)

SELECT neighbourhood_cleansed AS neighbourhood,
       COUNT(*) AS total_listings,
       ROUND(AVG(price)::numeric, 2) AS avg_price
FROM listings
GROUP BY neighbourhood_cleansed
HAVING COUNT(*) >= 20
ORDER BY avg_price DESC
LIMIT 10;

/*Insight: De Pijp - Rivierenbuurt has the highest average price at 371.98 EUR 
across 640 listings.*/



--4. Checking which listing columns hold the superhost flag and ratings

SELECT host_is_superhost,
       price,
       review_scores_rating
FROM listings
WHERE host_is_superhost IS NOT NULL
ORDER BY host_is_superhost;

SELECT host_is_superhost,
       COUNT(*) AS total_listings,
       ROUND(AVG(price)::numeric, 2) AS avg_price,
       ROUND(AVG(review_scores_rating)::numeric, 2) AS avg_rating
FROM listings
WHERE host_is_superhost IS NOT NULL
GROUP BY host_is_superhost;

/*Insight: Superhosts charge on average 277.24 EUR per night, about 63.85 EUR
(19%) less than regular hosts (341.09 EUR), while their average rating is
slightly higher (4.87 vs 4.82).*/



-- 5. How many hosts own more than one listing?

--total hosts
SELECT COUNT(DISTINCT host_id) AS total_hosts
FROM listings;

--host with multiple listings
SELECT COUNT(*) AS hosts_with_multiple_listings
FROM (
    SELECT host_id
    FROM listings
    GROUP BY host_id
    HAVING COUNT(*) > 1
) AS multi_hosts;

/*Insight: 441 of 4,885 hosts (9.0%) own more than one listing, while the
remaining 4,444 hosts (91.0%) list a single property. Multi-listing hosts
are a small share of all hosts.*/



-- Q6: How does the average price change with the number of guests a listing accommodates?

SELECT accommodates,
       COUNT(*) AS total_listings,
       ROUND(AVG(price)::numeric, 2) AS avg_price
FROM listings
GROUP BY accommodates
ORDER BY accommodates;

/*
Insight: Average price rises with capacity, from 119.44 EUR for 1 guest to
259.05 EUR for 2, 429.71 EUR for 4 and 471.74 EUR for 6 guests. Listings for
2 guests (3,134) and 4 guests (1,909) make up about 84% of the cleaned dataset.
Groups above 6 guests have very few listings (1 to 22), so their averages are
not reliable and do not follow the same smooth trend.
*/