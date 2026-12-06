# MySQL_Chapter8_9 Datatypes and Functions

# <b>Table of Content</b>
- [Summary](#summary)
- [Author](#author)
- [New Concepts Used](#list-of-new-concepts-used)
- [Query 1](#query-1)
- [Query 2](#query-2)
- [Query 3](#query-3)


## Summary
This project focused on using SQL functions, inline views, and date manipulation to retrieve and organize customer and rental information from the Sakila database. The assignment involved generating customer user IDs and company emails, extracting information from rental dates, and calculating adjusted rental due dates based on weekends.
It provided furthur practice combining SQL functions, joins, and subqueries to solve practical database problems. It helped develop a better understanding of how to manipulate customer information, work with dates, and apply conditional logic to query results.

The Datatype portion of this project involved designing a database based on a picture of a sample receipt. It lists the table and column names to be used and chooses the appropriate data types.

## List of New Concepts Used 
- String Functions: Using LOWER() to manipulate text and generate new values.

- Date Functions: Using QUARTER(), WEEK(), TIME_FORMAT(), DATE_ADD(), and DAYOFWEEK() to extract and manipulate date and time information.

- CASE Statements: Applying conditional logic to return different results depending on specific conditions.
  
## Console output testing as images
### Query 1
- Used LEFT() to retrieve the first two letters of the customer's first name and the first five letters of their last name.
- Used CONCAT() to combine the name portions with an underscore and customer ID.
- Used LOWER() to convert the generated user ID to lowercase.
- Created an inline view using a subquery in the FROM clause.
- Used CONCAT() again to generate company emails ending in @sakila.org.
- Used temp.* to retrieve all columns from the inline view.

![Query 1A](Assets/chap9_query1A.png)
![Query 1B](Assets/chap9_query1B.png)


### Query 2
- Used QUARTER() to determine which quarter of the year each rental occurred in.
- Used WEEK() to retrieve the week number of each rental date.
- Used TIME_FORMAT() to display rental times in a 12-hour format with AM/PM.
- Used ORDER BY to sort the results by rental date.

![Query 2](Assets/chap9_query2.png)

### Query 3
- Joined the rental, inventory, and film tables to retrieve rental information and rental duration.
- Used WHERE return_date IS NULL to display only rentals that had not been returned.
- Used DATE_ADD() to calculate the original due date based on the rental duration.
- Used DAYOFWEEK() to determine the day of the week for each due date.
- Created an inline view using the previous query as a subquery in the FROM clause.
- Used a CASE statement to establish new due dates for weekend rentals:
  - Saturday (7): Added 2 days.
  - Sunday (1): Added 1 day.
  - Other days: Kept the original due date.
- Used WHERE due_date_dow IN (1, 7) to display only weekend due dates.
- Used ORDER BY rental_id to sort the results.
  
![Query 3A](Assets/chap9_query3A.png)
![Query 3B](Assets/chap9_query3B.png)



[Back to top](#table-of-content)

## Author
**Suna Aregay**  
GitHub: [@suna2km](https://github.com/suna2km)



