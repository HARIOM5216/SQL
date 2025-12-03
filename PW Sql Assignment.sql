use world;
select * from country;

# Question 1 : Count how many cities are there in each country?
select c.Name as Country,count(ci.ID) as NumberofCities
from country c left join city ci
on c.Code = ci.CountryCode
group by c.Code, c.Name
order by NumberofCities desc;

# Question 2 : Display all continents having more than 30 countries.
select Continent, count(Code) as NumberofCountries
from country
group by Continent
having count(Code) > 30;

# Question 3 : List regions whose total population exceeds 200 million.
select Region, sum(Population) as TotalPopulation
from country
group by Region
having sum(Population) > 200000000;

#Question 4 : Find the top 5 continents by average GNP per country.
select Continent, avg(GNP) as AvgGNP
from country
group by Continent
order by AvgGNP desc
limit 5;

#Question 5 : Find the total number of official languages spoken in each continent.
select c.Continent, count(distinct cl.Language) as TotalofficialLanguage
from country c
join countrylanguage cl
on c.Code = cl.CountryCode
where cl.IsOfficial = 'T'
group by c.Continent
order by TotalofficialLanguage desc;

#Question 6 : Find the maximum and minimum GNP for each continent.
select Continent, max(GNP), min(GNP)
from country
group by Continent
order by Continent;

#Question 7 : Find the country with the highest average city population.
select c.Name as Country, avg(ci.Population) as AverageCityPopulation
from country c
join city ci 
on c.Code = ci.CountryCode
group by c.Code, c.Name
order by AverageCityPopulation desc
limit 1;

# Question 8 : List continents where the average city population is greater than 200,000.
select c.Continent, avg(ci.Population) as AvgCityPopulation
from country c join city ci
on c.Code = ci.CountryCode
group by c.Continent
having avg(ci.Population) > 200000
order by AvgCityPopulation desc;

# Question 9 : Find the total population and average life expectancy for each continent, ordered by average life
# expectancy descending.
select Continent, sum(Population) as TotalPopulation, avg(LifeExpectancy) AS AvgLifeExpectancy
from country
group by Continent
order by AvgLifeExpectancy desc;

#Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where
# total population is over 200 million.
select Continent, sum(Population) as TotalPopulation, avg(LifeExpectancy) as AvgLifeExpectancy
from country
group by Continent
having sum(Population) > 200000000
ORDER BY AvgLifeExpectancy desc
LIMIT 3;