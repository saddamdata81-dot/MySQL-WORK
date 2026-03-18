use star;
create table SAD1(
	Sr_no int primary key auto_increment,
    Name varchar(100) not null,
    Age Int Not null,
    Company_name varchar(100) not null,
    Postiion Varchar(100) not null,
    Salary numeric(10,2));
    
select * from SAD1
INSERT INTO SAD1 (Name, Age, Company_name, Position, Salary) 
VALUES
('Rahul Sharma', 28, 'TCS', 'Software Engineer', 65000.00),
('Priya Patel', 32, 'Infosys', 'Senior Developer', 85000.50),
('Amit Kumar', 35, 'Google', 'Tech Lead', 180000.00),
('Neha Singh', 26, 'Amazon', 'Cloud Engineer', 95000.75),
('Rajesh Verma', 42, 'Microsoft', 'Project Manager', 220000.00),
('Sneha Reddy', 29, 'TCS', 'System Analyst', 72000.00),
('Vikram Malhotra', 38, 'Infosys', 'Architect', 165000.00),
('Anjali Desai', 31, 'Google', 'UX Designer', 110000.00),
('Karan Mehta', 45, 'Amazon', 'Operations Head', 250000.00),
('Divya Nair', 27, 'Microsoft', 'Software Developer', 78000.00),
('Suresh Iyer', 33, 'TCS', 'Database Admin', 82000.00),
('Pooja Joshi', 29, 'Infosys', 'Frontend Dev', 71000.00),
('Arjun Kapoor', 41, 'Google', 'Product Manager', 210000.00),
('Meera Choudhury', 36, 'Amazon', 'Data Scientist', 145000.00),
('Rohan Gupta', 30, 'Microsoft', 'DevOps Engineer', 98000.00),
('Tanvi Shah', 28, 'TCS', 'Quality Analyst', 59000.00),
('Nikhil Yadav', 34, 'Infosys', 'Backend Dev', 89000.00),
('Ishita Sharma', 39, 'Google', 'Engineering Manager', 240000.00),
('Siddharth Rao', 43, 'Amazon', 'Cloud Architect', 195000.00),
('Kavita Mishra', 31, 'Microsoft', 'Technical Writer', 68000.00),
('Aarav Gupta', 25, 'Flipkart', 'Junior Developer', 45000.00),
('Ananya Singh', 29, 'Paytm', 'Marketing Manager', 82000.00),
('Vihaan Kumar', 34, 'Uber', 'Product Analyst', 92000.50),
('Ishita Reddy', 31, 'Swiggy', 'Business Developer', 78000.00),
('Aditya Sharma', 38, 'Ola', 'Senior Manager', 165000.00),
('Diya Patel', 27, 'Zomato', 'Content Writer', 48000.00),
('Arjun Nair', 42, 'PhonePe', 'Finance Head', 210000.00),
('Anaya Joshi', 30, 'Myntra', 'Fashion Consultant', 56000.00),
('Reyansh Das', 33, 'CRED', 'Risk Analyst', 135000.00),
('Sara Khan', 28, 'BYJU\'s', 'Academic Counselor', 62000.00),
('Yash Malhotra', 41, 'Unacademy', 'Subject Expert', 89000.00),
('Zara Sheikh', 36, 'UpGrad', 'Program Manager', 118000.00),
('Kabir Bose', 32, 'Amazon', 'Cloud Engineer', 142000.00),
('Mira Chaturvedi', 39, 'Dell', 'IT Consultant', 158000.00),
('Rishi Thakur', 44, 'HP', 'Hardware Engineer', 172000.00),
('Tara Kapoor', 26, 'Lenovo', 'Sales Executive', 51000.00),
('Jay Sinha', 35, 'Adobe', 'Creative Designer', 106000.00),
('Riya Sen', 29, 'Salesforce', 'CRM Specialist', 129000.00),
('Samay Roy', 40, 'Oracle', 'Database Expert', 188000.00),
('Navya Saxena', 31, 'IBM', 'AI Engineer', 145000.00);

