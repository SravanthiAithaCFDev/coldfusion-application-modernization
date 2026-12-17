-- OPTIONAL conceptual SQL Server example; not required for runnable fixture.
-- Run only against a development database you own, via approved tooling.
CREATE TABLE dbo.DemoServiceRequest (
    RequestID INT NOT NULL PRIMARY KEY,
    Title NVARCHAR(120) NOT NULL,
    Status NVARCHAR(20) NOT NULL
);
INSERT INTO dbo.DemoServiceRequest (RequestID, Title, Status)
VALUES (101, N'Bridge inspection', N'Open'),
       (102, N'Permit review', N'Closed'),
       (103, N'Traffic signal', N'Open');
