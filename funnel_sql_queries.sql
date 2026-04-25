CREATE DATABASE funnel_analysis;
USE funnel_analysis;

SELECT * FROM funnel_analysis.funnel_dataset;

#1. How many users are at each stage (visit → signup → purchase)?
SELECT event_type, COUNT(DISTINCT user_id) AS users
FROM funnel_dataset
GROUP BY event_type;

/*
The no. of users at each stage are as follows:-
1. add_to_cart = 3026
2. purchase = 1033
3. signup = 5988
4. visit = 10000
*/

#2. What percentage of visitors sign up?
SELECT 
    (COUNT(DISTINCT CASE WHEN event_type = 'signup' THEN user_id END) * 100.0) /
    COUNT(DISTINCT CASE WHEN event_type = 'visit' THEN user_id END) AS signup_rate
FROM funnel_dataset;

# The percentage of visitors sign up is 59.880 %.


#3. Which traffic source brings the most conversions?
SELECT traffic_source, COUNT(*) AS conversions
FROM funnel_dataset
WHERE conversion = 1
GROUP BY traffic_source
ORDER BY conversions DESC
limit 1;

/*
The Traffic source that brings the most conversions is "Organic" conversions about 541.
*/

#4. Which locations have highest conversions?
SELECT location,
       COUNT(DISTINCT CASE WHEN conversion = 1 THEN user_id END) AS conversions
FROM funnel_dataset
GROUP BY location
ORDER BY conversions DESC;

/*
Kolkata has the highest conversions of 232.
and the rest one are as follows:-
1. Mumbai = 213
2. Chennai = 203
3. Delhi = 194
4. Bangalore = 191
*/

#5. How many users converted?
SELECT COUNT(DISTINCT user_id) AS converted_users
FROM funnel_dataset
WHERE conversion = 1;

# total no. of users that converted are 1033.

#6. What is the average time spent by users?
SELECT AVG(time_spent_sec) AS avg_time_spent
FROM funnel_dataset;

# the Average time spent by users is 302.67 seconds. 

#7. How many users completed full funnel (visit + signup + purchase)?
SELECT COUNT(*) AS full_funnel_users
FROM (
    SELECT user_id
    FROM funnel_dataset
    GROUP BY user_id
    HAVING COUNT(DISTINCT event_type) = 3
) t;

#The total no. of users who completed full funnel are 1,993 users.



