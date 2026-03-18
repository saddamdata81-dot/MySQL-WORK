use star;
create table SSC(
	Roll_No serial primary key Not Null,
    First_name Varchar(150) Not Null,
    Last_name Varchar(150) Not Null,
    Gender Varchar(20) Not Null,
    Age Int Not Null);

create table Staff(
	Sr_No serial Not Null,
    Staff_name Varchar (150) Not Null primary key,
    Age int Not Null,
    Salary Int Not Null,
    PF_Amt Int Not Null,
    ESIC Int Not Null,
    PT Int Not Null
    );
    
select * from Staff