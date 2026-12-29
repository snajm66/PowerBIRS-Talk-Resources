CREATE TABLE dw.FactFacilitySnapshot
(
    SnapshotKey        BIGINT IDENTITY(1,1) NOT NULL,
    DateKey            INT               NOT NULL,
    FacilityKey        INT               NOT NULL,
    CustomerKey        INT               NOT NULL,
    IndustryKey        INT               NOT NULL,
    BranchKey          INT               NOT NULL,
    RMKey              INT               NOT NULL,
    RiskRatingKey      INT               NOT NULL,

    ApprovedLimit      DECIMAL(18,2)     NOT NULL,
    FundedOutstanding  DECIMAL(18,2)     NOT NULL
        CONSTRAINT DF_FFS_Funded DEFAULT (0),
    NonFundedUtilised  DECIMAL(18,2)     NOT NULL
        CONSTRAINT DF_FFS_NonFunded DEFAULT (0),
    OverdueAmount      DECIMAL(18,2)     NOT NULL
        CONSTRAINT DF_FFS_Overdue DEFAULT (0),
    NPLAmount          DECIMAL(18,2)     NOT NULL
        CONSTRAINT DF_FFS_NPL DEFAULT (0),

    CONSTRAINT PK_FactFacilitySnapshot
        PRIMARY KEY CLUSTERED (SnapshotKey),

    CONSTRAINT UQ_FactFacilitySnapshot_MonthFacility
        UNIQUE (DateKey, FacilityKey),

    CONSTRAINT FK_FFS_DimDate
        FOREIGN KEY (DateKey)
        REFERENCES dw.DimDate(DateKey),

    CONSTRAINT FK_FFS_DimFacility
        FOREIGN KEY (FacilityKey)
        REFERENCES dw.DimFacility(FacilityKey),

    CONSTRAINT FK_FFS_DimCustomer
        FOREIGN KEY (CustomerKey)
        REFERENCES dw.DimCustomer(CustomerKey),

    CONSTRAINT FK_FFS_DimIndustry
        FOREIGN KEY (IndustryKey)
        REFERENCES dw.DimIndustry(IndustryKey),

    CONSTRAINT FK_FFS_DimBranch
        FOREIGN KEY (BranchKey)
        REFERENCES dw.DimBranch(BranchKey),

    CONSTRAINT FK_FFS_DimRM
        FOREIGN KEY (RMKey)
        REFERENCES dw.DimRelationshipManager(RMKey),

    CONSTRAINT FK_FFS_DimRiskRating
        FOREIGN KEY (RiskRatingKey)
        REFERENCES dw.DimRiskRating(RiskRatingKey),

    CONSTRAINT CK_FFS_NonNegative
        CHECK
        (
            ApprovedLimit >= 0
            AND FundedOutstanding >= 0
            AND NonFundedUtilised >= 0
            AND OverdueAmount >= 0
            AND NPLAmount >= 0
        ),

    CONSTRAINT CK_FFS_NPL
        CHECK (NPLAmount <= FundedOutstanding),

    CONSTRAINT CK_FFS_Overdue
        CHECK (OverdueAmount <= FundedOutstanding)
);
GO

CREATE TABLE dw.FactCustomerRevenueMonthly
(
    RevenueKey       BIGINT IDENTITY(1,1) NOT NULL,
    DateKey          INT               NOT NULL,
    CustomerKey      INT               NOT NULL,
    IndustryKey      INT               NOT NULL,
    BranchKey        INT               NOT NULL,
    RMKey            INT               NOT NULL,

    InterestIncome   DECIMAL(18,2)     NOT NULL
        CONSTRAINT DF_FCRM_Interest DEFAULT (0),
    FeeIncome        DECIMAL(18,2)     NOT NULL
        CONSTRAINT DF_FCRM_Fee DEFAULT (0),
    FundingCost      DECIMAL(18,2)     NOT NULL
        CONSTRAINT DF_FCRM_Funding DEFAULT (0),
    OperatingCost    DECIMAL(18,2)     NOT NULL
        CONSTRAINT DF_FCRM_Operating DEFAULT (0),
    ImpairmentCharge DECIMAL(18,2)     NOT NULL
        CONSTRAINT DF_FCRM_Impairment DEFAULT (0),

    CONSTRAINT PK_FactCustomerRevenueMonthly
        PRIMARY KEY CLUSTERED (RevenueKey),

    CONSTRAINT UQ_FCRM_MonthCustomer
        UNIQUE (DateKey, CustomerKey),

    CONSTRAINT FK_FCRM_DimDate
        FOREIGN KEY (DateKey)
        REFERENCES dw.DimDate(DateKey),

    CONSTRAINT FK_FCRM_DimCustomer
        FOREIGN KEY (CustomerKey)
        REFERENCES dw.DimCustomer(CustomerKey),

    CONSTRAINT FK_FCRM_DimIndustry
        FOREIGN KEY (IndustryKey)
        REFERENCES dw.DimIndustry(IndustryKey),

    CONSTRAINT FK_FCRM_DimBranch
        FOREIGN KEY (BranchKey)
        REFERENCES dw.DimBranch(BranchKey),

    CONSTRAINT FK_FCRM_DimRM
        FOREIGN KEY (RMKey)
        REFERENCES dw.DimRelationshipManager(RMKey),

    CONSTRAINT CK_FCRM_NonNegative
        CHECK
        (
            InterestIncome >= 0
            AND FeeIncome >= 0
            AND FundingCost >= 0
            AND OperatingCost >= 0
            AND ImpairmentCharge >= 0
        )
);
GO

CREATE TABLE dw.FactCustomerMonthly
(
    CustomerMonthKey BIGINT IDENTITY(1,1) NOT NULL,
    DateKey          INT               NOT NULL,
    CustomerKey      INT               NOT NULL,
    IndustryKey      INT               NOT NULL,
    BranchKey        INT               NOT NULL,
    RMKey            INT               NOT NULL,

    IsActive         BIT               NOT NULL
        CONSTRAINT DF_FCM_IsActive DEFAULT (1),
    IsNewCustomer    BIT               NOT NULL
        CONSTRAINT DF_FCM_IsNew DEFAULT (0),

    CONSTRAINT PK_FactCustomerMonthly
        PRIMARY KEY CLUSTERED (CustomerMonthKey),

    CONSTRAINT UQ_FCM_MonthCustomer
        UNIQUE (DateKey, CustomerKey),

    CONSTRAINT FK_FCM_DimDate
        FOREIGN KEY (DateKey)
        REFERENCES dw.DimDate(DateKey),

    CONSTRAINT FK_FCM_DimCustomer
        FOREIGN KEY (CustomerKey)
        REFERENCES dw.DimCustomer(CustomerKey),

    CONSTRAINT FK_FCM_DimIndustry
        FOREIGN KEY (IndustryKey)
        REFERENCES dw.DimIndustry(IndustryKey),

    CONSTRAINT FK_FCM_DimBranch
        FOREIGN KEY (BranchKey)
        REFERENCES dw.DimBranch(BranchKey),

    CONSTRAINT FK_FCM_DimRM
        FOREIGN KEY (RMKey)
        REFERENCES dw.DimRelationshipManager(RMKey)
);
GO