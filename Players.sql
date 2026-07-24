create table player_details(P_ID int,P_Name varchar(50) primary key,Position varchar(50) not null,Nationality varchar(50),Age int);

alter table player_details add P_ID int not null;

use Football_league;

Alter table player_details modify P_Name varchar(50) not null;

Alter table player_details drop P_Name;

Alter table player_details add primary key(P_ID,P_Name);

Alter table player_details add Constraint ckp foreign key fkp (T_Name) references Team (T_Name);

desc player_details;

select * from player_details;	

insert into player_details values(1, 'Manuel Neuer', 'Goalkeeper', 'Germany', 37),  
(2, 'Joshua Kimmich', 'Defender', 'Germany', 29),  
(3, 'Jamal Musiala', 'Midfielder', 'Germany', 21),  
(4, 'Leroy Sané', 'Forward', 'Germany', 28),  
(5, 'Harry Kane', 'Striker', 'England', 30),  

-- Inter Milan 5-A-Side  
(6, 'Yann Sommer', 'Goalkeeper', 'Switzerland', 35),  
(7, 'Alessandro Bastoni', 'Defender', 'Italy', 24),  
(8, 'Nicolò Barella', 'Midfielder', 'Italy', 27),  
(9, 'Marcus Thuram', 'Forward', 'France', 26),  
(10, 'Lautaro Martínez', 'Striker', 'Argentina', 26),  

-- Manchester United 5-A-Side  
(11, 'André Onana', 'Goalkeeper', 'Cameroon', 28),  
(12, 'Lisandro Martínez', 'Defender', 'Argentina', 26),  
(13, 'Bruno Fernandes', 'Midfielder', 'Portugal', 29),  
(14, 'Marcus Rashford', 'Forward', 'England', 26),  
(15, 'Rasmus Højlund', 'Striker', 'Denmark', 21),  

-- PSG 5-A-Side  
(16, 'Gianluigi Donnarumma', 'Goalkeeper', 'Italy', 25),  
(17, 'Marquinhos', 'Defender', 'Brazil', 29),  
(18, 'Warren Zaïre-Emery', 'Midfielder', 'France', 18),  
(19, 'Ousmane Dembélé', 'Forward', 'France', 26),  
(20, 'Kylian Mbappé', 'Striker', 'France', 25),  

