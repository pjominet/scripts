select *
--delete
from Shared.TeamUser
where UserId = (select Id
from dbo.AspNetUsers
where Email = 'youssra.fatihi@rsm.lu')

select *
--delete
from dbo.AspNetUsers
where Email = 'youssra.fatihi@rsm.lu'