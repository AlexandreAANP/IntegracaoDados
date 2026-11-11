-- Query to retrieve client account details along with associated persons and their relationship types
SELECT 
    c.Name AS Client_Account,
    p.First_Name,
    p.Last_Name,
    p.Email,
    pc.Relationship_Type
FROM Client c
JOIN Person_Client pc ON c.Client_ID = pc.FK_Client_ID
JOIN Person p ON pc.FK_Person_ID = p.Person_ID
WHERE c.Client_ID = 2;


-- Check current enrollment numbers vs. capacity for a class
SELECT 
    cl.Class_ID,
    cl.Class_Name,
    cl.Capacity,
    COUNT(cc.FK_Client_ID) AS Current_Enrollments,
    (cl.Capacity - COUNT(cc.FK_Client_ID)) AS Available_Spots
FROM Classes cl
LEFT JOIN Class_Client cc ON cl.Class_ID = cc.FK_Class_ID AND cc.Status = 'Enrolled'
WHERE cl.Class_ID = 5 
GROUP BY cl.Class_ID, cl.Class_Name, cl.Capacity;


-- Query to retrieve the total number of classes each client is subscribed to
SELECT 
    c.Client_ID,
    c.Name AS Client_Name,
    COUNT(cc.FK_Class_ID) AS Total_Classes_Subscribed
FROM Client c
LEFT JOIN Class_Client cc ON c.Client_ID = cc.FK_Client_ID AND cc.Status = 'Enrolled'
GROUP BY c.Client_ID, c.Name
ORDER BY Total_Classes_Subscribed DESC;