show databases;
+--------------------+
| Database           |
+--------------------+
| csda               |
| information_schema |
| intern_training_db |
| mysql              |
| performance_schema |
| sys                |
+--------------------+
6 rows in set (0.00 sec)

mysql> use intern_training_db;
Database changed
mysql> select * from students WHERE age >= 18;
+----+--------------+-----------------+------+
| id | name         | email           | age  |
+----+--------------+-----------------+------+
|  1 | Rahul Sharma | rahul@gmail.com |   21 |
|  2 | Priya Verma  | priya@gmail.com |   22 |
|  3 | Amit Kumar   | amit@gmail.com  |   20 |
|  4 | Sneha Reddy  | sneha@gmail.com |   23 |
|  5 | Arjun Patel  | arjun@gmail.com |   21 |
+----+--------------+-----------------+------+
5 rows in set (0.00 sec)

mysql> select * from students;
+----+--------------+-----------------+------+
| id | name         | email           | age  |
+----+--------------+-----------------+------+
|  1 | Rahul Sharma | rahul@gmail.com |   21 |
|  2 | Priya Verma  | priya@gmail.com |   22 |
|  3 | Amit Kumar   | amit@gmail.com  |   20 |
|  4 | Sneha Reddy  | sneha@gmail.com |   23 |
|  5 | Arjun Patel  | arjun@gmail.com |   21 |
+----+--------------+-----------------+------+
5 rows in set (0.00 sec)

mysql> ALTER TABLE students ADD city VARCHAR(50);
Query OK, 0 rows affected (0.19 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> ALTER TABLE students
    -> ADD city VARCHAR(50) DEFAULT 'Unknown';
ERROR 1060 (42S21): Duplicate column name 'city'
mysql> select * from students;
+----+--------------+-----------------+------+------+
| id | name         | email           | age  | city |
+----+--------------+-----------------+------+------+
|  1 | Rahul Sharma | rahul@gmail.com |   21 | NULL |
|  2 | Priya Verma  | priya@gmail.com |   22 | NULL |
|  3 | Amit Kumar   | amit@gmail.com  |   20 | NULL |
|  4 | Sneha Reddy  | sneha@gmail.com |   23 | NULL |
|  5 | Arjun Patel  | arjun@gmail.com |   21 | NULL |
+----+--------------+-----------------+------+------+
5 rows in set (0.00 sec)

mysql> UPDATE students
    -> SET city = CASE
    ->     WHEN student_id = 1 THEN 'Mumbai'
    ->     WHEN student_id = 2 THEN 'Delhi'
    ->     WHEN student_id = 3 THEN 'Chennai'
    -> END
    -> WHERE student_id IN (1, 2, 3);
ERROR 1054 (42S22): Unknown column 'student_id' in 'where clause'
mysql> UPDATE students
    -> SET city = CASE
    ->     WHEN id = 1 THEN 'Mumbai'
    ->     WHEN id = 2 THEN 'Delhi'
    ->     WHEN student_id = 3 THEN 'Chennai'
    -> );
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near ')' at line 6
mysql> UPDATE students
    ->     -> SET city = CASE
    ->     ->     WHEN id = 1 THEN 'Mumbai'
    ->     ->     WHEN id = 2 THEN 'Delhi'
    ->     ->     WHEN id = 3 THEN 'Chennai'
    ->     ->     WHEN id = 3 THEN 'kerala'
    ->     ->     WHEN id = 5 THEN 'shimla'
    -> );
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '-> SET city = CASE
    ->     WHEN id = 1 THEN 'Mumbai'
    ->     WHEN id = 2 T' at line 2
mysql> UPDATE students
    ->     ->     -> SET city = CASE
    ->     ->     ->     WHEN id = 1 THEN 'Mumbai'
    ->     ->     ->     WHEN id = 2 THEN 'Delhi'
    ->     ->     ->     WHEN id = 3 THEN 'Chennai'
    ->     ->     ->     WHEN id = 3 THEN 'kerala'
    ->     ->     ->     WHEN id = 3 THEN 'kerala'
    -> );
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '->     -> SET city = CASE
    ->     ->     WHEN id = 1 THEN 'Mumbai'
    ->    ' at line 2
