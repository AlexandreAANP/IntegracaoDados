-- 1. Client Table (Represents an organization, account holder, or company)
CREATE TABLE Client (
    Client_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(20),
    Address TEXT,
    Created_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Person Table (Represents an individual user/member)
CREATE TABLE Person (
    Person_ID INT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(20),
    Date_Of_Birth DATE,
    FK_CLIENT_ID INT,
    FOREIGN KEY (FK_CLIENT_ID) REFERENCES Client(Client_ID)
);

-- 3. Person_Client Table (Many-to-Many junction table)
CREATE TABLE Person_Client (
    FK_Person_ID INT,
    FK_Client_ID INT,
    Relationship_Type VARCHAR(50), -- e.g., 'Primary Member', 'Dependent', 'Employee'
    PRIMARY KEY (FK_Person_ID, FK_Client_ID),
    FOREIGN KEY (FK_Person_ID) REFERENCES Person(Person_ID),
    FOREIGN KEY (FK_Client_ID) REFERENCES Client(Client_ID)
);

-- 4. Gym Table (Represents gym locations or facilities)
CREATE TABLE Gym (
    Gym_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Address TEXT NOT NULL,
    Phone VARCHAR(20),
    Opening_Time TIME,
    Closing_Time TIME
);

-- 5. Staff Table (Employees assigned to a gym)
CREATE TABLE Staff (
    Staff_ID INT PRIMARY KEY,
    FK_GYM_ID INT NOT NULL,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(20),
    Role VARCHAR(50) NOT NULL,
    Hire_Date DATE,
    Status VARCHAR(30) NOT NULL DEFAULT 'Active',
    FOREIGN KEY (FK_GYM_ID) REFERENCES Gym(Gym_ID)
);

-- 5. Classes Table (Represents fitness classes offered at specific gyms)
CREATE TABLE Classes (
    Class_ID INT PRIMARY KEY,
    FK_GYM_ID INT NOT NULL,
    FK_STAFF_ID INT,
    Class_Name VARCHAR(100) NOT NULL,
    Description TEXT,
    Capacity INT,
    Instructor_Name VARCHAR(100),
    Schedule_Time DATETIME,
    FOREIGN KEY (FK_GYM_ID) REFERENCES Gym(Gym_ID),
    FOREIGN KEY (FK_STAFF_ID) REFERENCES Staff(Staff_ID)
);

-- 6. Class_Client (Many-to-Many table for Class Subscriptions/Bookings)
CREATE TABLE Class_Client (
    FK_Class_ID INT,
    FK_Client_ID INT,
    Enrolled_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Status VARCHAR(50) DEFAULT 'Enrolled', -- e.g., 'Enrolled', 'Waitlisted', 'Cancelled'
    PRIMARY KEY (FK_Class_ID, FK_Client_ID),
    FOREIGN KEY (FK_Class_ID) REFERENCES Classes(Class_ID),
    FOREIGN KEY (FK_Client_ID) REFERENCES Client(Client_ID)
);

-- Suppliers are kept separately so purchase history can be recorded.
CREATE TABLE Supplier (
    Supplier_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Contact_Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    Address TEXT,
    Status VARCHAR(30) NOT NULL DEFAULT 'Active'
);

CREATE TABLE Inventory (
    PRODUCT_ID INT PRIMARY KEY,
    FK_GYM_ID INT NOT NULL,
    FK_SUPPLIER_ID INT,
    Name VARCHAR(100) NOT NULL,
    Description TEXT,
    Category VARCHAR(50) NOT NULL,
    Quantity DECIMAL(10, 2) NOT NULL DEFAULT 0,
    Type_Of_Quantity VARCHAR(30) NOT NULL,
    Reorder_Level DECIMAL(10, 2) NOT NULL DEFAULT 0,
    Unit_Cost DECIMAL(10, 2),
    Storage_Location VARCHAR(100),
    Last_Updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (FK_GYM_ID) REFERENCES Gym(Gym_ID),
    FOREIGN KEY (FK_SUPPLIER_ID) REFERENCES Supplier(Supplier_ID)
);

-- A person's booking and attendance are tracked independently from client accounts.
CREATE TABLE Class_Booking (
    Booking_ID INT PRIMARY KEY,
    FK_Class_ID INT NOT NULL,
    FK_Person_ID INT NOT NULL,
    Booked_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Status VARCHAR(30) NOT NULL DEFAULT 'Enrolled',
    UNIQUE (FK_Class_ID, FK_Person_ID),
    FOREIGN KEY (FK_Class_ID) REFERENCES Classes(Class_ID),
    FOREIGN KEY (FK_Person_ID) REFERENCES Person(Person_ID)
);

CREATE TABLE Membership_Plan (
    Plan_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Description TEXT,
    Duration_Days INT NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    Access_Type VARCHAR(50) NOT NULL,
    Status VARCHAR(30) NOT NULL DEFAULT 'Active'
);

CREATE TABLE Membership (
    Membership_ID INT PRIMARY KEY,
    FK_Person_ID INT NOT NULL,
    FK_GYM_ID INT NOT NULL,
    FK_PLAN_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Status VARCHAR(30) NOT NULL DEFAULT 'Active',
    Created_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (FK_Person_ID) REFERENCES Person(Person_ID),
    FOREIGN KEY (FK_GYM_ID) REFERENCES Gym(Gym_ID),
    FOREIGN KEY (FK_PLAN_ID) REFERENCES Membership_Plan(Plan_ID)
);

CREATE TABLE Payment (
    Payment_ID INT PRIMARY KEY,
    FK_Membership_ID INT NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    Payment_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Method VARCHAR(30) NOT NULL,
    Status VARCHAR(30) NOT NULL DEFAULT 'Paid',
    Reference VARCHAR(100),
    FOREIGN KEY (FK_Membership_ID) REFERENCES Membership(Membership_ID)
);

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    FK_Person_ID INT NOT NULL,
    FK_GYM_ID INT NOT NULL,
    FK_Class_ID INT,
    Check_In TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Check_Out TIMESTAMP,
    FOREIGN KEY (FK_Person_ID) REFERENCES Person(Person_ID),
    FOREIGN KEY (FK_GYM_ID) REFERENCES Gym(Gym_ID),
    FOREIGN KEY (FK_Class_ID) REFERENCES Classes(Class_ID)
);

