/*========================================================
  FACT TABLE NONCLUSTERED INDEXES
========================================================*/

-- Facility Snapshot
CREATE NONCLUSTERED INDEX IX_FFS_Customer_Date
ON dw.FactFacilitySnapshot
(
    CustomerKey,
    DateKey
)
INCLUDE
(
    FacilityKey,
    ApprovedLimit,
    FundedOutstanding,
    NonFundedUtilised,
    OverdueAmount,
    NPLAmount
);
GO

CREATE NONCLUSTERED INDEX IX_FFS_Industry_Date
ON dw.FactFacilitySnapshot
(
    IndustryKey,
    DateKey
)
INCLUDE
(
    ApprovedLimit,
    FundedOutstanding,
    NonFundedUtilised,
    OverdueAmount,
    NPLAmount
);
GO

CREATE NONCLUSTERED INDEX IX_FFS_Branch_Date
ON dw.FactFacilitySnapshot
(
    BranchKey,
    DateKey
)
INCLUDE
(
    ApprovedLimit,
    FundedOutstanding,
    NonFundedUtilised
);
GO

CREATE NONCLUSTERED INDEX IX_FFS_RM_Date
ON dw.FactFacilitySnapshot
(
    RMKey,
    DateKey
)
INCLUDE
(
    CustomerKey,
    ApprovedLimit,
    FundedOutstanding,
    NonFundedUtilised
);
GO

/

CREATE NONCLUSTERED INDEX IX_FFS_Risk_Date
ON dw.FactFacilitySnapshot
(
    RiskRatingKey,
    DateKey
)
INCLUDE
(
    CustomerKey,
    FundedOutstanding,
    NonFundedUtilised,
    NPLAmount,
    OverdueAmount
);
GO

-- Customer Revenue
CREATE NONCLUSTERED INDEX IX_FCRM_Date_Industry
ON dw.FactCustomerRevenueMonthly
(
    DateKey,
    IndustryKey
)
INCLUDE
(
    CustomerKey,
    BranchKey,
    RMKey,
    InterestIncome,
    FeeIncome,
    FundingCost,
    OperatingCost,
    ImpairmentCharge
);
GO

CREATE NONCLUSTERED INDEX IX_FCRM_RM_Date
ON dw.FactCustomerRevenueMonthly
(
    RMKey,
    DateKey
)
INCLUDE
(
    CustomerKey,
    InterestIncome,
    FeeIncome,
    FundingCost,
    OperatingCost,
    ImpairmentCharge
);
GO

-- Customer Monthly
CREATE NONCLUSTERED INDEX IX_FCM_Date_Active
ON dw.FactCustomerMonthly
(
    DateKey,
    IsActive
)
INCLUDE
(
    CustomerKey,
    IndustryKey,
    BranchKey,
    RMKey,
    IsNewCustomer
);
GO

CREATE NONCLUSTERED INDEX IX_FCM_RM_Date
ON dw.FactCustomerMonthly
(
    RMKey,
    DateKey
)
INCLUDE
(
    CustomerKey,
    IsActive,
    IsNewCustomer
);
GO
