Create database Football_league;
Use  Football_League;
Create table Team (T_ID int unique,T_Name varchar(100) Primary Key,League varchar(100) not null,H_Ground varchar(60) not null);
desc Team;

insert into Team Values(1,'Manchester United','Premire League','Old Trafford'),(2,'Real Madrid','La Liga','Santiago Bernabéu')
,(3,'PSG','League 1','Parc des Princes'),(4,'Bayern Munich','Bundesliga','Allianz Arena'),(5,'Inter Milan','Serie A','San Siro');
Alter table Team add G_Country varchar(50);
update  team set G_Country='England' where T_ID=1;
update  team set G_Country='Spain' where T_ID=2;
update  team set G_Country='France' where T_ID=3;
update  team set G_Country='Germany' where T_ID=4;
update  team set G_Country='Italy' where T_ID=5;
select * from Team;

create table match_scores select t1.T_Name as Team1, t2.T_Name as Team2
from Team as t1 cross join Team as t2 where if(t1.T_Name=t2.T_Name,null,1) ;


SELECT e.employee_name AS employee,
m.employee_name AS manager FROM 
GFGemployees AS e JOIN GFGemployees 
AS m ON e.manager_id = m.employee_id;