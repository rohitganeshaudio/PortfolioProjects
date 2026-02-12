
Select *
From CovidProject..CovidDeaths
Where continent is not null
Order by 3,4


Select location, date, total_cases, total_deaths
From CovidProject..CovidDeaths
Where continent is not null
Order by 1,2


-- Looking at Total Cases vs Total Deaths
-- Shows likelihood of dying after contracting Covid in each country

Select location, date, total_cases, total_deaths, (total_deaths/total_cases)*100 as DeathPercentage
From CovidProject..CovidDeaths
Where location like 'India' and continent is not null
Order by 1,2

-- Looking at Total Cases vs Population
-- Shows what percentage of people got Covid in each Country

Select location, date, population, total_cases, (total_cases/population)*100 as DeathPercentage
From CovidProject..CovidDeaths
Where location like 'India' And continent is not null
Order by 1,2


-- Looking at Countries with highest infection rate compared to population

Select location, population, MAX(total_cases) as HighestInfectionCount, Max((total_cases/population))*100 as PercentPopulationInfected
From CovidProject..CovidDeaths
Where continent is not null
Group by location, population
Order by PercentPopulationInfected desc


-- Showing Countries with the Highest Death Count per Population

Select location, MAX(cast(total_deaths as INT)) as TotalDeathCount
From CovidProject..CovidDeaths
Where continent is not null
Group by location
Order by TotalDeathCount desc

-- BREAKING THINGS DOWN BY CONTINENT

Select continent, MAX(cast(total_deaths as INT)) as TotalDeathCount
From CovidProject..CovidDeaths
Where continent is not null
Group by continent
Order by TotalDeathCount desc

-- Showing the Continents with the Highest Death Count per Population

Select continent, MAX(cast(total_deaths as INT)) as TotalDeathCount
From CovidProject..CovidDeaths
Where continent is not null
Group by continent
Order by TotalDeathCount desc

-- GLOBAL DATA

Select date, SUM(new_cases) as TotalCases, SUM(cast(new_deaths as INT)) as TotalDeaths, SUM(cast(new_deaths as INT))/SUM(new_cases)*100 as DeathPercentage
From CovidProject..CovidDeaths
Where continent is not null
Group by date
Order by 1,2

-- Looking at Total Cases vs Total Deaths OVERALL

Select SUM(new_cases) as TotalCases, SUM(cast(new_deaths as INT)) as TotalDeaths, SUM(cast(new_deaths as INT))/SUM(new_cases)*100 as DeathPercentage
From CovidProject..CovidDeaths
Where continent is not null
Order by 1,2


-- Looking at Total Population vs Vaccinations

Select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations
, SUM(cast(vac.new_vaccinations as INT)) Over (Partition by dea.location Order by dea.location, dea.date) as RollingPeopleVaccinated
From CovidProject..CovidDeaths dea
Join CovidProject..CovidVaccinations vac
	On dea.location = vac.location
	and dea.date = vac.date
Where dea.continent is not null
Order by 2,3

-- CTE

With PopvsVac (Continent, Location, Date, Population, New_Vaccinations, RollingPeopleVaccinated)
as
(
Select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations
, SUM(cast(vac.new_vaccinations as INT)) Over (Partition by dea.location Order by dea.location, dea.date) as RollingPeopleVaccinated
From CovidProject..CovidDeaths dea
Join CovidProject..CovidVaccinations vac
	On dea.location = vac.location
	and dea.date = vac.date
Where dea.continent is not null
--Order by 2,3
)
Select *, (RollingPeopleVaccinated/Population)*100 as PercentVaccinated
From PopvsVac

-- Temp Table

Drop Table if exists #PercentPopulationVaccinated
Create Table #PercentPopulationVaccinated
(
Continent nvarchar(255),
Location nvarchar(255),
Date datetime,
Population numeric,
New_vaccinations numeric,
RollingPeopleVaccinated numeric
)


Insert Into #PercentPopulationVaccinated
Select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations
, SUM(cast(vac.new_vaccinations as INT)) Over (Partition by dea.location Order by dea.location, dea.date) as RollingPeopleVaccinated
From CovidProject..CovidDeaths dea
Join CovidProject..CovidVaccinations vac
	On dea.location = vac.location
	and dea.date = vac.date
--Where dea.continent is not null
--Order by 2,3

Select *, (RollingPeopleVaccinated/Population)*100 as PercentPopulationVaccinated
From #PercentPopulationVaccinated



-- Creating View to store data for later Visualisations

Create View PecentPopulationVaccinated as 
Select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations
, SUM(cast(vac.new_vaccinations as INT)) Over (Partition by dea.location Order by dea.location, dea.date) as RollingPeopleVaccinated
From CovidProject..CovidDeaths dea
Join CovidProject..CovidVaccinations vac
	On dea.location = vac.location
	and dea.date = vac.date
--Where dea.continent is not null
--Order by 2,3

Select *
From PecentPopulationVaccinated

--

Create View TotalCasesvsTotalDeathsIndia as
Select location, date, total_cases, total_deaths, (total_deaths/total_cases)*100 as DeathPercentage
From CovidProject..CovidDeaths
Where location like 'India' and continent is not null
--Order by 1,2

Select *
From TotalCasesvsTotalDeathsIndia

--

Create View TotalCasesvsTotalPopulationIndia as
Select location, date, population, total_cases, (total_cases/population)*100 as DeathPercentage
From CovidProject..CovidDeaths
Where location like 'India' And continent is not null
--Order by 1,2

Select *
From TotalCasesvsTotalPopulationIndia

--

Create View CountriesWithHighestInfectionRates as
Select location, population, MAX(total_cases) as HighestInfectionCount, Max((total_cases/population))*100 as PercentPopulationInfected
From CovidProject..CovidDeaths
Where continent is not null
Group by location, population
--Order by PercentPopulationInfected desc

Select *
From CountriesWithHighestInfectionRates

--

Create View CountriesWithHighestDeathCount as
Select location, MAX(cast(total_deaths as INT)) as TotalDeathCount
From CovidProject..CovidDeaths
Where continent is not null
Group by location
--Order by TotalDeathCount desc

Select *
From CountriesWithHighestDeathCount

--

Create View ContinentsWithHighestDeathCount as
Select continent, MAX(cast(total_deaths as INT)) as TotalDeathCount
From CovidProject..CovidDeaths
Where continent is not null
Group by continent
--Order by TotalDeathCount desc

Select *
From ContinentsWithHighestDeathCount

--

