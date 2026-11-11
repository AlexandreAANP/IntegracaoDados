    INSERT INTO Client (Client_ID, Name, Email, Phone, Address) VALUES
    (1, 'Fitness First Corp (Corporate)', 'hr@fitnessfirstcorp.com', '555-0101', '100 Business Rd, Suite 400'),
    (2, 'The Smith Family', 'smith.family@email.com', '555-0202', '452 Maple Street'),
    (3, 'John Doe (Individual)', 'john.doe@email.com', '555-0303', '789 Oak Avenue');

    INSERT INTO Gym (Gym_ID, Name, Address, Phone, Opening_Time, Closing_Time) VALUES
    (1, 'Downtown Athletic Club', '123 Downtown Blvd, City Center', '555-1000', '06:00:00', '22:00:00'),
    (2, 'Suburban Fitness Hub', '456 Westend Mall, North District', '555-2000', '05:00:00', '23:00:00');

    INSERT INTO Staff (Staff_ID, FK_GYM_ID, First_Name, Last_Name, Email, Phone, Role, Hire_Date, Status) VALUES
    (1, 1, 'Sarah', 'Connor', 'sarah.connor@gym.example', '555-1101', 'Instructor', '2023-03-15', 'Active'),
    (2, 1, 'Jordan', 'Lee', 'jordan.lee@gym.example', '555-1102', 'Instructor', '2022-08-01', 'Active'),
    (3, 2, 'Taylor', 'Morgan', 'taylor.morgan@gym.example', '555-2201', 'Instructor', '2024-01-10', 'Active');

    INSERT INTO Person (Person_ID, First_Name, Last_Name, Email, Phone, Date_Of_Birth, FK_CLIENT_ID) VALUES
    (1, 'Alice', 'Smith', 'alice.smith@email.com', '555-0211', '1985-04-12', 2),
    (2, 'Bob', 'Smith', 'bob.smith@email.com', '555-0222', '1988-09-25', 2),
    (3, 'Charlie', 'Smith', 'charlie.smith@email.com', '555-0233', '2012-06-15', 2),
    (4, 'John', 'Doe', 'john.doe@email.com', '555-0303', '1990-11-05', 3);


    INSERT INTO Person_Client (FK_Person_ID, FK_Client_ID, Relationship_Type) VALUES
    (1, 2, 'Primary Member'),
    (2, 2, 'Spouse'),
    (3, 2, 'Dependent'),
    (4, 3, 'Primary Member');


    INSERT INTO Classes (Class_ID, FK_GYM_ID, FK_STAFF_ID, Class_Name, Description, Capacity, Instructor_Name, Schedule_Time) VALUES
    (1, 1, 1, 'HIIT Blast', 'High-intensity interval training to burn maximum calories.', 20, 'Sarah Connor', '2026-06-01 08:00:00'),
    (2, 1, 2, 'Vinyasa Yoga', 'Flowing sequences linking breath with movement.', 15, 'Jordan Lee', '2026-06-01 09:30:00'),
    (3, 2, 3, 'Spin & Spin', 'Indoor cycling endurance workout.', 25, 'Taylor Morgan', '2026-06-01 18:00:00');


    INSERT INTO Class_Client (FK_Class_ID, FK_Client_ID, Status) VALUES
    (1, 2, 'Enrolled'),
    (2, 2, 'Enrolled'),
    (1, 3, 'Enrolled'), 
    (3, 3, 'Waitlisted'); 

    INSERT INTO Supplier (Supplier_ID, Name, Contact_Name, Email, Phone, Address, Status) VALUES
    (1, 'FitSupply Co.', 'Casey Reed', 'orders@fitsupply.example', '555-3001', '10 Warehouse Way', 'Active'),
    (2, 'CleanGym Products', 'Avery Quinn', 'sales@cleangym.example', '555-3002', '25 Supply Road', 'Active');

    INSERT INTO Inventory (
        PRODUCT_ID, FK_GYM_ID, FK_SUPPLIER_ID, Name, Description, Category,
        Quantity, Type_Of_Quantity, Reorder_Level, Unit_Cost, Storage_Location
    ) VALUES
    (1, 1, 1, 'Resistance Bands', 'Assorted resistance bands for member use.', 'Fitness Supplies', 30, 'pieces', 10, 4.50, 'Storage Room A'),
    (2, 1, 2, 'Surface Disinfectant', 'Gym-safe disinfectant for equipment cleaning.', 'Cleaning Supplies', 12, 'liters', 5, 6.25, 'Janitor Closet'),
    (3, 2, 1, 'Yoga Mats', 'Non-slip mats for group classes.', 'Fitness Supplies', 18, 'pieces', 6, 12.00, 'Studio Storage');

    INSERT INTO Class_Booking (Booking_ID, FK_Class_ID, FK_Person_ID, Status) VALUES
    (1, 1, 1, 'Enrolled'),
    (2, 2, 2, 'Enrolled'),
    (3, 3, 4, 'Waitlisted');

    INSERT INTO Membership_Plan (Plan_ID, Name, Description, Duration_Days, Price, Access_Type, Status) VALUES
    (1, 'Monthly All Access', 'Monthly access to the member home gym and group classes.', 30, 49.99, 'Home Gym + Classes', 'Active'),
    (2, 'Annual Multi-Gym', 'Annual access to all gym locations and group classes.', 365, 499.00, 'All Locations + Classes', 'Active'),
    (3, 'Off-Peak', 'Monthly access during off-peak hours.', 30, 29.99, 'Off-Peak Home Gym', 'Active');

    INSERT INTO Membership (Membership_ID, FK_Person_ID, FK_GYM_ID, FK_PLAN_ID, Start_Date, End_Date, Status) VALUES
    (1, 1, 1, 1, '2026-11-01', '2026-11-30', 'Active'),
    (2, 2, 1, 2, '2026-01-01', '2026-12-31', 'Active'),
    (3, 4, 2, 3, '2026-11-01', '2026-11-30', 'Active');

    INSERT INTO Payment (Payment_ID, FK_Membership_ID, Amount, Payment_Date, Method, Status, Reference) VALUES
    (1, 1, 49.99, '2026-11-01 09:00:00', 'Credit Card', 'Paid', 'PAY-2026-001'),
    (2, 2, 499.00, '2026-01-01 10:30:00', 'Bank Transfer', 'Paid', 'PAY-2026-002'),
    (3, 3, 29.99, '2026-11-01 12:15:00', 'Debit Card', 'Paid', 'PAY-2026-003');

    INSERT INTO Attendance (Attendance_ID, FK_Person_ID, FK_GYM_ID, FK_Class_ID, Check_In, Check_Out) VALUES
    (1, 1, 1, 1, '2026-11-09 08:00:00', '2026-11-09 09:00:00'),
    (2, 2, 1, 2, '2026-11-09 09:15:00', '2026-11-09 10:15:00'),
    (3, 4, 2, NULL, '2026-11-09 17:30:00', '2026-11-09 18:45:00');

    INSERT INTO Equipment (Equipment_ID, FK_GYM_ID, Name, Category, Serial_Number, Purchase_Date, Condition, Status, Notes) VALUES
    (1, 1, 'Treadmill 1', 'Cardio', 'TM-DAC-001', '2024-02-15', 'Good', 'Active', 'Main cardio floor'),
    (2, 1, 'Cable Machine', 'Strength', 'CM-DAC-002', '2023-06-20', 'Fair', 'Active', 'Inspect cable periodically'),
    (3, 2, 'Spin Bike 1', 'Cardio', 'SB-SFH-001', '2025-01-10', 'Good', 'Active', 'Spin studio');

    INSERT INTO Maintenance (Maintenance_ID, FK_Equipment_ID, FK_STAFF_ID, Reported_Date, Description, Cost, Status, Completed_Date) VALUES
    (1, 2, 1, '2026-11-05 11:00:00', 'Replace worn cable and inspect pulleys.', 85.00, 'Completed', '2026-11-07'),
    (2, 3, 3, '2026-11-08 14:30:00', 'Adjust resistance knob.', 25.00, 'Open', NULL);

    INSERT INTO Inventory_Transaction (Transaction_ID, PRODUCT_ID, FK_STAFF_ID, Transaction_Type, Quantity_Changed, Transaction_Date, Notes) VALUES
    (1, 1, 1, 'Stock In', 10, '2026-11-08 10:00:00', 'Received on purchase order 1.'),
    (2, 2, 2, 'Stock Out', -2, '2026-11-09 08:00:00', 'Cleaning supplies used.');

    INSERT INTO Purchase_Order (
        Purchase_Order_ID, FK_SUPPLIER_ID, FK_GYM_ID, FK_STAFF_ID, Order_Date,
        Expected_Date, Received_Date, Status, Notes
    ) VALUES
    (1, 1, 1, 1, '2026-11-06', '2026-11-08', '2026-11-08', 'Received', 'Restock resistance bands.'),
    (2, 2, 1, 2, '2026-11-10', '2026-11-14', NULL, 'Pending', 'Monthly cleaning supplies order.');

    INSERT INTO Purchase_Order_Item (Purchase_Order_Item_ID, FK_PURCHASE_ORDER_ID, PRODUCT_ID, Quantity, Unit_Cost) VALUES
    (1, 1, 1, 10, 4.50),
    (2, 2, 2, 20, 6.25);