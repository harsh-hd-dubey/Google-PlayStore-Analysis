use playstore_db;

CREATE TABLE play_store_apps (
app_name  varchar(255),
category  varchar(50),    
rating    decimal(2,1),   
reviews   int,
installs   bigint,    
app_type   varchar(10),
price    decimal(6,2),
content_rating varchar(30),
genres  varchar(100),
last_updated  date,
current_ver  varchar(50),  
android_ver  varchar(30),
size_mb   decimal(8,3),
min_android decimal(3,1));

select @@secure_file_priv;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/googleplaystore.csv'
INTO TABLE play_store_apps
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(app_name, category, @rating, reviews, installs, app_type, price,
content_rating, genres, @last_updated, current_ver, android_ver, @size_mb,
@min_android)
SET
rating = NULLIF(NULLIF(LOWER(TRIM(REPLACE(@rating, '\r', ''))), ''), 'null'),
last_updated = CASE
    WHEN LOWER(TRIM(@last_updated)) IN ('', 'null', 'nan') THEN NULL
    WHEN TRIM(@last_updated) LIKE '____-__-__' THEN STR_TO_DATE(TRIM(@last_updated), '%Y-%m-%d')
    ELSE STR_TO_DATE(TRIM(@last_updated), '%d-%m-%Y')
END,
size_mb = NULLIF(NULLIF(LOWER(TRIM(REPLACE(@size_mb, '\r', ''))), ''), 'null'),
min_android = NULLIF(NULLIF(LOWER(TRIM(REPLACE(@min_android, '\r', ''))), ''), 'null');

select * from play_store_apps;

create view Total_apps as 
  select count(app_name) as Total_apps from play_store_apps;

create view Total_Installs as 
  select sum(installs) as total_installs from play_store_apps;
  
create view Avg_Rating as 
  select avg(rating) as avg_rating from play_store_apps;
  
create view Paid_apps as
  select count(app_type) as count_paid_app from play_store_apps
    where app_type = "Paid";
    
create view Free_apps as
  select count(app_type) as count_Free_app from play_store_apps
    where app_type = "Free";

create view Paid_app_revenue as
   select sum(price) as paid_app_revenue from play_store_apps
     where app_type = "Paid";

create view Total_review as 
   select sum(reviews) as total_review from play_store_apps;
   
 create view review_per_100_installs as
   select (sum(reviews)/sum(installs))*100 as revire_per_100_installs from play_store_apps;
   
  create view  missing_rating_apps_count as
   SELECT COUNT(*) AS missing_rating_apps FROM play_store_apps WHERE Rating IS NULL;
  
  create view apps_count_sizegreather50 as 
   SELECT COUNT(*) AS heavy_apps FROM play_store_apps WHERE Size_MB > 50;
   
  CREATE VIEW PAID_APPS_REVIEWS_Q AS 
   SELECT APP_TYPE, SUM(REVIEWS) AS PAID_APPS_REVIEW FROM PLAY_STORE_APPS GROUP BY APP_TYPE;
   
  CREATE VIEW PAID_APPS_INSTALLS AS 
   SELECT APP_TYPE, SUM(INSTALLS) AS PAID_APPS_INSTALLS FROM PLAY_STORE_APPS GROUP BY APP_TYPE;
   

# Q.1 How many apps are there, category-wise?   
create view  apps_category_wise_1 as
SELECT
category,
COUNT(*) as total_apps                          
FROM play_store_apps
GROUP BY category
ORDER BY total_apps DESC ;

select * from apps_category_wise_1;

  
 # Q.2 Find the top 10 categories with the highest number of installs?   
create view  category_wise_installs_2 as
SELECT
category,
sum(installs) as total_installs                          
FROM play_store_apps
GROUP BY category
ORDER BY total_installs DESC 
limit 10 ;

 # Q.3 Find the top 10 categories with the highest number of Reviews ?   
create view  category_wise_review_3 as
SELECT
category,
sum(reviews) as total_review                          
FROM play_store_apps
GROUP BY category
ORDER BY total_review DESC ; 

# Q.4 How many Free and Paid apps are listed on the Play Store?
create view free_paid_apps_4 as
SELECT app_type, COUNT(*) AS app_count
FROm play_store_apps
GROUP BY app_type;