CREATE TABLE Equipment (
    Equipment_ID INT PRIMARY KEY,
    FK_GYM_ID INT NOT NULL,
    Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Serial_Number VARCHAR(100),
    Purchase_Date DATE,
    Condition VARCHAR(30),
    Status VARCHAR(30) NOT NULL DEFAULT 'Active',
    Notes TEXT,
    FOREIGN KEY (FK_GYM_ID) REFERENCES Gym(Gym_ID)
);

CREATE TABLE Maintenance (
    Maintenance_ID INT PRIMARY KEY,
    FK_Equipment_ID INT NOT NULL,
    FK_STAFF_ID INT,
    Reported_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Description TEXT NOT NULL,
    Cost DECIMAL(10, 2),
    Status VARCHAR(30) NOT NULL DEFAULT 'Open',
    Completed_Date DATE,
    FOREIGN KEY (FK_Equipment_ID) REFERENCES Equipment(Equipment_ID),
    FOREIGN KEY (FK_STAFF_ID) REFERENCES Staff(Staff_ID)
);

CREATE TABLE Inventory_Transaction (
    Transaction_ID INT PRIMARY KEY,
    PRODUCT_ID INT NOT NULL,
    FK_STAFF_ID INT,
    Transaction_Type VARCHAR(30) NOT NULL,
    Quantity_Changed DECIMAL(10, 2) NOT NULL,
    Transaction_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Notes TEXT,
    FOREIGN KEY (PRODUCT_ID) REFERENCES Inventory(PRODUCT_ID),
    FOREIGN KEY (FK_STAFF_ID) REFERENCES Staff(Staff_ID)
);

CREATE TABLE Purchase_Order (
    Purchase_Order_ID INT PRIMARY KEY,
    FK_SUPPLIER_ID INT NOT NULL,
    FK_GYM_ID INT NOT NULL,
    FK_STAFF_ID INT,
    Order_Date DATE NOT NULL,
    Expected_Date DATE,
    Received_Date DATE,
    Status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    Notes TEXT,
    FOREIGN KEY (FK_SUPPLIER_ID) REFERENCES Supplier(Supplier_ID),
    FOREIGN KEY (FK_GYM_ID) REFERENCES Gym(Gym_ID),
    FOREIGN KEY (FK_STAFF_ID) REFERENCES Staff(Staff_ID)
);

CREATE TABLE Purchase_Order_Item (
    Purchase_Order_Item_ID INT PRIMARY KEY,
    FK_PURCHASE_ORDER_ID INT NOT NULL,
    PRODUCT_ID INT NOT NULL,
    Quantity DECIMAL(10, 2) NOT NULL,
    Unit_Cost DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (FK_PURCHASE_ORDER_ID) REFERENCES Purchase_Order(Purchase_Order_ID),
    FOREIGN KEY (PRODUCT_ID) REFERENCES Inventory(PRODUCT_ID)
); 