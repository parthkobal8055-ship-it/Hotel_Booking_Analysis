# Hotel Booking Analysis

## Project Overview

This project focuses on analyzing hotel booking data using Python and SQL. The main objective is to understand hotel booking patterns, customer behavior, cancellation trends, and revenue performance.

## Why I Made This Project

I created this project to gain practical experience in analyzing hotel booking data using Python and SQL. I wanted to understand booking trends, customer behavior, cancellation patterns, and revenue performance while improving my data analysis and problem-solving skills.

## Objectives

- Analyze hotel booking patterns and customer preferences.
- Understand booking cancellations across different hotel types.
- Compare revenue performance across hotel types and room categories.
- Identify customer segments with the highest number of bookings.
- Analyze booking trends based on lead time.
- Use SQL queries to answer important business questions.
- Generate meaningful business insights.

## Dataset Details

- **Dataset Name:** Hotel Booking Analysis
- **Total Records:** 1,200
- **Total Columns:** 18
- **Missing Values:** 0
- **Duplicate Records:** 0

The dataset contains information about hotel bookings, including hotel type, booking dates, arrival dates, customer details, room types, meal plans, market segments, booking channels, cancellation status, and revenue.

## Tools & Technologies

- **Python:** Data analysis and processing
- **Pandas:** Data manipulation and cleaning
- **NumPy:** Numerical operations
- **Matplotlib:** Data visualization
- **Seaborn:** Statistical visualization
- **MySQL:** Database management and SQL analysis
- **Jupyter Notebook:** Development environment

## Analysis Performed

### 1. Data Understanding
- Examined dataset structure, shape, and data types.
- Checked unique values and statistical summaries.
- Identified missing values and duplicate records.

### 2. Data Cleaning and Preparation
- Checked data quality and consistency.
- Converted booking and arrival date columns into datetime format.
- Verified missing values and duplicate records.
- Checked numerical columns for invalid values.

### 3. Feature Engineering

Created additional features to improve the analysis:

- **Total_Nights:** Combined weekend and weekday nights.
- **Total_Guests:** Combined adults and children.
- **Booking_Month:** Extracted the booking month.
- **Arrival_Month:** Extracted the arrival month.

### 4. Exploratory Data Analysis (EDA)

Performed analysis to understand:
- Hotel type-wise booking distribution.
- Customer type-wise booking patterns.
- Booking cancellation trends.
- Revenue distribution.
- Room type and meal plan performance.
- Monthly arrival booking distribution.
- Market segment performance.

### 5. Statistical Analysis

Used descriptive statistics such as mean, median, standard deviation, minimum, and maximum to understand numerical data and its distribution.

### 6. Data Visualization

Created visualizations to identify patterns and trends, including:
- Hotel Type Wise Booking Distribution
- Customer Type Wise Booking Distribution
- Hotel Type Wise Cancellation Analysis
- Customer Type Wise Cancellation Analysis
- Monthly Booking Distribution
- Revenue Analysis
- Room Type and Market Segment Analysis

### 7. SQL Analysis

Connected Python with MySQL and performed SQL queries to answer business-related questions.

SQL concepts used:
- Aggregate Functions
- GROUP BY and HAVING
- ORDER BY
- CASE Statements
- Subqueries
- Window Functions (RANK)

## Key Insights

- City Hotels recorded 722 bookings, while Resort Hotels recorded 478 bookings.
- Transient customers represented the highest booking volume with 681 bookings.
- A total of 268 bookings were cancelled, representing approximately 22.33% of all bookings.
- Standard rooms accounted for 583 bookings.
- May recorded the highest number of arrival bookings, with 112 bookings.
- August recorded the lowest number of arrival bookings, with 92 bookings.

## SQL Business Questions

The SQL analysis addresses questions such as:

1. Which hotel type has the highest number of bookings?
2. Which customer type generates the highest number of bookings?
3. What is the cancellation rate for each hotel type?
4. Which hotel type generates the highest total revenue?
5. Which customer types have more than 100 bookings?
6. How can bookings be classified based on lead time?
7. Which bookings have revenue greater than the average hotel revenue?
8. What are the top 5 highest revenue bookings?
9. Which room types generate the highest revenue?
10. Which meal plans generate the highest revenue?
11. Which market segments generate the highest average revenue?

## Conclusion

This project demonstrates practical experience in Python-based data analysis, exploratory data analysis, data visualization, feature engineering, and SQL querying.

By analyzing hotel booking patterns, customer behavior, cancellation trends, and revenue performance, the project provides useful business insights and demonstrates how data analysis can support better decision-making in the hospitality industry.

## How to Run the Project

1. Clone or download this repository.
2. Install the required Python libraries:

   ```bash
   pip install pandas numpy matplotlib seaborn sqlalchemy pymysql
   ```

3. Open the Jupyter Notebook.
4. Keep the CSV dataset in the same project directory.
5. Configure the MySQL connection settings.
6. Create the `Hotel_Analysis` database in MySQL.
7. Import the CSV dataset into MySQL and create the `hotel_bookings` table.
8. Execute the SQL queries from the provided SQL file.
9. Run the notebook cells to reproduce the analysis and visualizations.

## Project Files

- `Hotel_booking_analysis.ipynb` – Python analysis and visualizations
- `hotel_booking_analysis.csv` – Hotel booking dataset
- `hotel_data_analysis.sql` – SQL queries and business analysis
- `README.md` – Project documentation
