use world;
Select co.name as CountryName,
count(c.ID) as CityCount
from Country as co
left join City as c
on c.countrycode=co.code
group by co.name, co.code
having CityCount=0 or CityCount=1
order by CityCount ASC, CountryName asc;

Select co.name as CountryName,
count(c.ID) as LargeCityCount
from country as co 
left join city as c
on c.countrycode=co.code
and  c.Population>1000000
group by co.code,co.name
order by LargeCityCount ASC,CountryName Asc;
select co.name as CountryName,
count(c.ID) as CityCount
from country as co
left join city as c
on c.countrycode=co.code
and c.Population>500000
group by co.code,co.name
order by CityCount desc,CountryName ASC;

Select co.name as CountryName,
count(c.ID) as CityCount
from Country as co
left join city as c
on c.countrycode= co.code
and c.Population>500000
group by co.name,co.code
having CityCount=1
order by CityCount ASC ,CountryName ASC;

Select co.name as CountryName,
count(c.ID) as CityCount
from Country as co
left join City as c
on c.countrycode=co.code
and c.Population>1000000
group by co.name,co.code
having CityCount=0 or CityCount=1
Order by CountryName asc;





