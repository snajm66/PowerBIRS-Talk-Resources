SELECT
    SUM(InterestRevenuePKR) AS InterestRevenue,
    SUM(FeeIncomePKR) AS FeeIncome,
    SUM(InterestRevenuePKR + FeeIncomePKR) AS TotalRevenue
FROM dw.FactProductMonthly;

SELECT
    SUM(InterestRevenuePKR + FeeIncomePKR) AS Revenue,
    SUM(FundingCostPKR) AS FundingCost,
    SUM(OperatingCostPKR) AS OperatingCost,
    SUM(ImpairmentChargePKR) AS Impairment,
    SUM(
        InterestRevenuePKR
        + FeeIncomePKR
        - FundingCostPKR
        - OperatingCostPKR
        - ImpairmentChargePKR
    ) AS NetContribution
FROM dw.FactProductMonthly;

SELECT
    MAX(MonthDateKey) AS LatestMonth,
    SUM(ClosingBalancePKR) AS TotalDeposits
FROM dw.FactProductMonthly
WHERE MonthDateKey = (
    SELECT MAX(MonthDateKey)
    FROM dw.FactProductMonthly
);

SELECT
    MAX(f.MonthDateKey) AS LatestMonth,
    SUM(f.ClosingBalancePKR) AS TotalDeposits
FROM dw.FactProductMonthly f
INNER JOIN dw.DimProduct p
    ON p.ProductKey = f.ProductKey
WHERE f.MonthDateKey = (
    SELECT MAX(MonthDateKey)
    FROM dw.FactProductMonthly
)
AND p.ProductCategory = 'Deposits';

SELECT
    MAX(MonthDateKey) AS LatestMonth,
    SUM(OutstandingPKR) AS FinancingOutstanding
FROM dw.FactFinancingMonthly
WHERE MonthDateKey = (
    SELECT MAX(MonthDateKey)
    FROM dw.FactFinancingMonthly
);

SELECT
    SUM(InterestRevenuePKR) AS InterestRevenue,
    SUM(FeeIncomePKR) AS FeeIncome,
    SUM(InterestRevenuePKR + FeeIncomePKR) AS TotalRevenue
FROM dw.FactProductMonthly;

SELECT
    SUM(InterestRevenuePKR + FeeIncomePKR) AS Revenue,
    SUM(FundingCostPKR) AS FundingCost,
    SUM(OperatingCostPKR) AS OperatingCost,
    SUM(ImpairmentChargePKR) AS Impairment,
    SUM(
        InterestRevenuePKR
        + FeeIncomePKR
        - FundingCostPKR
        - OperatingCostPKR
        - ImpairmentChargePKR
    ) AS NetContribution
FROM dw.FactProductMonthly;