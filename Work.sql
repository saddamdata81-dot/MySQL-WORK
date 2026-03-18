create table Staff
(
Id Int Not Null auto_increment,
NAme varchar(50),
Contact Varchar(50),
City Int Null,
primary key(ID),
foreign key(city) references city (ID)

)
