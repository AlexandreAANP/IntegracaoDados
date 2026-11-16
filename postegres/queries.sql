-- 1. List clients with their current memberships, plans, and home gym.
SELECT
    c.Client_ID,
    p.First_Name || ' ' || p.Last_Name AS Client_Name,
    c.Status AS Client_Status,
    m.Membership_ID,
    mp.Name AS Plan_Name,
    m.Start_Date,
    m.End_Date,
    m.Status AS Membership_Status,
    g.Name AS Gym_Name
FROM Client c
JOIN Person p ON p.Person_ID = c.Client_ID
LEFT JOIN Membership m
    ON m.FK_CLIENT_ID = c.Client_ID
    AND m.Status = 'Active'
LEFT JOIN Membership_Plan mp ON mp.Plan_ID = m.FK_PLAN_ID
LEFT JOIN Gym g ON g.Gym_ID = m.FK_GYM_ID
ORDER BY Client_Name, m.End_Date;

-- 2. Show each class with its gym, instructor, enrolled count, and open spots.
SELECT
    cl.Class_ID,
    cl.Class_Name,
    g.Name AS Gym_Name,
    instructor.First_Name || ' ' || instructor.Last_Name AS Instructor_Name,
    cl.Schedule_Time,
    cl.Capacity,
    SUM(CASE WHEN b.Status = 'Enrolled' THEN 1 ELSE 0 END) AS Enrolled_Count,
    SUM(CASE WHEN b.Status = 'Waitlisted' THEN 1 ELSE 0 END) AS Waitlisted_Count,
    cl.Capacity - SUM(CASE WHEN b.Status = 'Enrolled' THEN 1 ELSE 0 END) AS Available_Spots
FROM Classes cl
JOIN Gym g ON g.Gym_ID = cl.FK_GYM_ID
LEFT JOIN Staff s ON s.Staff_ID = cl.FK_STAFF_ID
LEFT JOIN Person instructor ON instructor.Person_ID = s.Staff_ID
LEFT JOIN Class_Booking b ON b.FK_Class_ID = cl.Class_ID
GROUP BY
    cl.Class_ID,
    cl.Class_Name,
    g.Name,
    instructor.First_Name,
    instructor.Last_Name,
    cl.Schedule_Time,
    cl.Capacity
ORDER BY cl.Schedule_Time;

-- 3. Summarize paid revenue by gym and membership plan.
SELECT
    g.Gym_ID,
    g.Name AS Gym_Name,
    mp.Name AS Plan_Name,
    COUNT(pay.Payment_ID) AS Paid_Payment_Count,
    SUM(pay.Amount) AS Total_Revenue
FROM Payment pay
JOIN Membership m ON m.Membership_ID = pay.FK_Membership_ID
JOIN Gym g ON g.Gym_ID = m.FK_GYM_ID
JOIN Membership_Plan mp ON mp.Plan_ID = m.FK_PLAN_ID
WHERE pay.Status = 'Paid'
GROUP BY g.Gym_ID, g.Name, mp.Plan_ID, mp.Name
ORDER BY Total_Revenue DESC;