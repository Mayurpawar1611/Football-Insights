use football_league;

select * from point_table;

update point_table set t1_score=2 , t2_score=2 where  status='draw' ;

select status,count(status) from point_table where status!= 'draw' group by status;

Alter table point_table change status Win varchar(50);

select Win,count(Win), case
			when t1_score<t2_score then Team1 
            when t2_score<t1_score then Team1
            else 'draw'
            end as Lost,
		case
			when t1_score=t2_score then 'draw' 
            else NULL
            end as Draw
		from point_table group by case
        when t1_score<t2_score then Team1 
            when t2_score<t1_score then Team1
            else 'draw' end,
		case
			when t1_score=t2_score then 'draw' 
            else NULL end
          ;
        

select  Team1,Team2
	
		-- case 
-- 			when t1_score<t2_score then Team1 
--             when t2_score<t1_score then Team2
--             end as Lost,
-- 		count(case 
-- 			when t1_score<t2_score then Team1 
--             when t2_score<t1_score then Team2
--              end) as Lost_count
		-- case 
-- 			when t1_score=t2_score then 'draw' 
--             else NULL end as Draw,
-- 		count(case 
-- 			when t1_score=t2_score then 'draw' 
--             else NULL end )as Draw_count
            
			from point_table 
            where Win='draw'
            ;


            

          
       
	
        

		


