-- Run once on an existing DVLD database that was created before the retake test fix.
USE [DVLD];
GO
IF COL_LENGTH('dbo.TestAppointments', 'RetakeTestApplicationID') IS NULL
    ALTER TABLE dbo.TestAppointments ADD RetakeTestApplicationID int NULL;
GO
IF NOT EXISTS (SELECT 1 FROM dbo.ApplicationTypes WHERE ApplicationTypeID = 7)
BEGIN
    SET IDENTITY_INSERT dbo.ApplicationTypes ON;
    INSERT dbo.ApplicationTypes (ApplicationTypeID, ApplicationTypeTitle, ApplicationFees)
    VALUES (7, N'Retake Test', 5);
    SET IDENTITY_INSERT dbo.ApplicationTypes OFF;
END
GO