Alter table SAD1
rename column Postiion to Position;


ALter table SAD1
ADD column Gender Varchar(20) After Name;
UPDATE SAD1 
SET Gender = 'Male' 
WHERE Name = 'Rahul Sharma';
update SAD1
Set Gender ='Female'
where Name ='Sara Khan';

update SAD1
Set Gender = 'Male'
Where Name In ('Reyansh Das','Yash Malhotra','Kabir Bose');
Update SAD1
Set Gender = "Male"
Where Sr_no ='3'

delete From SAD1
where Sr_no = "4";

delete from SAD1
Where company_name ="TCS"

select * from SAD1;
select * From SAD1
Where Salary < '100000'

select * From SAD1
Where Gender = "male"

Drop Table SAD1;
USE Star
CREATE TABLE Sad2 (
    Sr_no INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Gender VARCHAR(10) NOT NULL,
    Age INT NOT NULL,
    Company_name VARCHAR(100) NOT NULL,
    Position VARCHAR(100) NOT NULL,
    Salary NUMERIC(10,2)
);
INSERT INTO Sad2 (Name, Gender, Age, Company_name, Position, Salary) VALUES
('Rahul Sharma', 'Male', 28, 'TCS', 'Software Engineer', 65000.00),
('Priya Patel', 'Female', 32, 'Infosys', 'Senior Developer', 85000.50),
('Amit Kumar', 'Male', 35, 'Google', 'Tech Lead', 180000.00),
('Neha Singh', 'Female', 26, 'Amazon', 'Cloud Engineer', 95000.75),
('Rajesh Verma', 'Male', 42, 'Microsoft', 'Project Manager', 220000.00),
('Sneha Reddy', 'Female', 29, 'TCS', 'System Analyst', 72000.00),
('Vikram Malhotra', 'Male', 38, 'Infosys', 'Architect', 165000.00),
('Anjali Desai', 'Female', 31, 'Google', 'UX Designer', 110000.00),
('Karan Mehta', 'Male', 45, 'Amazon', 'Operations Head', 250000.00),
('Divya Nair', 'Female', 27, 'Microsoft', 'Software Developer', 78000.00),
('Suresh Iyer', 'Male', 33, 'TCS', 'Database Admin', 82000.00),
('Pooja Joshi', 'Female', 29, 'Infosys', 'Frontend Dev', 71000.00),
('Arjun Kapoor', 'Male', 41, 'Google', 'Product Manager', 210000.00),
('Meera Choudhury', 'Female', 36, 'Amazon', 'Data Scientist', 145000.00),
('Rohan Gupta', 'Male', 30, 'Microsoft', 'DevOps Engineer', 98000.00),
('Tanvi Shah', 'Female', 28, 'TCS', 'Quality Analyst', 59000.00),
('Nikhil Yadav', 'Male', 34, 'Infosys', 'Backend Dev', 89000.00),
('Ishita Sharma', 'Female', 39, 'Google', 'Engineering Manager', 240000.00),
('Siddharth Rao', 'Male', 43, 'Amazon', 'Cloud Architect', 195000.00),
('Kavita Mishra', 'Female', 31, 'Microsoft', 'Technical Writer', 68000.00),
('Aarav Gupta', 'Male', 25, 'Flipkart', 'Junior Developer', 45000.00),
('Ananya Singh', 'Female', 29, 'Paytm', 'Marketing Manager', 82000.00),
('Vihaan Kumar', 'Male', 34, 'Uber', 'Product Analyst', 92000.50),
('Ishita Reddy', 'Female', 31, 'Swiggy', 'Business Developer', 78000.00),
('Aditya Sharma', 'Male', 38, 'Ola', 'Senior Manager', 165000.00),
('Diya Patel', 'Female', 27, 'Zomato', 'Content Writer', 48000.00),
('Arjun Nair', 'Male', 42, 'PhonePe', 'Finance Head', 210000.00),
('Anaya Joshi', 'Female', 30, 'Myntra', 'Fashion Consultant', 56000.00),
('Reyansh Das', 'Male', 33, 'CRED', 'Risk Analyst', 135000.00),
('Sara Khan', 'Female', 28, 'BYJU\'s', 'Academic Counselor', 62000.00),
('Yash Malhotra', 'Male', 41, 'Unacademy', 'Subject Expert', 89000.00),
('Zara Sheikh', 'Female', 36, 'UpGrad', 'Program Manager', 118000.00),
('Kabir Bose', 'Male', 32, 'Amazon', 'Cloud Engineer', 142000.00),
('Mira Chaturvedi', 'Female', 39, 'Dell', 'IT Consultant', 158000.00),
('Rishi Thakur', 'Male', 44, 'HP', 'Hardware Engineer', 172000.00),
('Tara Kapoor', 'Female', 26, 'Lenovo', 'Sales Executive', 51000.00),
('Jay Sinha', 'Male', 35, 'Adobe', 'Creative Designer', 106000.00),
('Riya Sen', 'Female', 29, 'Salesforce', 'CRM Specialist', 129000.00),
('Samay Roy', 'Male', 40, 'Oracle', 'Database Expert', 188000.00),
('Navya Saxena', 'Female', 31, 'IBM', 'AI Engineer', 145000.00),
('Krish Menon', 'Male', 37, 'Cisco', 'Network Engineer', 112000.00),
('Alisha Khan', 'Female', 33, 'Intel', 'Chip Designer', 156000.00),
('Rajat Bansal', 'Male', 45, 'Goldman Sachs', 'Financial Analyst', 235000.00),
('Naina Agarwal', 'Female', 28, 'Deloitte', 'Consultant', 94000.00),
('Harsh Vardhan', 'Male', 39, 'KPMG', 'Audit Manager', 168000.00),
('Kriti Singh', 'Female', 34, 'EY', 'Tax Specialist', 121000.00),
('Pranav Joshi', 'Male', 42, 'PwC', 'Advisor', 196000.00),
('Shreya Ghosh', 'Female', 30, 'Accenture', 'SAP Consultant', 87000.00),
('Ankit Tiwari', 'Male', 36, 'Capgemini', 'Project Lead', 138000.00),
('Ritu Jain', 'Female', 41, 'Wipro', 'Delivery Manager', 182000.00),
('Mohit Chauhan', 'Male', 29, 'HCL', 'Software Tester', 63000.00),
('Swati Mishra', 'Female', 32, 'Tech Mahindra', 'Business Analyst', 89000.00),
('Gaurav Singh', 'Male', 38, 'L&T Infotech', 'Solution Architect', 152000.00),
('Richa Sharma', 'Female', 35, 'Mindtree', 'HR Manager', 108000.00),
('Chetan Bhagat', 'Male', 43, 'Oracle', 'Principal Engineer', 215000.00),
('Anushka Sharma', 'Female', 27, 'Infosys', 'Graphic Designer', 58000.00),
('Ravi Shastri', 'Male', 52, 'Cricket LTD', 'Coach', 320000.00),
('Smriti Mandhana', 'Female', 26, 'Cricket LTD', 'Cricketer', 185000.00),
('Virat Kohli', 'Male', 34, 'BCCI', 'Captain', 450000.00),
('Mithali Raj', 'Female', 39, 'BCCI', 'Batsman', 280000.00),
('Sachin Tendulkar', 'Male', 48, 'Legends', 'Master Blaster', 500000.00),
('PV Sindhu', 'Female', 27, 'Badminton', 'Olympian', 230000.00),
('Neeraj Chopra', 'Male', 24, 'Athletics', 'Gold Medalist', 195000.00),
('Mary Kom', 'Female', 39, 'Boxing', 'Champion', 210000.00),
('Deepika Kumari', 'Female', 28, 'Archery', 'Archer', 125000.00),
('Saina Nehwal', 'Female', 32, 'Badminton', 'Player', 172000.00),
('Sania Mirza', 'Female', 35, 'Tennis', 'Tennis Star', 188000.00),
('Leander Paes', 'Male', 48, 'Tennis', 'Legend', 260000.00),
('PT Usha', 'Female', 58, 'Athletics', 'Coach', 290000.00),
('Milkha Singh', 'Male', 91, 'Athletics', 'Flying Sikh', 350000.00);

