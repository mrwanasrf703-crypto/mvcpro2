create database requests
use requests
go

CREATE TABLE info
(
    Id INT IDENTITY(1,1)  PRIMARY KEY,

    FullName NVARCHAR(100) NOT NULL,

    Address NVARCHAR(200) NOT NULL,

    Age INT NOT NULL,

    Job NVARCHAR(100) NOT NULL,

    PhoneNumber VARCHAR(20) NOT NULL,

    LandlineNumber VARCHAR(20) NULL,

    ProblemType NVARCHAR(100) NOT NULL,

    ComplaintDetails NVARCHAR(MAX) NOT NULL,

    ComplaintDate DATETIME DEFAULT GETDATE()
);

select * from info