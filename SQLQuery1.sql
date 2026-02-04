create database company1
use company1
create table Employee(
SSN INT identity(1,1) NOT NULL,
Fname varchar(100) NOT NULL,
Lname varchar(100) NOT NULL,
geneder varchar(10) Not NULL,
BDate date Not NULL,
primary key(SSN),
superid int foreign key references Employee(SSN)
);

create table Department(
DepNumber int identity(100,1) NOT NULL,
DepName varchar(100) NOT NULL,
HireDate date ,
primary key(DepNumber)
);
alter table Employee
add Dno int  foreign key references Department(DepNumber)

create table Location(
location varchar(255) NOT NULL,
DNum int  foreign key references Department(DepNumber),
primary key(DNum,location)
);

create table Project(
ProNum int identity(100,1) NOT NULL,
ProName varchar(100) NOT NULL,
location varchar(255) NOT NULL,
city varchar(100) NOT NULL,
primary key(ProNum),
DPNum int  foreign key references Department(DepNumber)
);

create table Dependent(
DepNum int identity(1,1) NOT NULL,
BDate date NOT NULL,
geneder varchar(100) NOT NULL,
primary key (DepNum),
DepSSN int  foreign key references Employee(SSN)
);

create table Work_in(
SSN INT ,
ProNum INT,
hours INT NOT NULL,
primary key (SSN,ProNum),
SSNWork int foreign key references Employee(SSN),
ProNo int foreign key references Project(ProNum)
);

-------------------------------------

insert into Employee(SSN,Fname,Lname,geneder,BDate,superid)
values(10,'Ali','Mohammed','Male','1996-02-3',Null),
      (20,'Ahmed','Mohammed','Male','1994-10-11',Null),
	  (30,'Fatma','Salem','Female','1995-06-03',Null);

select * from Employee

insert into Department(DepName,HireDate)
values('IT','2025-09-21'),
       ('HR','2020-11-08'),
	   ('IT','2019-04-04');
	   select * from Department

	   insert into Location(DNum,location)
	   values(102,'Suhar'),
	         (105,'Muscat'),
			 (100,'Nizwa');
			 select * from Location

			 insert into Project(ProName,location,city,DPNum)
			 values('virtual network for libarary system','Muscat','Al Khuwair',102),
			       ('Talnet Development and learning','Nizwa','Nizwa',101),
				   ('IoT solutions','Muscat','Bawshar',105);
			       
	 select * from Project

	 insert into Dependent(BDate,geneder,DepSSN)
	 values('2000-12-09','Female',3),
	       ('1997-10-07','Male',10),
		   ('2004-05-05','Male',1);

		   select * from Dependent

		   insert into Work_in(SSNWork,ProNum,hours)
		   values(1,101,6),
		         (2,102,9),
				 (3,100,5);

				 alter table Work_in
				 ALTER COLUMN SSNWork INT NOT NULL;

				 select * from Work_in

    update Employee
	set Dno= 101
	where SSN=3

	update Employee
	set Dno= 102
	where SSN=2

	update Employee
	set Dno= 103
	where SSN=1

	drop table Work_in;

	create table Work_in(
SSNWork INT NOT NULL,
ProNum INT NOT NULL,
hours INT NOT NULL,
primary key (SSNWork, ProNum),
foreign key (SSNWork) references Employee(SSN),
foreign key (ProNum) references Project(ProNum)
)
	




