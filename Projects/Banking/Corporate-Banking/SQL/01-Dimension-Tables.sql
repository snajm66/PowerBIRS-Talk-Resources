/*========================================================
  PROJECT: Corporate Banking Portfolio & Exposure
  DATABASE: PEB_CorporateBanking
  SERVER: SYED-NAJ\SQLEXPRESS
========================================================*/

USE master;
GO

IF DB_ID(N'PEB_CorporateBanking') IS NULL
BEGIN
    CREATE DATABASE PEB_CorporateBanking;
END;
GO

USE PEB_CorporateBanking;
GO

IF SCHEMA_ID(N'dw') IS NULL
BEGIN
    EXEC(N'CREATE SCHEMA dw AUTHORIZATION dbo;');
END;
GO

CREATE TABLE dw.DimDate
(
    DateKey         INT          NOT NULL,
    FullDate        DATE         NOT NULL,
    CalendarYear    SMALLINT     NOT NULL,
    QuarterNumber   TINYINT      NOT NULL,
    QuarterName     VARCHAR(2)   NOT NULL,
    MonthNumber     TINYINT      NOT NULL,
    MonthName       VARCHAR(20)  NOT NULL,
    MonthShortName  CHAR(3)      NOT NULL,
    MonthYear       CHAR(7)      NOT NULL,
    MonthStartDate  DATE         NOT NULL,
    MonthEndDate    DATE         NOT NULL,
    DayOfMonth      TINYINT      NOT NULL,
    DayName         VARCHAR(15)  NOT NULL,
    IsWeekend       BIT          NOT NULL,
    IsMonthEnd      BIT          NOT NULL,

    CONSTRAINT PK_DimDate
        PRIMARY KEY CLUSTERED (DateKey),

    CONSTRAINT UQ_DimDate_FullDate
        UNIQUE (FullDate),

    CONSTRAINT CK_DimDate_DateKey
        CHECK (DateKey BETWEEN 20230101 AND 20261231),

    CONSTRAINT CK_DimDate_MonthNumber
        CHECK (MonthNumber BETWEEN 1 AND 12),

    CONSTRAINT CK_DimDate_QuarterNumber
        CHECK (QuarterNumber BETWEEN 1 AND 4),

    CONSTRAINT CK_DimDate_DayOfMonth
        CHECK (DayOfMonth BETWEEN 1 AND 31)
);
GO

CREATE TABLE dw.DimIndustry
(
    IndustryKey     INT IDENTITY(1,1) NOT NULL,
    IndustryCode    VARCHAR(20)       NOT NULL,
    IndustryName    VARCHAR(100)      NOT NULL,
    SectorGroup     VARCHAR(100)      NULL,
    IndustryStatus  VARCHAR(20)       NOT NULL
        CONSTRAINT DF_DimIndustry_Status DEFAULT ('Active'),

    CONSTRAINT PK_DimIndustry
        PRIMARY KEY CLUSTERED (IndustryKey),

    CONSTRAINT UQ_DimIndustry_Code
        UNIQUE (IndustryCode),

    CONSTRAINT UQ_DimIndustry_Name
        UNIQUE (IndustryName),

    CONSTRAINT CK_DimIndustry_Status
        CHECK (IndustryStatus IN ('Active', 'Inactive'))
);
GO

CREATE TABLE dw.DimBranch
(
    BranchKey      INT IDENTITY(1,1) NOT NULL,
    BranchCode     VARCHAR(20)       NOT NULL,
    BranchName     VARCHAR(120)      NOT NULL,
    City           VARCHAR(80)       NOT NULL,
    Province       VARCHAR(80)       NOT NULL,
    Region         VARCHAR(80)       NOT NULL,
    BranchStatus   VARCHAR(20)       NOT NULL
        CONSTRAINT DF_DimBranch_Status DEFAULT ('Active'),

    CONSTRAINT PK_DimBranch
        PRIMARY KEY CLUSTERED (BranchKey),

    CONSTRAINT UQ_DimBranch_Code
        UNIQUE (BranchCode),

    CONSTRAINT CK_DimBranch_Status
        CHECK (BranchStatus IN ('Active', 'Inactive'))
);
GO

