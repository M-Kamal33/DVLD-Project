# DVLD
# Driving & Vehicle License Department (DVLD)

## Overview

DVLD is a comprehensive desktop management system developed to automate and manage the operations of a Driving & Vehicle License Department.

The system provides an integrated solution for managing people, driving license applications, local and international licenses, tests, and other licensing-related operations through an organized and user-friendly interface.

## Technologies Used

- **Programming Language:** C#
- **Framework:** .NET Framework
- **UI Technology:** Windows Forms
- **Database:** Microsoft SQL Server
- **Data Access:** ADO.NET
- **Architecture:** Three-Tier Architecture

## Architecture

The application follows a Three-Tier Architecture to ensure separation of concerns, maintainability, and code reusability.

- **Presentation Layer:** Handles the user interface and user interactions using Windows Forms.
- **Business Logic Layer:** Contains business rules, validation, and application workflows.
- **Data Access Layer:** Handles database operations and communication with SQL Server using ADO.NET.

## Key Features

- People Management (Add, Update, Delete, and Find).
- Driver Management.
- Driving License Applications Management.
- Local and International Driving Licenses.
- License Renewal and Replacement.
- Driving Tests Management.
- Application Status Tracking.
- User and Login Management.
- Country and Personal Information Management.

## Getting Started

1. Open `Database/DVLD.sql` in SQL Server Management Studio and execute it (exported from SQL Server 2022). It creates the database with sample data.
2. Test login: username `Msaqer77`, password `12345`.
3. Set your connection string in `DVLD_DataAccess/clsDataAccessSettings.cs`.
4. Open `DVLD/DVLD.sln` in Visual Studio, then build and run.

## Web API

`DVLD.Api` is an ASP.NET Core (.NET 10) Web API built on the same business and data access code as the desktop app.

1. Create the database with `Database/DVLD.sql`. If you already have a `DVLD` database, run `Database/upgrade_missing_objects.sql` instead.
2. From the repository root, store your connection string outside the code:
   `dotnet user-secrets set "ConnectionStrings:DVLD" "Server=.;Database=DVLD;Integrated Security=True;" --project DVLD.Api`
3. Run `dotnet run --project DVLD.Api` and open `http://localhost:5080/swagger`.
4. Sign in with `POST /api/auth/login` before calling other endpoints.

The API covers people, users, license applications, tests, and license issue, renewal, replacement, detention, release and international licenses. It is meant for local use; passwords are still stored as plain text, so do not expose it to the internet.

## Project Goals

- Apply Object-Oriented Programming (OOP) principles.
- Implement Three-Tier Architecture.
- Practice database design and SQL Server integration.
- Build maintainable and reusable code.
- Develop a real-world desktop management application.

## Project Status

Completed – Desktop Application.

---

**Developed by Mohammed Al Shaqaa**

C# | .NET Framework | Windows Forms | ADO.NET | SQL Server