-- Real Madrid 5-A-Side  
(21, 'Thibaut Courtois', 'Goalkeeper', 'Belgium', 31),  
(22, 'Éder Militão', 'Defender', 'Brazil', 26),  
(23, 'Jude Bellingham', 'Midfielder', 'England', 20),  
(24, 'Vinícius Jr.', 'Forward', 'Brazil', 23),  
(25, 'Rodrygo', 'Striker', 'Brazil', 23);  
UPDATE player_details SET T_Name = 'Inter Milan' WHERE P_Name = 'Alessandro Bastoni';
UPDATE player_details SET T_Name = 'Manchester United' WHERE P_Name = 'André Onana';
UPDATE player_details SET T_Name = 'Manchester United' WHERE P_Name = 'Bruno Fernandes';
UPDATE player_details SET T_Name = 'Real Madrid' WHERE P_Name = 'Éder Militão';
UPDATE player_details SET T_Name = 'PSG' WHERE P_Name = 'Gianluigi Donnarumma';
UPDATE player_details SET T_Name = 'Bayern Munich' WHERE P_Name = 'Harry Kane';
UPDATE player_details SET T_Name = 'Bayern Munich' WHERE P_Name = 'Jamal Musiala';
UPDATE player_details SET T_Name = 'Bayern Munich' WHERE P_Name = 'Joshua Kimmich';
UPDATE player_details SET T_Name = 'Real Madrid' WHERE P_Name = 'Jude Bellingham';
UPDATE player_details SET T_Name = 'PSG' WHERE P_Name = 'Kylian Mbappé';
UPDATE player_details SET T_Name = 'Inter Milan' WHERE P_Name = 'Lautaro Martínez';
UPDATE player_details SET T_Name = 'Bayern Munich' WHERE P_Name = 'Leroy Sané';
UPDATE player_details SET T_Name = 'Manchester United' WHERE P_Name = 'Lisandro Martínez';
UPDATE player_details SET T_Name = 'Bayern Munich' WHERE P_Name = 'Manuel Neuer';
UPDATE player_details SET T_Name = 'Manchester United' WHERE P_Name = 'Marcus Rashford';
UPDATE player_details SET T_Name = 'Inter Milan' WHERE P_Name = 'Marcus Thuram';
UPDATE player_details SET T_Name = 'PSG' WHERE P_Name = 'Marquinhos';
UPDATE player_details SET T_Name = 'Inter Milan' WHERE P_Name = 'Nicolò Barella';
UPDATE player_details SET T_Name = 'PSG' WHERE P_Name = 'Ousmane Dembélé';
UPDATE player_details SET T_Name = 'Manchester United' WHERE P_Name = 'Rasmus Højlund';
UPDATE player_details SET T_Name = 'Real Madrid' WHERE P_Name = 'Rodrygo';
UPDATE player_details SET T_Name = 'Real Madrid' WHERE P_Name = 'Thibaut Courtois';
UPDATE player_details SET T_Name = 'Real Madrid' WHERE P_Name = 'Vinícius Jr.';
UPDATE player_details SET T_Name = 'PSG' WHERE P_Name = 'Warren Zaïre-Emery';
UPDATE player_details SET T_Name = 'Inter Milan' WHERE P_Name = 'Yann Sommer';
UPDATE player_details SET P_Name = 'Manuel Neuer' WHERE Nationality = 'Germany' And Age=37;
UPDATE player_details SET P_ID = '1' WHERE Nationality = 'Germany' And Age=37;

alter table player_details modify P_ID int primary key auto_increment;

update player_details set P_Name=NULL where Position='Goalkeeper' AND Age=37 ;

Alter Table player_details modify P_ID int first;
Alter Table player_details modify P_Name varchar(50) after P_ID  ;

select * from player_details order by T_Name asc;

UPDATE player_details
SET P_Name= CASE 
    WHEN P_ID = 1 THEN 'Alessandro Bastoni'
    WHEN P_ID = 2 THEN 'André Onana'
    WHEN P_ID = 3 THEN 'Bruno Fernandes'
    WHEN P_ID = 4 THEN 'Éder Militão'
    WHEN P_ID = 5 THEN 'Gianluigi Donnarumma'
    
    WHEN P_ID = 6 THEN 'Harry Kane'
    WHEN P_ID = 7 THEN 'Jamal Musiala'
    WHEN P_ID = 8 THEN 'Joshua Kimmich'
    WHEN P_ID = 9 THEN 'Jude Bellingham'
    WHEN P_ID = 10 THEN 'Kylian Mbappé'
    
    WHEN P_ID = 11 THEN 'Lautaro Martínez'
    WHEN P_ID = 12 THEN 'Leroy Sané'
    WHEN P_ID = 13 THEN 'Lisandro Martínez'
    WHEN P_ID = 14 THEN 'Manuel Neuer'
    WHEN P_ID = 15 THEN 'Marcus Rashford'
    
    WHEN P_ID = 16 THEN 'Marcus Thuram'
    WHEN P_ID = 17 THEN 'Marquinhos'
    WHEN P_ID = 18 THEN 'Nicolò Barella'
    WHEN P_ID = 19 THEN 'Ousmane Dembélé'
    WHEN P_ID = 20 THEN 'Rasmus Højlund'
    
    WHEN P_ID = 21 THEN 'Rodrygo'
    WHEN P_ID = 22 THEN 'Thibaut Courtois'
    WHEN P_ID = 23 THEN 'Vinícius Jr.'
    WHEN P_ID = 24 THEN 'Warren Zaïre-Emery'
    WHEN P_ID = 25 THEN 'Yann Sommer'
END;