CREATE TABLE dw.DimRelationshipManager
(
    RMKey          INT IDENTITY(1,1) NOT NULL,
    RMCode         VARCHAR(20)       NOT NULL,
    RMName         VARCHAR(120)      NOT NULL,
    RMTeam         VARCHAR(80)       NOT NULL,
    SeniorityLevel VARCHAR(40)       NULL,
    RMStatus       VARCHAR(20)       NOT NULL
        CONSTRAINT DF_DimRM_Status DEFAULT ('Active'),

    CONSTRAINT PK_DimRelationshipManager
        PRIMARY KEY CLUSTERED (RMKey),

    CONSTRAINT UQ_DimRM_Code
        UNIQUE (RMCode),

    CONSTRAINT CK_DimRM_Status
        CHECK (RMStatus IN ('Active', 'Inactive'))
);
GO

CREATE TABLE dw.DimCustomer
(
    CustomerKey       INT IDENTITY(1,1) NOT NULL,
    CustomerID        VARCHAR(30)       NOT NULL,
    CustomerName      VARCHAR(150)      NOT NULL,
    CustomerType      VARCHAR(30)       NOT NULL,
    RegistrationNo    VARCHAR(50)       NULL,
    TaxRegistrationNo VARCHAR(50)       NULL,
    OnboardingDate    DATE              NOT NULL,
    CustomerStatus    VARCHAR(20)       NOT NULL
        CONSTRAINT DF_DimCustomer_Status DEFAULT ('Active'),
    City              VARCHAR(80)       NULL,
    Province          VARCHAR(80)       NULL,

    CONSTRAINT PK_DimCustomer
        PRIMARY KEY CLUSTERED (CustomerKey),

    CONSTRAINT UQ_DimCustomer_CustomerID
        UNIQUE (CustomerID),

    CONSTRAINT CK_DimCustomer_Type
        CHECK (CustomerType IN
            ('Corporate', 'SME', 'Commercial')),

    CONSTRAINT CK_DimCustomer_Status
        CHECK (CustomerStatus IN
            ('Active', 'Inactive', 'Closed'))
);
GO

CREATE TABLE dw.DimFacility
(
    FacilityKey      INT IDENTITY(1,1) NOT NULL,
    FacilityID       VARCHAR(30)       NOT NULL,
    FacilityName     VARCHAR(120)      NOT NULL,
    FacilityType     VARCHAR(30)       NOT NULL,
    ProductCategory  VARCHAR(60)       NOT NULL,
    CurrencyCode     CHAR(3)           NOT NULL
        CONSTRAINT DF_DimFacility_Currency DEFAULT ('PKR'),
    StartDate        DATE              NOT NULL,
    MaturityDate     DATE              NOT NULL,
    FacilityStatus   VARCHAR(20)       NOT NULL
        CONSTRAINT DF_DimFacility_Status DEFAULT ('Active'),

    CONSTRAINT PK_DimFacility
        PRIMARY KEY CLUSTERED (FacilityKey),

    CONSTRAINT UQ_DimFacility_FacilityID
        UNIQUE (FacilityID),

    CONSTRAINT CK_DimFacility_Type
        CHECK (FacilityType IN ('Funded', 'Non-Funded')),

    CONSTRAINT CK_DimFacility_Status
        CHECK (FacilityStatus IN
            ('Active', 'Matured', 'Cancelled', 'Closed')),

    CONSTRAINT CK_DimFacility_Dates
        CHECK (MaturityDate >= StartDate)
);
GO

CREATE TABLE dw.DimRiskRating
(
    RiskRatingKey  INT IDENTITY(1,1) NOT NULL,
    RiskRating     VARCHAR(10)       NOT NULL,
    RiskCategory   VARCHAR(30)       NOT NULL,
    RiskDescription VARCHAR(150)     NULL,
    RiskSortOrder  TINYINT           NOT NULL,

    CONSTRAINT PK_DimRiskRating
        PRIMARY KEY CLUSTERED (RiskRatingKey),

    CONSTRAINT UQ_DimRiskRating_Rating
        UNIQUE (RiskRating),

    CONSTRAINT CK_DimRiskRating_Category
        CHECK (RiskCategory IN
            ('Low', 'Moderate', 'High', 'Very High'))
);
GO