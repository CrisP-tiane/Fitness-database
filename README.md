# 🏋️‍♀️ Fitness Database

SQL project created to consolidate fundamental database concepts, with a focus on best practices, organization, and clarity — essential pillars in my work as a DataOps professional.

---

## 🗂 About the Project

This repository documents my progress in learning SQL, including table creation, relationship definition, and modeling best practices. It is a simple project, but structured to demonstrate solid understanding of the fundamentals.

---

## 🛠 Technologies Used

- SQL  
- MySQL Workbench  
- Git  
- GitHub  
- PowerShell 

---

## ▶️ How to Run the Script

### 📌 Prerequisites
- MySQL installed on your machine  
- MySQL Workbench configured  
- Access to the SQL file in this repository  

### 🧩 Step 1 — Open MySQL Workbench
Open MySQL Workbench and select the connection you use to access your local MySQL server.

### 🧩 Step 2 — Create or select a schema
You may:
- create a new schema for this project, or  
- use an existing schema.

### 🧩 Step 3 — Import the SQL file
1. Go to **File > Open SQL Script**  
2. Select the `.sql` file from this repository  
3. The script will open in a new tab  

### 🧩 Step 4 — Execute the script
Click the **lightning bolt (Execute)** icon to run the entire script.

### 🧩 Step 5 — Validate the created tables
In the left panel (Schemas):
1. Refresh the view  
2. Check if the tables were created correctly  
3. Expand each table to view columns, keys, and relationships  

---

## 🗂 Database Structure

Below is the actual structure created by the SQL script, including tables, primary keys, foreign keys, and relationships.

### 📌 Created Tables

1. **User**
   - **Primary key:** userID  
   - **Description:** Stores basic user information such as name and email.  
   - **Main columns:**  
     - userID (INT, PK, auto‑increment)  
     - userName (VARCHAR, NOT NULL)  
     - email (VARCHAR)

2. **WorkOuts**
   - **Primary key:** workOutsID  
   - **Foreign key:** userID → User(userID)  
   - **Description:** Stores workout sessions performed by each user.  
   - **Main columns:**  
     - workOutsID (INT, PK, auto‑increment)  
     - userID (INT, FK)  
     - workOutType (VARCHAR)  
     - duration (INT, minutes)  
     - workoutDate (DATE)

3. **Food**
   - **Primary key:** foodID  
   - **Description:** Stores food items and their calorie values.  
   - **Main columns:**  
     - foodID (INT, PK, auto‑increment)  
     - foodName (VARCHAR, NOT NULL)  
     - calories (INT, CHECK calories > 0)

4. **FoodLog**
   - **Primary key:** logID  
   - **Foreign keys:**  
     - userID → User(userID)  
     - foodID → Food(foodID)  
   - **Description:** Logs food consumption per user, including servings and date.  
   - **Main columns:**  
     - logID (INT, PK, auto‑increment)  
     - userID (INT, FK)  
     - foodID (INT, FK)  
     - servings (DECIMAL)  
     - logDate (DATE)

### 🔗 Relationships

- **WorkOuts.userID → User.userID**  
  Each workout belongs to a specific user.

- **FoodLog.userID → User.userID**  
  Each food log entry is associated with a specific user.

- **FoodLog.foodID → Food.foodID**  
  Each food log entry references a specific food item.

### 🧭 Modeling Notes

- All tables use numeric auto‑increment primary keys.  
- Foreign keys enforce referential integrity between users, workouts, foods, and logs.  
- CHECK constraint ensures calorie values are always positive.  
- Table names follow a simple and clear naming pattern.

---

## 🚀 Next Steps and Future Improvements

This project is part of my continuous development in SQL and Data Engineering. Below are planned improvements and their impact on learning and portfolio quality:

### 🔧 1. Create an ER (Entity‑Relationship) diagram
**Why:** Visualizing the structure improves understanding and technical communication.  
**Impact:** Demonstrates modeling and professional documentation skills.

### 📊 2. Add analytical SQL queries
**Why:** Shows the ability to extract insights from data.  
**Impact:** Enriches the portfolio with real analysis examples.

### 🧪 3. Create mock data insertion scripts
**Why:** Allows testing queries and validating relationships.  
**Impact:** Makes the project reproducible and more complete.

### 📝 4. Document each table in more detail
**Why:** Helps explain modeling decisions.  
**Impact:** Shows structured thinking and technical clarity.

### 🔄 5. Evolve the database with new entities
**Why:** Simulates real scenarios of versioning and maintenance.  
**Impact:** Demonstrates maturity in evolving data models.

---

## 📬 Contact

- LinkedIn: https://www.linkedin.com/in/crisptiane  
- GitHub: https://github.com/CrisP-tiane  
