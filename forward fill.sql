;with cte
as
(
	select *,row_number() over(order by (select null)) rn
	from brands 
)
,cte2
as
(
	select *,lead(rn,1) over(order by rn) next_rn
	from cte
	where category is not null
)
select *
from cte 
join cte2
on 1=1
and cte.rn >= cte2.rn and (cte.rn <= cte2.next_rn-1 or cte2.next_rn is null)



--select *
--from brands 


