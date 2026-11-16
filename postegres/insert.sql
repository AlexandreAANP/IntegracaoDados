    INSERT INTO Person (Person_ID, First_Name, Last_Name, Email, Phone, Date_Of_Birth) VALUES
    (1, 'Alice', 'Smith', 'alice.smith@email.com', '555-0211', '1985-04-12'),
    (2, 'Bob', 'Smith', 'bob.smith@email.com', '555-0222', '1988-09-25'),
    (3, 'Charlie', 'Smith', 'charlie.smith@email.com', '555-0233', '2012-06-15'),
    (4, 'John', 'Doe', 'john.doe@email.com', '555-0303', '1990-11-05'),
    (5, 'Sarah', 'Connor', 'sarah.connor@gym.example', '555-1101', NULL),
    (6, 'Jordan', 'Lee', 'jordan.lee@gym.example', '555-1102', NULL),
    (7, 'Taylor', 'Morgan', 'taylor.morgan@gym.example', '555-2201', NULL),
    (8, 'Emma', 'Johnson', 'emma.johnson@email.com', '555-0404', '1993-02-18'),
    (9, 'Liam', 'Brown', 'liam.brown@email.com', '555-0411', '1987-07-22'),
    (10, 'Olivia', 'Davis', 'olivia.davis@email.com', '555-0422', '1995-03-09'),
    (11, 'Noah', 'Wilson', 'noah.wilson@gym.example', '555-1103', NULL),
    (12, 'Ava', 'Martinez', 'ava.martinez@gym.example', '555-1104', NULL),
    (13, 'Mia', 'Thompson', 'mia.thompson@email.com', '555-0505', '2000-12-11'),
    (14, 'Ethan', 'Garcia', 'ethan.garcia@email.com', '555-0511', '1989-05-17'),
    (15, 'Sophia', 'Lee', 'sophia.lee@gym.example', '555-2202', NULL),
    (16, 'James', 'Clark', 'james.clark@gym.example', '555-2203', NULL),
    (17, 'Priya', 'Patel', 'priya.patel@email.com', '555-0606', '1991-08-29'),
    (18, 'Daniel', 'Moore', 'daniel.moore@email.com', '555-0611', '1984-01-30'),
    (19, 'Grace', 'Hughes', 'grace.hughes@email.com', '555-0707', '1997-04-05'),
    (20, 'Lucas', 'King', 'lucas.king@email.com', '555-0711', '1986-06-21'),
    (21, 'Harper', 'Scott', 'harper.scott@email.com', '555-0722', '1994-09-14'),
    (22, 'Benjamin', 'Adams', 'benjamin.adams@email.com', '555-0733', '1981-03-18'),
    (23, 'Chloe', 'Baker', 'chloe.baker@email.com', '555-0744', '1998-11-28'),
    (24, 'Henry', 'Turner', 'henry.turner@gym.example', '555-2204', NULL),
    (25, 'Ella', 'Parker', 'ella.parker@gym.example', '555-2205', NULL),
    (26, 'Michael', 'Evans', 'michael.evans@email.com', '555-0808', '1988-12-03'),
    (27, 'Isabella', 'Rodriguez', 'isabella.rodriguez@email.com', '555-0811', '1996-07-09'),
    (28, 'Logan', 'Perez', 'logan.perez@email.com', '555-0822', '1992-01-25'),
    (29, 'Amelia', 'Hill', 'amelia.hill@email.com', '555-0833', '1990-10-17'),
    (30, 'Mateo', 'Young', 'mateo.young@gym.example', '555-2206', NULL);

    INSERT INTO Client (Client_ID) VALUES
    (1), (2), (3), (4), (8), (9), (10), (13), (14), (17), (18), (19), (20), (21), (22), (23), (26), (27), (28), (29);

    INSERT INTO Gym (Gym_ID, Name, Address, Phone, Opening_Time, Closing_Time) VALUES
    (1, 'Downtown Athletic Club', '123 Downtown Blvd, City Center', '555-1000', '06:00:00', '22:00:00'),
    (2, 'Suburban Fitness Hub', '456 Westend Mall, North District', '555-2000', '05:00:00', '23:00:00'),
    (3, 'Harbor Strength Studio', '789 Waterfront Ave, Marina District', '555-3000', '06:30:00', '21:30:00'),
    (4, 'Northside Wellness Center', '101 Maple Avenue, North Hill', '555-4000', '05:30:00', '22:30:00');

    INSERT INTO Staff (Staff_ID, FK_GYM_ID, Role, Hire_Date, Status) VALUES
    (5, 1, 'Instructor', '2023-03-15', 'Active'),
    (6, 1, 'Instructor', '2022-08-01', 'Active'),
    (7, 2, 'Instructor', '2024-01-10', 'Active'),
    (11, 1, 'Manager', '2021-02-12', 'Active'),
    (12, 2, 'Manager', '2021-11-05', 'Active'),
    (15, 3, 'Trainer', '2024-05-01', 'Active'),
    (16, 3, 'Coach', '2023-09-10', 'Active'),
    (24, 4, 'Instructor', '2022-06-14', 'Active'),
    (25, 4, 'Manager', '2020-11-01', 'Active'),
    (30, 4, 'Trainer', '2024-03-12', 'Active');

    INSERT INTO Classes (Class_ID, FK_GYM_ID, FK_STAFF_ID, Class_Name, Description, Capacity, Instructor_Name, Schedule_Time) VALUES
    (1, 1, 5, 'HIIT Blast', 'High-intensity interval training to burn maximum calories.', 20, 'Sarah Connor', '2026-06-01 08:00:00'),
    (2, 1, 6, 'Vinyasa Yoga', 'Flowing sequences linking breath with movement.', 15, 'Jordan Lee', '2026-06-01 09:30:00'),
    (3, 2, 7, 'Spin & Spin', 'Indoor cycling endurance workout.', 25, 'Taylor Morgan', '2026-06-01 18:00:00'),
    (4, 1, 11, 'Strength Foundations', 'Beginner-friendly strength session for all fitness levels.', 18, 'Noah Wilson', '2026-06-02 07:30:00'),
    (5, 2, 12, 'Cycle Burn', 'High-energy cycling session for strength and endurance.', 22, 'Ava Martinez', '2026-06-02 17:30:00'),
    (6, 3, 15, 'Boxing Basics', 'Learn stance, footwork, and combinations in a controlled environment.', 16, 'Sophia Lee', '2026-06-03 18:00:00'),
    (7, 4, 24, 'Pilates Core Flow', 'Low-impact core strengthening and flexibility routine.', 18, 'Henry Turner', '2026-06-04 08:15:00'),
    (8, 4, 30, 'Bootcamp Circuit', 'Functional circuit training with strength and cardio intervals.', 20, 'Mateo Young', '2026-06-04 18:30:00');

    INSERT INTO Class_Client (FK_Class_ID, FK_Client_ID, Status) VALUES
    (1, 2, 'Enrolled'),
    (2, 2, 'Enrolled'),
    (1, 3, 'Enrolled'),
    (3, 3, 'Waitlisted'),
    (4, 1, 'Enrolled'),
    (4, 8, 'Waitlisted'),
    (5, 9, 'Enrolled'),
    (5, 10, 'Enrolled'),
    (6, 13, 'Enrolled'),
    (6, 14, 'Waitlisted'),
    (2, 4, 'Enrolled'),
    (3, 8, 'Enrolled'),
    (7, 19, 'Enrolled'),
    (7, 20, 'Waitlisted'),
    (8, 21, 'Enrolled'),
    (8, 22, 'Enrolled'),
    (7, 23, 'Enrolled'),
    (8, 27, 'Waitlisted'),
    (6, 28, 'Enrolled'),
    (5, 29, 'Enrolled');

    INSERT INTO Supplier (Supplier_ID, Name, Contact_Name, Email, Phone, Address, Status) VALUES
    (1, 'FitSupply Co.', 'Casey Reed', 'orders@fitsupply.example', '555-3001', '10 Warehouse Way', 'Active'),
    (2, 'CleanGym Products', 'Avery Quinn', 'sales@cleangym.example', '555-3002', '25 Supply Road', 'Active'),
    (3, 'Peak Performance Gear', 'Morgan Hill', 'support@peakperformancegear.example', '555-3010', '88 Harbor Lane', 'Active'),
    (4, 'Northline Wellness', 'Riley Price', 'sales@northlinewellness.example', '555-3020', '42 Industrial Park', 'Active');

    INSERT INTO Inventory (
        PRODUCT_ID, FK_GYM_ID, FK_SUPPLIER_ID, Name, Description, Category,
        Quantity, Type_Of_Quantity, Reorder_Level, Unit_Cost, Storage_Location
    ) VALUES
    (1, 1, 1, 'Resistance Bands', 'Assorted resistance bands for member use.', 'Fitness Supplies', 30, 'pieces', 10, 4.50, 'Storage Room A'),
    (2, 1, 2, 'Surface Disinfectant', 'Gym-safe disinfectant for equipment cleaning.', 'Cleaning Supplies', 12, 'liters', 5, 6.25, 'Janitor Closet'),
    (3, 2, 1, 'Yoga Mats', 'Non-slip mats for group classes.', 'Fitness Supplies', 18, 'pieces', 6, 12.00, 'Studio Storage'),
    (4, 1, 1, 'Kettlebell Set', 'Set of 6 kettlebells for strength circuits.', 'Strength Equipment', 8, 'sets', 3, 55.00, 'Strength Room'),
    (5, 2, 2, 'Floor Cleaner', 'Concentrated cleaner for rubberized flooring.', 'Cleaning Supplies', 20, 'liters', 6, 7.80, 'Maintenance Closet'),
    (6, 3, 3, 'Boxing Gloves', 'Training gloves sized for class use.', 'Training Gear', 12, 'pairs', 4, 28.50, 'Equipment Locker'),
    (7, 4, 4, 'Yoga Blocks', 'Foam yoga blocks for flexibility sessions.', 'Fitness Supplies', 16, 'pieces', 5, 9.25, 'Stretching Room'),
    (8, 4, 4, 'Towels', 'Gym towels for member use and recovery.', 'Apparel', 40, 'pieces', 12, 3.90, 'Laundry Room');

    INSERT INTO Class_Booking (Booking_ID, FK_Class_ID, FK_CLIENT_ID, Status) VALUES
    (1, 1, 1, 'Enrolled'),
    (2, 2, 2, 'Enrolled'),
    (3, 3, 4, 'Waitlisted'),
    (4, 4, 8, 'Enrolled'),
    (5, 5, 9, 'Enrolled'),
    (6, 6, 13, 'Enrolled'),
    (7, 7, 19, 'Enrolled'),
    (8, 8, 21, 'Enrolled'),
    (9, 7, 23, 'Waitlisted'),
    (10, 8, 27, 'Enrolled');

    INSERT INTO Membership_Plan (Plan_ID, Name, Description, Duration_Days, Price, Access_Type, Status) VALUES
    (1, 'Monthly All Access', 'Monthly access to the member home gym and group classes.', 30, 49.99, 'Home Gym + Classes', 'Active'),
    (2, 'Annual Multi-Gym', 'Annual access to all gym locations and group classes.', 365, 499.00, 'All Locations + Classes', 'Active'),
    (3, 'Off-Peak', 'Monthly access during off-peak hours.', 30, 29.99, 'Off-Peak Home Gym', 'Active'),
    (4, 'Student Flex', 'Flexible monthly access for student members.', 30, 19.99, 'Student Home Gym', 'Active'),
    (5, 'Personal Training Plus', 'Gym access with one PT session per month.', 60, 89.99, 'Home Gym + PT', 'Active');

    INSERT INTO Membership (Membership_ID, FK_CLIENT_ID, FK_GYM_ID, FK_PLAN_ID, Start_Date, End_Date, Status) VALUES
    (1, 1, 1, 1, '2026-11-01', '2026-11-30', 'Active'),
    (2, 2, 1, 2, '2026-01-01', '2026-12-31', 'Active'),
    (3, 4, 2, 3, '2026-11-01', '2026-11-30', 'Active'),
    (4, 8, 1, 1, '2026-01-15', '2026-12-15', 'Active'),
    (5, 9, 2, 4, '2026-06-01', '2026-12-31', 'Active'),
    (6, 10, 3, 3, '2026-11-05', '2026-12-05', 'Active'),
    (7, 13, 1, 2, '2026-09-10', '2027-09-09', 'Active'),
    (8, 19, 4, 4, '2026-02-01', '2026-12-31', 'Active'),
    (9, 20, 4, 5, '2026-03-12', '2026-09-10', 'Active'),
    (10, 21, 4, 1, '2026-05-01', '2026-11-30', 'Active'),
    (11, 22, 2, 2, '2026-01-20', '2026-12-20', 'Active'),
    (12, 23, 3, 3, '2026-07-01', '2026-12-31', 'Active');

    INSERT INTO Payment (Payment_ID, FK_Membership_ID, Amount, Payment_Date, Method, Status, Reference) VALUES
    (1, 1, 49.99, '2026-11-01 09:00:00', 'Credit Card', 'Paid', 'PAY-2026-001'),
    (2, 2, 499.00, '2026-01-01 10:30:00', 'Bank Transfer', 'Paid', 'PAY-2026-002'),
    (3, 3, 29.99, '2026-11-01 12:15:00', 'Debit Card', 'Paid', 'PAY-2026-003'),
    (4, 4, 49.99, '2026-01-15 08:30:00', 'Credit Card', 'Paid', 'PAY-2026-004'),
    (5, 5, 19.99, '2026-06-01 12:00:00', 'Debit Card', 'Paid', 'PAY-2026-005'),
    (6, 6, 29.99, '2026-11-05 13:45:00', 'Bank Transfer', 'Paid', 'PAY-2026-006'),
    (7, 7, 499.00, '2026-09-10 10:05:00', 'Credit Card', 'Paid', 'PAY-2026-007'),
    (8, 8, 19.99, '2026-02-01 09:00:00', 'Credit Card', 'Paid', 'PAY-2026-008'),
    (9, 9, 89.99, '2026-03-12 15:20:00', 'Bank Transfer', 'Paid', 'PAY-2026-009'),
    (10, 10, 49.99, '2026-05-01 11:10:00', 'Debit Card', 'Paid', 'PAY-2026-010'),
    (11, 11, 499.00, '2026-01-20 13:00:00', 'Credit Card', 'Paid', 'PAY-2026-011'),
    (12, 12, 29.99, '2026-07-01 12:05:00', 'Bank Transfer', 'Paid', 'PAY-2026-012');

    INSERT INTO Attendance (Attendance_ID, FK_CLIENT_ID, FK_GYM_ID, FK_Class_ID, Check_In, Check_Out) VALUES
    (1, 1, 1, 1, '2026-11-09 08:00:00', '2026-11-09 09:00:00'),
    (2, 2, 1, 2, '2026-11-09 09:15:00', '2026-11-09 10:15:00'),
    (3, 4, 2, NULL, '2026-11-09 17:30:00', '2026-11-09 18:45:00'),
    (4, 8, 1, 4, '2026-11-10 07:30:00', '2026-11-10 08:30:00'),
    (5, 9, 2, 5, '2026-11-10 17:30:00', '2026-11-10 18:30:00'),
    (6, 10, 3, 6, '2026-11-11 18:00:00', '2026-11-11 19:00:00'),
    (7, 13, 1, NULL, '2026-11-12 08:10:00', '2026-11-12 09:00:00'),
    (8, 19, 4, 7, '2026-11-13 08:15:00', '2026-11-13 09:15:00'),
    (9, 21, 4, 8, '2026-11-13 18:30:00', '2026-11-13 19:30:00'),
    (10, 23, 3, 6, '2026-11-14 18:05:00', '2026-11-14 19:00:00'),
    (11, 27, 4, 8, '2026-11-14 18:30:00', '2026-11-14 19:25:00'),
    (12, 29, 2, 5, '2026-11-15 17:45:00', '2026-11-15 18:45:00');

    INSERT INTO Equipment (Equipment_ID, FK_GYM_ID, Name, Category, Serial_Number, Purchase_Date, Condition, Status, Notes) VALUES
    (1, 1, 'Treadmill 1', 'Cardio', 'TM-DAC-001', '2024-02-15', 'Good', 'Active', 'Main cardio floor'),
    (2, 1, 'Cable Machine', 'Strength', 'CM-DAC-002', '2023-06-20', 'Fair', 'Active', 'Inspect cable periodically'),
    (3, 2, 'Spin Bike 1', 'Cardio', 'SB-SFH-001', '2025-01-10', 'Good', 'Active', 'Spin studio'),
    (4, 1, 'Rowing Machine', 'Cardio', 'RM-DAC-004', '2024-04-12', 'Good', 'Active', 'Back rower'),
    (5, 2, 'Foam Roller Rack', 'Recovery', 'FR-SFH-005', '2023-08-14', 'Good', 'Active', 'Recovery station'),
    (6, 3, 'Heavy Bag', 'Combat', 'HB-GYM-006', '2025-02-20', 'Fair', 'Active', 'Boxing wall station'),
    (7, 4, 'Pilates Reformer', 'Strength', 'PR-NWC-007', '2024-09-11', 'Good', 'Active', 'Studio reformer machines'),
    (8, 4, 'Battle Rope Station', 'Functional', 'BR-NWC-008', '2025-03-18', 'Good', 'Active', 'Outdoor training area');

    INSERT INTO Maintenance (Maintenance_ID, FK_Equipment_ID, FK_STAFF_ID, Reported_Date, Description, Cost, Status, Completed_Date) VALUES
    (1, 2, 5, '2026-11-05 11:00:00', 'Replace worn cable and inspect pulleys.', 85.00, 'Completed', '2026-11-07'),
    (2, 3, 7, '2026-11-08 14:30:00', 'Adjust resistance knob.', 25.00, 'Open', NULL),
    (3, 4, 11, '2026-11-11 10:30:00', 'Inspect rowing chain and tighten belt.', 60.00, 'Completed', '2026-11-12'),
    (4, 5, 12, '2026-11-13 09:00:00', 'Replace foam roller bin labels.', 12.00, 'Open', NULL),
    (5, 7, 25, '2026-11-14 14:00:00', 'Lubricate reformer rail and check safety straps.', 48.00, 'Completed', '2026-11-15'),
    (6, 8, 30, '2026-11-15 10:15:00', 'Tighten battle rope anchor point.', 18.00, 'Open', NULL);

    INSERT INTO Inventory_Transaction (Transaction_ID, PRODUCT_ID, FK_STAFF_ID, Transaction_Type, Quantity_Changed, Transaction_Date, Notes) VALUES
    (1, 1, 5, 'Stock In', 10, '2026-11-08 10:00:00', 'Received on purchase order 1.'),
    (2, 2, 6, 'Stock Out', -2, '2026-11-09 08:00:00', 'Cleaning supplies used.'),
    (3, 4, 11, 'Stock In', 5, '2026-11-10 09:15:00', 'Received kettlebell set shipment.'),
    (4, 5, 12, 'Stock Out', -3, '2026-11-12 08:45:00', 'Used for deep cleaning cycle.'),
    (5, 6, 15, 'Stock In', 6, '2026-11-12 16:00:00', 'New boxing gloves shipment.'),
    (6, 7, 25, 'Stock In', 8, '2026-11-14 09:00:00', 'Received new yoga blocks.'),
    (7, 8, 30, 'Stock Out', -4, '2026-11-15 07:30:00', 'Member towel set issued.');

    INSERT INTO Purchase_Order (
        Purchase_Order_ID, FK_SUPPLIER_ID, FK_GYM_ID, FK_STAFF_ID, Order_Date,
        Expected_Date, Received_Date, Status, Notes
    ) VALUES
    (1, 1, 1, 5, '2026-11-06', '2026-11-08', '2026-11-08', 'Received', 'Restock resistance bands.'),
    (2, 2, 1, 6, '2026-11-10', '2026-11-14', NULL, 'Pending', 'Monthly cleaning supplies order.'),
    (3, 1, 1, 11, '2026-11-11', '2026-11-14', '2026-11-14', 'Received', 'Kettlebell restock.'),
    (4, 3, 3, 15, '2026-11-13', '2026-11-16', NULL, 'Pending', 'Boxing equipment order.'),
    (5, 4, 4, 25, '2026-11-14', '2026-11-18', '2026-11-18', 'Received', 'Recovery accessories restock.'),
    (6, 4, 4, 30, '2026-11-15', '2026-11-19', NULL, 'Pending', 'Member towel order.');

    INSERT INTO Purchase_Order_Item (Purchase_Order_Item_ID, FK_PURCHASE_ORDER_ID, PRODUCT_ID, Quantity, Unit_Cost) VALUES
    (1, 1, 1, 10, 4.50),
    (2, 2, 2, 20, 6.25),
    (3, 3, 4, 5, 55.00),
    (4, 4, 6, 6, 28.50),
    (5, 5, 7, 8, 9.25),
    (6, 6, 8, 20, 3.90);