mysql> UPDATE students
    ->     -> SET city = CASE
    ->     WHEN id = 1 THEN 'Mumbai'
    ->     WHEN id = 2 THEN 'Delhi'
    ->     ->     ->     WHEN id = 3 THEN 'Chennai'
    ->     ->     ->     WHEN id = 4 THEN 'kerala'
    ->     ->     ->     WHEN id = 5 THEN 'shimla'
    -> END
    -> WHERE ID IN (1,2,3);
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '-> SET city = CASE
    WHEN id = 1 THEN 'Mumbai'
    WHEN id = 2 THEN 'Delhi'
  ' at line 2
mysql> UPDATE students
    -> SET city = CASE
    ->     WHEN id = 1 THEN 'Mumbai'
    ->     WHEN id = 2 THEN 'Delhi'
    ->     WHEN id = 3 THEN 'Chennai'
    ->     WHEN id = 4 THEN 'Kerala'
    ->     WHEN id = 5 THEN 'Shimla'
    -> END
    -> WHERE id IN (1, 2, 3, 4, 5);
Query OK, 5 rows affected (0.01 sec)
Rows matched: 5  Changed: 5  Warnings: 0

mysql> SELECT id, name, city
    -> FROM students
    -> WHERE id IN (1, 2, 3, 4, 5);
+----+--------------+---------+
| id | name         | city    |
+----+--------------+---------+
|  1 | Rahul Sharma | Mumbai  |
|  2 | Priya Verma  | Delhi   |
|  3 | Amit Kumar   | Chennai |
|  4 | Sneha Reddy  | Kerala  |
|  5 | Arjun Patel  | Shimla  |
+----+--------------+---------+
5 rows in set (0.00 sec)

mysql> select * from students;
+----+--------------+-----------------+------+---------+
| id | name         | email           | age  | city    |
+----+--------------+-----------------+------+---------+
|  1 | Rahul Sharma | rahul@gmail.com |   21 | Mumbai  |
|  2 | Priya Verma  | priya@gmail.com |   22 | Delhi   |
|  3 | Amit Kumar   | amit@gmail.com  |   20 | Chennai |
|  4 | Sneha Reddy  | sneha@gmail.com |   23 | Kerala  |
|  5 | Arjun Patel  | arjun@gmail.com |   21 | Shimla  |
+----+--------------+-----------------+------+---------+
5 rows in set (0.00 sec)

mysql> SELECT id,name FROM students WHERE name LIKE '%A';
+----+--------------+
| id | name         |
+----+--------------+
|  1 | Rahul Sharma |
|  2 | Priya Verma  |
+----+--------------+
2 rows in set (0.00 sec)

mysql> SELECT id,name,city FROM students WHERE city IN('mumbai','Shimla') AND age BETWEEN 20 AND 23;
+----+--------------+--------+
| id | name         | city   |
+----+--------------+--------+
|  1 | Rahul Sharma | Mumbai |
|  5 | Arjun Patel  | Shimla |
+----+--------------+--------+
2 rows in set (0.00 sec)

mysql> SELECT id,name FROM Students WHERE email IS NULL;
Empty set (0.00 sec)

mysql> SELECT id,name,email FROM Students WHERE email IS NULL;
Empty set (0.00 sec)

mysql> SELECT name,age FROM students where age > 21 ORDER BY DESC;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'DESC' at line 1
mysql> SELECT name,age FROM students where age>21 ORDER BY age DESC;
+-------------+------+
| name        | age  |
+-------------+------+
| Sneha Reddy |   23 |
| Priya Verma |   22 |
+-------------+------+
2 rows in set (0.00 sec)