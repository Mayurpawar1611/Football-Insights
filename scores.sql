use football_league;
desc match_scores;
select * from match_scores;
alter table match_scores add t1_score int , add t2_score int;
UPDATE match_scores
SET 
    t1_score = 
    CASE 
        WHEN team1 = 'Manchester United' AND team2 = 'Real Madrid' THEN 3
        WHEN team1 = 'Manchester United' AND team2 = 'PSG' THEN 2
        WHEN team1 = 'Manchester United' AND team2 = 'Bayern Munich' THEN 4
        WHEN team1 = 'Manchester United' AND team2 = 'Inter Milan' THEN 3

        WHEN team2 = 'Manchester United' AND team1 = 'Real Madrid' THEN 1
        WHEN team2 = 'Manchester United' AND team1 = 'PSG' THEN 0
        WHEN team2 = 'Manchester United' AND team1 = 'Bayern Munich' THEN 2
        WHEN team2 = 'Manchester United' AND team1 = 'Inter Milan' THEN 1

        WHEN team1 = 'Real Madrid' AND team2 = 'PSG' THEN 2
        WHEN team1 = 'Real Madrid' AND team2 = 'Bayern Munich' THEN 3
        WHEN team1 = 'Real Madrid' AND team2 = 'Inter Milan' THEN 1

        WHEN team1 = 'PSG' AND team2 = 'Real Madrid' THEN 1
        WHEN team1 = 'PSG' AND team2 = 'Bayern Munich' THEN 2
        WHEN team1 = 'PSG' AND team2 = 'Inter Milan' THEN 3

        WHEN team1 = 'Bayern Munich' AND team2 = 'Real Madrid' THEN 1
        WHEN team1 = 'Bayern Munich' AND team2 = 'PSG' THEN 2
        WHEN team1 = 'Bayern Munich' AND team2 = 'Inter Milan' THEN 1
        ELSE NULL
    END,

    t2_score = 
    CASE 
        WHEN team1 = 'Manchester United' AND team2 = 'Real Madrid' THEN 1
        WHEN team1 = 'Manchester United' AND team2 = 'PSG' THEN 0
        WHEN team1 = 'Manchester United' AND team2 = 'Bayern Munich' THEN 2
        WHEN team1 = 'Manchester United' AND team2 = 'Inter Milan' THEN 1

        WHEN team2 = 'Manchester United' AND team1 = 'Real Madrid' THEN 3
        WHEN team2 = 'Manchester United' AND team1 = 'PSG' THEN 2
        WHEN team2 = 'Manchester United' AND team1 = 'Bayern Munich' THEN 4
        WHEN team2 = 'Manchester United' AND team1 = 'Inter Milan' THEN 3

        WHEN team1 = 'Real Madrid' AND team2 = 'PSG' THEN 1
        WHEN team1 = 'Real Madrid' AND team2 = 'Bayern Munich' THEN 2
        WHEN team1 = 'Real Madrid' AND team2 = 'Inter Milan' THEN 0

        WHEN team1 = 'PSG' AND team2 = 'Real Madrid' THEN 2
        WHEN team1 = 'PSG' AND team2 = 'Bayern Munich' THEN 1
        WHEN team1 = 'PSG' AND team2 = 'Inter Milan' THEN 2

        WHEN team1 = 'Bayern Munich' AND team2 = 'Real Madrid' THEN 2
        WHEN team1 = 'Bayern Munich' AND team2 = 'PSG' THEN 3
        WHEN team1 = 'Bayern Munich' AND team2 = 'Inter Milan' THEN 4
        ELSE NULL
    END;
    
    create table point_table as select *,
		case 
        When t1_score>t2_score then Team1 
        when t1_score<t2_score then Team2
        else 'draw'
        end as status
        from match_scores;
        
drop table points_table;

    
   

