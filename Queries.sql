-------------------------------------KPIS-------------------------------------
-- 1- # Services
select COUNT(service_id) as Services_Count from [dbo].[Services_data] 

-- 2- Total Revenue
select Sum(total_revenue) as Total_Revenue from [dbo].[Services_data] 

-- 3- # Clients
select COUNT(DISTINCT(client_name)) as Clients_Count from [dbo].[Services_data]

-- 4- # Total Hours
select Sum(hours) as Total_Hours from [dbo].[Services_data]

-- 5- # Services per Region 
select b.Region, COUNT(service_id) as Services_Count from [dbo].[Services_data] s join [dbo].[Branch_data] b
on s.branch_id=b.Branch_ID
group by b.Region

-- 6- # Total Revenue per Region 
select b.Region, sum(total_revenue) as Total_Revenue from [dbo].[Services_data] s join [dbo].[Branch_data] b
on s.branch_id=b.Branch_ID
group by b.Region


-- 7- # Services per Country 
select b.Country, COUNT(service_id) as Services_Count from [dbo].[Services_data] s join [dbo].[Branch_data] b
on s.branch_id=b.Branch_ID
group by b.Country

-- 8- # Total Revenue per Country 
select b.Country, sum(total_revenue) as Total_Revenue from [dbo].[Services_data] s join [dbo].[Branch_data] b
on s.branch_id=b.Branch_ID
group by b.Country



--9- Calnder Date Dim
CREATE TABLE DimDate
(
    DateKey INT PRIMARY KEY,
    FullDate DATE,
    DayNumber INT,
    DayName NVARCHAR(20),
    DayOfWeek INT,
    MonthNumber INT,
    MonthName NVARCHAR(20),
    QuarterNumber INT,
    YearNumber INT
);
DECLARE @StartDate DATE;
DECLARE @EndDate DATE;
SELECT 
    @StartDate = MIN(service_date),
    @EndDate   = MAX(service_date)
FROM Services_data;
WHILE @StartDate <= @EndDate BEGIN
INSERT INTO DimDate VALUES
(
    CONVERT(INT, FORMAT(@StartDate,'yyyyMMdd')),
    @StartDate,
    DAY(@StartDate),
    DATENAME(WEEKDAY,@StartDate),
    DATEPART(WEEKDAY,@StartDate),
    MONTH(@StartDate),
    DATENAME(MONTH,@StartDate),
    DATEPART(QUARTER,@StartDate),
    YEAR(@StartDate)
)
SET @StartDate = DATEADD(DAY,1,@StartDate)
END