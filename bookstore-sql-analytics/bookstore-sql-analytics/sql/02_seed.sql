INSERT INTO customers VALUES
 (1,'Aarav Sen','Kolkata','2025-01-10'),
 (2,'Isha Roy','Kolkata','2025-02-14'),
 (3,'Rohan Das','Haldia','2025-03-02'),
 (4,'Meera Iyer','Chennai','2025-03-20'),
 (5,'Kabir Shah','Mumbai','2025-04-05'),
 (6,'Anaya Gupta','Delhi','2025-05-18');

INSERT INTO authors VALUES
 (1,'George Orwell','UK'),
 (2,'Yuval Noah Harari','Israel'),
 (3,'Chetan Bhagat','India'),
 (4,'Wes McKinney','USA'),
 (5,'Rabindranath Tagore','India');

INSERT INTO books VALUES
 (1,'1984',1,'Fiction',299),
 (2,'Animal Farm',1,'Fiction',199),
 (3,'Sapiens',2,'History',499),
 (4,'Homo Deus',2,'History',549),
 (5,'Five Point Someone',3,'Fiction',175),
 (6,'Python for Data Analysis',4,'Technology',899),
 (7,'Gitanjali',5,'Poetry',250);

INSERT INTO orders VALUES
 (1,1,'2025-06-01','delivered'),
 (2,1,'2025-07-12','delivered'),
 (3,2,'2025-07-15','delivered'),
 (4,3,'2025-08-03','cancelled'),
 (5,4,'2025-08-20','delivered'),
 (6,5,'2025-09-02','shipped'),
 (7,2,'2025-09-10','delivered'),
 (8,6,'2025-10-05','delivered'),
 (9,1,'2025-10-21','delivered');

INSERT INTO order_items VALUES
 (1,1,1),(1,3,1),
 (2,6,1),
 (3,2,2),(3,5,1),
 (4,4,1),
 (5,6,1),(5,7,2),
 (6,3,1),
 (7,1,1),(7,4,1),
 (8,5,3),
 (9,6,1),(9,2,1);
