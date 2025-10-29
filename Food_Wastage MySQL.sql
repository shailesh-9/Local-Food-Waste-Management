-- Q1. Number of Providers and Receivers in Each City
SELECT p.City, COUNT(DISTINCT p.Provider_ID) AS Total_Providers, COUNT(DISTINCT r.Receiver_ID) AS Total_Receivers
FROM providers_data p LEFT JOIN receivers_data r ON p.City = r.City
GROUP BY p.City;

-- Q2. Provider Type Contributing the Most Food
SELECT Provider_Type, COUNT(Food_ID) AS Total_Food_Items
FROM food_listings_data
GROUP BY Provider_Type
ORDER BY Total_Food_Items DESC LIMIT 1;

-- Q3. Contact Information of Providers in Each City
SELECT Name, City, Contact
FROM providers_data
ORDER BY City;

-- Q4. Receivers Who Claimed the Most Food
SELECT r.Name, r.City, COUNT(c.Claim_ID) AS Total_Claims
FROM claims_data c
JOIN receivers_data r ON c.Receiver_ID = r.Receiver_ID
GROUP BY r.Name, r.City
ORDER BY Total_Claims DESC;

-- Q5. Total Quantity of Food Available from All Providers
SELECT SUM(Quantity) AS Total_Quantity_Available
FROM food_listings_data;

-- Q6. City with the Highest Number of Food Listings
SELECT Location, COUNT(Food_ID) AS Total_Listings
FROM food_listings_data
GROUP BY Location
ORDER BY Total_Listings DESC LIMIT 1;

-- Q7. Most Commonly Available Food Types
SELECT Food_Type, COUNT(*) AS Count
FROM food_listings_data
GROUP BY Food_Type
ORDER BY Count DESC;

-- Q8. Number of Food Claims per Food Item
SELECT f.Food_Name, COUNT(c.Claim_ID) AS Total_Claims
FROM claims_data c
JOIN food_listings_data f ON c.Food_ID = f.Food_ID
GROUP BY f.Food_Name
ORDER BY Total_Claims DESC;

-- Q9. Provider with the Highest Number of Successful Claims
SELECT p.Name, COUNT(c.Claim_ID) AS Successful_Claims
FROM claims_data c
JOIN food_listings_data f ON c.Food_ID = f.Food_ID
JOIN providers_data p ON f.Provider_ID = p.Provider_ID
WHERE c.Status = 'Completed'
GROUP BY p.Name
ORDER BY Successful_Claims DESC LIMIT 1;

-- Q10. Percentage of Claims by Status
SELECT Status, ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM claims_data)),2) AS Percentage
FROM claims_data
GROUP BY Status;

-- Q11. Average Quantity of Food Claimed per Receiver
SELECT r.Name, AVG(f.Quantity) AS Avg_Quantity_Claimed
FROM claims_data c
JOIN receivers_data r ON c.Receiver_ID = r.Receiver_ID
JOIN food_listings_data f ON c.Food_ID = f.Food_ID
GROUP BY r.Name
ORDER BY Avg_Quantity_Claimed DESC;

-- Q12. Most Claimed Meal Type
SELECT Meal_Type, COUNT(c.Claim_ID) AS Claim_Count
FROM claims_data c
JOIN food_listings_data f ON c.Food_ID = f.Food_ID
GROUP BY Meal_Type
ORDER BY Claim_Count DESC LIMIT 1;

-- Q13. Total Quantity of Food Donated by Each Provider
SELECT p.Name, SUM(f.Quantity) AS Total_Quantity_Donated
FROM food_listings_data f
JOIN providers_data p ON f.Provider_ID = p.Provider_ID
GROUP BY p.Name
ORDER BY Total_Quantity_Donated DESC;

-- Q14. Top 5 Cities with the Most Claims
SELECT r.City, COUNT(c.Claim_ID) AS Total_Claims
FROM claims_data c
JOIN receivers_data r ON c.Receiver_ID = r.Receiver_ID
GROUP BY r.City
ORDER BY Total_Claims DESC LIMIT 5;

-- Q15. Top 5 Food Items with Highest Demand
SELECT f.Food_Name, COUNT(c.Claim_ID) AS Demand
FROM claims_data c
JOIN food_listings_data f ON c.Food_ID = f.Food_ID
GROUP BY f.Food_Name
ORDER BY Demand DESC LIMIT 5;