# Q.5 Which 5 apps have the highest number of installs(ranked by reviews)?
create view appname_wise_installs_5 as
SELECT app_name,installs
FROM play_store_apps
ORDER BY Installs DESc,reviews desc
limit 5;

# Q.6 How many apps have an exact rating of 5.0?
# 6 b: Among apps rated 5.0, which 5 have the highest number of reviews?
create view apps_rating5_6a as
SELECT COUNT(*) AS perfect_rating_apps
FROM play_store_apps
WHERE Rating = 5.0;

create view apps_rating_review_6b as
SELECT App_name,Reviews
FROM play_store_apps
WHERE Rating = 5.0
ORDER BY Reviews DESC
LIMIT 5;

SELECT * FROM APPS_RATING_REVIEW_6B;

# Q.7 7a: What are the top 5 most expensive paid apps overall?
# 7b: What are the top 5 most expensive regular paid apps priced under $50?
create view apps_paidtop5_7a as
SELECT App_name, Price
FROM play_store_apps
WHERE app_type = 'Paid'
ORDER BY Price DESC
LIMIT 5;

create view apps_paidless50_7b as 
SELECT app_name, price
FROM play_store_apps
WHERE app_type = 'Paid' AND Price < 50
ORDER BY Price DESC
LIMIT 5;

# Q.8 How many apps fall under each age group (Content Rating)?

create view content_rating_8 as
SELECT content_rating, 
COUNT(*) AS app_count
FROM play_store_apps
GROUP BY content_rating
ORDER BY app_count DESC;


# Q.9 Which 5 categories have the highest number of apps with missing ratings?

create view  missing_rating_category_apps_9 as
SELECT category,COUNT(*) AS missing_rating_apps
FROM play_store_apps
where rating is null
group by category 
order by missing_rating_apps desc
limit 5;

# Q.10  What are the top 5 largest apps (ordered by installs)?
create view apps_size_installs_10 as
SELECT app_name,Size_MB
FROM play_store_apps
WHERE Size_MB IS NOT NULL
ORDER BY Size_MB DESC, Installs DESC
LIMIT 5;

SELECT * FROM APPS_SIZE_INSTALLS_10;

# Q.11 Which categories have more than 200 rated apps and an average rating above 4.20?
create view Q_11 as
SELECT 
    Category,
    COUNT(*) AS total_apps,
    ROUND(AVG(Rating), 2) AS avg_rating
FROM play_store_apps
WHERE Rating IS NOT NULL
GROUP BY Category
HAVING COUNT(*) > 200 AND AVG(Rating) > 4.20
ORDER BY avg_rating DESC;
  
# Q.12 Top 5 Revenue-Generating Paid Categories ,Calculate the estimated revenue for 
# Paid apps and list the top 5 categories ?
create view Q_12 as
SELECT 
    Category,
    COUNT(*) AS paid_apps,
    ROUND(SUM(Price * Installs), 2) AS est_revenue
FROM play_store_apps
WHERE app_type = 'Paid' 
GROUP BY Category
ORDER BY est_revenue DESC
LIMIT 5;



# Q.13 Find the top 5 apps in the Tools category whose installs are higher than the overall Play Store average ?
create view Q_13 as
SELECT 
    app_name,
    Installs,
    Reviews,
    Rating
FROM play_store_apps
WHERE Category = 'Tools'
  AND Installs > (SELECT AVG(Installs) FROM play_store_apps)
ORDER BY Installs DESC, Reviews DESC
LIMIT 5;

# Q.14 Most-Reviewed App in Each Major Category Find the #1 most-reviewed app within each of these 5 categories
# : Game, Social, Communication, Tools, and Family.?
create view Q_14 as
WITH ranked_apps AS (
    SELECT 
        Category,
        app_name,
        Reviews,
        Installs,
        Rating,
        ROW_NUMBER() OVER (PARTITION BY Category ORDER BY Reviews DESC) AS rnk
    FROM play_store_apps
    WHERE Category IN ('Game', 'Social', 'Communication', 'Tools', 'Family')
)
SELECT Category, App_name, Reviews, Installs, Rating
FROM ranked_apps
WHERE rnk = 1
ORDER BY Reviews DESC;






  