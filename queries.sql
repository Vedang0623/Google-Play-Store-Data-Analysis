-- ==========================================
-- Google Play Store Dataset SQL Queries
-- ==========================================

-- Query 1: Display apps with Rating greater than 4.5
SELECT App, Category, Rating
FROM apps
WHERE Rating > 4.5;

-- Query 2: Count apps and average rating by category
SELECT Category,
       COUNT(*) AS Total_Apps,
       AVG(Rating) AS Avg_Rating
FROM apps
GROUP BY Category;

-- Query 3: Categories having more than 100 apps
SELECT Category,
       COUNT(*) AS Total_Apps
FROM apps
GROUP BY Category
HAVING COUNT(*) > 100;

-- Query 4: Top 10 most reviewed apps
SELECT App, Reviews
FROM apps
ORDER BY Reviews DESC
LIMIT 10;

-- Query 5: Apps priced between $1 and $5
SELECT App, Price
FROM apps
WHERE Price BETWEEN 1 AND 5;

-- Query 6: Highly rated apps with more than 100,000 installs
SELECT App,
       Category,
       Rating,
       Installs
FROM apps
WHERE Rating > 4
  AND Installs > 100000;