Select * from sad2
where company_name ="TCS" ;

select * from Sad2

where age <= "40" and gender = "female";

create table sad3(
user_id Int not null auto_increment primary key,
User_name varchar(250) not null,
Gender Varchar(50) not null,
Email_id Varchar (100) not null,
company varchar(100),
Salary numeric(10,2),
Entery_date timestamp Default current_timestamp);
select * from sad3;
INSERT INTO Sad3 (User_name, Gender, Email_id, company, Salary) VALUES
('Rahul Sharma', 'Male', 'rahul.sharma@email.com', 'TCS', 65000.00),
('Priya Patel', 'Female', 'priya.patel@email.com', 'Infosys', 85000.50),
('Amit Kumar', 'Male', 'amit.kumar@email.com', 'Google', 180000.00),
('Neha Singh', 'Female', 'neha.singh@email.com', 'Amazon', 95000.75),
('Rajesh Verma', 'Male', 'rajesh.verma@email.com', 'Microsoft', 220000.00),
('Sneha Reddy', 'Female', 'sneha.reddy@email.com', 'TCS', 72000.00),
('Vikram Malhotra', 'Male', 'vikram.m@email.com', 'Infosys', 165000.00),
('Anjali Desai', 'Female', 'anjali.desai@email.com', 'Google', 110000.00),
('Karan Mehta', 'Male', 'karan.mehta@email.com', 'Amazon', 250000.00),
('Divya Nair', 'Female', 'divya.nair@email.com', 'Microsoft', 78000.00),
('Suresh Iyer', 'Male', 'suresh.iyer@email.com', 'TCS', 82000.00),
('Pooja Joshi', 'Female', 'pooja.joshi@email.com', 'Infosys', 71000.00),
('Arjun Kapoor', 'Male', 'arjun.kapoor@email.com', 'Google', 210000.00),
('Meera Choudhury', 'Female', 'meera.c@email.com', 'Amazon', 145000.00),
('Rohan Gupta', 'Male', 'rohan.gupta@email.com', 'Microsoft', 98000.00),
('Tanvi Shah', 'Female', 'tanvi.shah@email.com', 'TCS', 59000.00),
('Nikhil Yadav', 'Male', 'nikhil.yadav@email.com', 'Infosys', 89000.00),
('Ishita Sharma', 'Female', 'ishita.sharma@email.com', 'Google', 240000.00),
('Siddharth Rao', 'Male', 'siddharth.rao@email.com', 'Amazon', 195000.00),
('Kavita Mishra', 'Female', 'kavita.mishra@email.com', 'Microsoft', 68000.00),
('Aarav Gupta', 'Male', 'aarav.gupta@email.com', 'Flipkart', 45000.00),
('Ananya Singh', 'Female', 'ananya.s@email.com', 'Paytm', 82000.00),
('Vihaan Kumar', 'Male', 'vihaan.k@email.com', 'Uber', 92000.50),
('Ishita Reddy', 'Female', 'ishita.reddy@email.com', 'Swiggy', 78000.00),
('Aditya Sharma', 'Male', 'aditya.sharma@email.com', 'Ola', 165000.00),
('Diya Patel', 'Female', 'diya.patel@email.com', 'Zomato', 48000.00),
('Arjun Nair', 'Male', 'arjun.nair@email.com', 'PhonePe', 210000.00),
('Anaya Joshi', 'Female', 'anaya.joshi@email.com', 'Myntra', 56000.00),
('Reyansh Das', 'Male', 'reyansh.das@email.com', 'CRED', 135000.00),
('Sara Khan', 'Female', 'sara.khan@email.com', 'BYJU\'s', 62000.00),
('Yash Malhotra', 'Male', 'yash.m@email.com', 'Unacademy', 89000.00),
('Zara Sheikh', 'Female', 'zara.sheikh@email.com', 'UpGrad', 118000.00),
('Kabir Bose', 'Male', 'kabir.bose@email.com', 'Amazon', 142000.00),
('Mira Chaturvedi', 'Female', 'mira.c@email.com', 'Dell', 158000.00),
('Rishi Thakur', 'Male', 'rishi.thakur@email.com', 'HP', 172000.00),
('Tara Kapoor', 'Female', 'tara.kapoor@email.com', 'Lenovo', 51000.00),
('Jay Sinha', 'Male', 'jay.sinha@email.com', 'Adobe', 106000.00),
('Riya Sen', 'Female', 'riya.sen@email.com', 'Salesforce', 129000.00),
('Samay Roy', 'Male', 'samay.roy@email.com', 'Oracle', 188000.00),
('Navya Saxena', 'Female', 'navya.s@email.com', 'IBM', 145000.00),
('Krish Menon', 'Male', 'krish.menon@email.com', 'Cisco', 112000.00),
('Alisha Khan', 'Female', 'alisha.khan@email.com', 'Intel', 156000.00),
('Rajat Bansal', 'Male', 'rajat.b@email.com', 'Goldman Sachs', 235000.00),
('Naina Agarwal', 'Female', 'naina.agarwal@email.com', 'Deloitte', 94000.00),
('Harsh Vardhan', 'Male', 'harsh.v@email.com', 'KPMG', 168000.00),
('Kriti Singh', 'Female', 'kriti.singh@email.com', 'EY', 121000.00),
('Pranav Joshi', 'Male', 'pranav.j@email.com', 'PwC', 196000.00),
('Shreya Ghosh', 'Female', 'shreya.ghosh@email.com', 'Accenture', 87000.00),
('Ankit Tiwari', 'Male', 'ankit.t@email.com', 'Capgemini', 138000.00),
('Ritu Jain', 'Female', 'ritu.jain@email.com', 'Wipro', 182000.00),
('Mohit Chauhan', 'Male', 'mohit.c@email.com', 'HCL', 63000.00),
('Swati Mishra', 'Female', 'swati.m@email.com', 'Tech Mahindra', 89000.00),
('Gaurav Singh', 'Male', 'gaurav.s@email.com', 'L&T Infotech', 152000.00),
('Richa Sharma', 'Female', 'richa.sharma@email.com', 'Mindtree', 108000.00),
('Chetan Bhagat', 'Male', 'chetan.b@email.com', 'Oracle', 215000.00),
('Anushka Sharma', 'Female', 'anushka.s@email.com', 'Infosys', 58000.00),
('Ravi Shastri', 'Male', 'ravi.shastri@email.com', 'Cricket LTD', 320000.00),
('Smriti Mandhana', 'Female', 'smriti.m@email.com', 'Cricket LTD', 185000.00),
('Virat Kohli', 'Male', 'virat.k@email.com', 'BCCI', 450000.00),
('Mithali Raj', 'Female', 'mithali.r@email.com', 'BCCI', 280000.00),
('Sachin Tendulkar', 'Male', 'sachin.t@email.com', 'Legends', 500000.00),
('PV Sindhu', 'Female', 'pv.sindhu@email.com', 'Badminton', 230000.00),
('Neeraj Chopra', 'Male', 'neeraj.c@email.com', 'Athletics', 195000.00),
('Mary Kom', 'Female', 'mary.kom@email.com', 'Boxing', 210000.00),
('Deepika Kumari', 'Female', 'deepika.k@email.com', 'Archery', 125000.00),
('Saina Nehwal', 'Female', 'saina.n@email.com', 'Badminton', 172000.00),
('Sania Mirza', 'Female', 'sania.m@email.com', 'Tennis', 188000.00),
('Leander Paes', 'Male', 'leander.p@email.com', 'Tennis', 260000.00),
('PT Usha', 'Female', 'pt.usha@email.com', 'Athletics', 290000.00),
('Milkha Singh', 'Male', 'milkha.s@email.com', 'Athletics', 350000.00),
('Rohit Sharma', 'Male', 'rohit.sharma@email.com', 'BCCI', 380000.00),
('Jasprit Bumrah', 'Male', 'jasprit.b@email.com', 'BCCI', 320000.00),
('Ravindra Jadeja', 'Male', 'ravindra.j@email.com', 'BCCI', 295000.00),
('Shikhar Dhawan', 'Male', 'shikhar.d@email.com', 'BCCI', 275000.00),
('KL Rahul', 'Male', 'kl.rahul@email.com', 'BCCI', 265000.00),
('Hardik Pandya', 'Male', 'hardik.p@email.com', 'BCCI', 245000.00),
('Rishabh Pant', 'Male', 'rishabh.p@email.com', 'BCCI', 230000.00),
('Shubman Gill', 'Male', 'shubman.g@email.com', 'BCCI', 185000.00),
('Mohammed Shami', 'Male', 'mohammad.s@email.com', 'BCCI', 210000.00),
('Kuldeep Yadav', 'Male', 'kuldeep.y@email.com', 'BCCI', 165000.00),
('Harmanpreet Kaur', 'Female', 'harmanpreet.k@email.com', 'BCCI', 195000.00),
('Smriti Mandhana', 'Female', 'smriti.m2@email.com', 'BCCI', 185000.00),
('Jhulan Goswami', 'Female', 'jhulan.g@email.com', 'BCCI', 175000.00),
('Poonam Yadav', 'Female', 'poonam.y@email.com', 'BCCI', 145000.00),
('Shafali Verma', 'Female', 'shafali.v@email.com', 'BCCI', 125000.00),
('Deepti Sharma', 'Female', 'deepti.s@email.com', 'BCCI', 155000.00),
('Rajeshwari Gaekwad', 'Female', 'rajeshwari.g@email.com', 'BCCI', 135000.00),
('Punam Raut', 'Female', 'punam.r@email.com', 'BCCI', 128000.00),
('Nikki Pradhan', 'Female', 'nikki.p@email.com', 'Hockey', 98000.00),
('Rani Rampal', 'Female', 'rani.r@email.com', 'Hockey', 145000.00),
('Vandana Katariya', 'Female', 'vandana.k@email.com', 'Hockey', 125000.00),
('Manpreet Singh', 'Male', 'manpreet.s@email.com', 'Hockey', 165000.00),
('PR Sreejesh', 'Male', 'pr.sreejesh@email.com', 'Hockey', 175000.00),
('Harmanpreet Singh', 'Male', 'harmanpreet.s@email.com', 'Hockey', 155000.00),
('Mandeep Singh', 'Male', 'mandeep.s@email.com', 'Hockey', 135000.00),
('Lalit Upadhyay', 'Male', 'lalit.u@email.com', 'Hockey', 128000.00),
('Amit Panghal', 'Male', 'amit.p@email.com', 'Boxing', 142000.00),
('Vikas Krishan', 'Male', 'vikas.k@email.com', 'Boxing', 158000.00),
('Lovlina Borgohain', 'Female', 'lovlina.b@email.com', 'Boxing', 138000.00),
('Nikhat Zareen', 'Female', 'nikhat.z@email.com', 'Boxing', 115000.00);

select 
max(salary)