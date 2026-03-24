-- USER TABLE
CREATE TABLE User (
    userID INT AUTO_INCREMENT PRIMARY KEY,
    userName VARCHAR(100),
    email VARCHAR(150)
);

-- WORKOUTS TABLE
CREATE TABLE WorkOuts (
    workOutsID INT AUTO_INCREMENT PRIMARY KEY,
    userID INT,
    workOutType VARCHAR(100),
    duration INT,          -- duration in minutes
    workoutDate DATE,
    FOREIGN KEY (userID) REFERENCES User(userID)
);

-- FOOD TABLE
CREATE TABLE Food (
    foodID INT AUTO_INCREMENT PRIMARY KEY,
    foodName VARCHAR(100),
    calories INT
);

-- FOOD LOG TABLE
CREATE TABLE FoodLog (
    logID INT AUTO_INCREMENT PRIMARY KEY,
    userID INT,
    foodID INT,
    servings DECIMAL(4,1),
    logDate DATE,
    FOREIGN KEY (userID) REFERENCES User(userID),
    FOREIGN KEY (foodID) REFERENCES Food(foodID)
);

ALTER TABLE User
MODIFY userName VARCHAR(100) NOT NULL;


ALTER TABLE Food
MODIFY foodName VARCHAR(100) NOT NULL;


ALTER TABLE Food
ADD CONSTRAINT chk_calories_positive
CHECK (calories > 0);

SHOW TABLES;

-- Insert rows in User Table --

INSERT INTO `User` (userID, userName, email)
VALUES (1, 'JohnDoe', 'johndoe@example.com');
INSERT INTO `User` (userID, userName, email)
VALUES (2, 'JaneDoe', 'janedoe@example.com');
INSERT INTO `User` (userID, userName, email)
VALUES (3, 'BobSmith', 'bobSmith@example.com');

SELECT * FROM `User`;

SHOW TABLES;
 
 -- INSERT Rows in Workouts Table --

INSERT INTO Workouts (workOutsID, userID, workOutType, duration, workOutDate)
VALUES (1,1, 'Running', 30, '2023-06-06');
INSERT INTO Workouts (workOutsID, userID, workOutType, duration, workOutDate)
VALUES (2,1, 'WeightLifting', 45, '2023-06-07');
INSERT INTO Workouts (workOutsID, userID, workOutType, duration, workOutDate)
VALUES (3,2, 'Yoga', 60, '2023-05-06');



-- INSERT Rows in Food Table --

INSERT INTO Food (foodID, foodName, calories)
VALUES (1, 'Chicken', 231);
INSERT INTO Food (foodID, foodName, calories)
VALUES (2, 'Brown Rice', 111);
INSERT INTO Food (foodID, foodName, calories)
VALUES (3, 'Spinach',7);

SELECT * FROM Food;

-- INSERT Rows in FoodLog Table --

INSERT INTO FoodLog (logID, userID, foodID, servings, logDate)
VALUES (1,1,1,1, '2023-06-06');
INSERT INTO FoodLog (logID, userID, foodID, servings, logDate)
VALUES (2,1,2,2, '2023-06-07');
INSERT INTO FoodLog (logID, userID, foodID, servings, logDate)
VALUES (3,2,3,3, '2023-06-10');

SELECT * FROM FoodLog;


update `User` SET email ='john@example.com' WHERE userID = 1

delete from Food
WHERE foodID =3;
