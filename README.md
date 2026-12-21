# 60 SQL Server Date & Time Functions Practice Questions

A structured collection of **60 beginner-to-intermediate T-SQL practice questions** focused on SQL Server date and time functions. The exercises use a realistic **Hospital Booking and Management System** to explore date extraction, date arithmetic, formatting, conversions, and time-zone handling in practical reporting scenarios.

## Project Overview

This project is designed to strengthen SQL Server skills through hands-on exercises involving patient registrations, doctor joining dates, appointment scheduling, and billing records.

- **Database:** Microsoft SQL Server (`HospitalDB`)
- **Language:** Transact-SQL (T-SQL)
- **Practice questions:** 60 (30 beginner, 30 intermediate)
- **Modules:** 3, with 20 questions each
- **Practice environment:** SQL Server Management Studio (SSMS) or another SQL Server client

The question bank is provided without solutions to encourage independent problem-solving. Completed SQL solutions are maintained in separate `.sql` files and added as the exercises are completed.

## Learning Objectives

- Retrieve current server timestamps, including local server time and high-precision UTC time, and extract individual date components.
- Calculate elapsed time, deadlines, anniversaries, and reporting periods.
- Work with month boundaries, NULL payment dates, and date validation.
- Convert and format dates for reporting and presentation.
- Interpret timestamps across time zones and build date-based analytical reports.

## Practice Modules

| Module                                             | Level                   | Questions | Topics                                                                                                                          |
| -------------------------------------------------- | ----------------------- | --------- | ------------------------------------------------------------------------------------------------------------------------------- |
| **1. Retrieving and Component Functions**          | Beginner / Intermediate | 1–20      | `GETDATE()`, `CURRENT_TIMESTAMP`, `SYSDATETIME()`, `SYSUTCDATETIME()`, `YEAR()`, `MONTH()`, `DAY()`, `DATEPART()`, `DATENAME()` |
| **2. Math and Modification Functions**             | Beginner / Intermediate | 21–40     | `DATEADD()`, `DATEDIFF()`, `EOMONTH()`, `ISDATE()`                                                                              |
| **3. Formatting, Conversions, and Advanced Logic** | Beginner / Intermediate | 41–60     | `CAST()`, `CONVERT()`, `TRY_CONVERT()`, `FORMAT()`, `AT TIME ZONE`                                                              |

Each module contains **10 beginner** and **10 intermediate** exercises. The final question combines multiple techniques into a comprehensive appointment reporting query.

## Database Schema

The `HospitalDB` sample database contains four related tables:

| Table          | Description                              | Key date/time columns                    |
| -------------- | ---------------------------------------- | ---------------------------------------- |
| `Patients`     | Patient details and registration records | `DateOfBirth`, `RegistrationDate`        |
| `Doctors`      | Doctor profiles and employment dates     | `JoiningDate`                            |
| `Appointments` | Patient–doctor appointments and bookings | `AppointmentDateTime`, `BookingDateTime` |
| `Billing`      | Invoices, payments, and payment statuses | `BillDate`, `PaymentDate`                |

**Relationships:**

- `Appointments.PatientID` → `Patients.PatientID`
- `Appointments.DoctorID` → `Doctors.DoctorID`
- `Billing.AppointmentID` → `Appointments.AppointmentID`

The setup script creates the tables with primary and foreign keys and inserts **10 patients, 5 doctors, 10 appointments, and 10 billing records**. Date-only fields use `DATE`, while timestamps use `DATETIME2(0)`. Some billing records have `NULL` payment dates to support missing-value exercises.

## Repository Structure

```text
date-time-functions-60-practice-questions/
├── README.md
├── module-0-hospital-database-setup.sql
├── module-1-retrieving__component-functions-beginner-level.sql
├── module-1-retrieving__component-functions-intermediate-level.sql
├── module-2-math__modification-functions-beginner-level.sql
└── module-2-math__modification-functions-intermediate-level.sql
```

**Planned solution file** (add when you begin Module 3):

```text
module-3-formatting__conversions-advanced-logic.sql
```

## Completed Implementations

The `module-1-retrieving__component-functions-beginner-level.sql` file contains the first ten beginner exercises from Module 1. The `module-1-retrieving__component-functions-intermediate-level.sql` file contains all ten intermediate exercises (Q11–Q20). The `module-2-math__modification-functions-beginner-level.sql` file contains all ten beginner exercises from Module 2 (Q21–Q30). The `module-2-math__modification-functions-intermediate-level.sql` file contains the first four intermediate exercises (Q31–Q34):

| Question | Objective                                                                                                                        | Implementation                                                                                                                                                                                                                                                                                 |
| -------- | -------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Q1**   | Retrieve the current server date and time.                                                                                       | Uses `CURRENT_TIMESTAMP` with the `CurrentDateTime` alias.                                                                                                                                                                                                                                     |
| **Q2**   | Retrieve current timestamps with higher precision for auditing.                                                                  | Uses `SYSDATETIME()` for the server's high-precision local timestamp and `SYSUTCDATETIME()` for the high-precision UTC timestamp.                                                                                                                                                              |
| **Q3**   | Retrieve each patient's year of birth.                                                                                           | Uses `YEAR()` and `DATEPART(year, ...)` to extract the birth year alongside each patient's ID and name.                                                                                                                                                                                        |
| **Q4**   | Retrieve each patient's numerical birth month.                                                                                   | Uses `CONCAT()` to display the patient's full name, then compares `MONTH()` with `DATEPART(month, ...)` to extract the birth month.                                                                                                                                                            |
| **Q5**   | Retrieve the day of the month on which each patient was born.                                                                    | Uses `CONCAT()` to display the patient's full name, then compares `DAY()` with `DATEPART(day, ...)` to extract the birth day.                                                                                                                                                                  |
| **Q6**   | Retrieve each appointment's ID, patient ID, and appointment year.                                                                | Uses `YEAR()` and `DATEPART(year, ...)` to extract the appointment year alongside the appointment and patient IDs.                                                                                                                                                                             |
| **Q7**   | Retrieve each appointment's ID and date, with year, month, and day in separate columns.                                          | Uses `YEAR()`, `MONTH()`, and `DAY()` to extract the three date components from `AppointmentDateTime`.                                                                                                                                                                                         |
| **Q8**   | Retrieve each appointment's ID and date, with its calendar quarter labelled Q1–Q4.                                               | Uses `DATEPART(QUARTER, ...)` to identify the quarter and `CONCAT()` to prefix the result with `Q`.                                                                                                                                                                                            |
| **Q9**   | Retrieve each patient's name, date of birth, and full birth month name.                                                          | Uses `CONCAT()` to display the patient's full name and `DATENAME(MONTH, ...)` to return the month name.                                                                                                                                                                                        |
| **Q10**  | Retrieve each appointment's ID, timestamp, and weekday name.                                                                     | Uses `DATENAME(WEEKDAY, ...)` to return the full weekday name for each appointment.                                                                                                                                                                                                            |
| **Q11**  | Retrieve each appointment's ID, timestamp, and hour in 24-hour format.                                                           | Uses `DATEPART(HOUR, ...)` to return the numeric hour (0–23) and `DATENAME(HOUR, ...)` to return the hour as text.                                                                                                                                                                             |
| **Q12**  | Retrieve each appointment's ID and separate hour, minute, and second components.                                                 | Uses `DATEPART(HOUR, ...)`, `DATEPART(MINUTE, ...)`, and `DATEPART(SECOND, ...)` to extract the time components as integers.                                                                                                                                                                   |
| **Q13**  | Retrieve each appointment's ID, timestamp, and time-of-day category (Morning, Afternoon, or Evening).                            | Uses `CASE` with `DATEPART(HOUR, ...)` to classify appointments before 12 PM, from 12 PM to 5:59 PM, and from 6 PM onwards.                                                                                                                                                                    |
| **Q14**  | Retrieve each appointment's ID, timestamp, and numerical day of the year (1–366).                                                | Uses `DATEPART(DAYOFYEAR, ...)` to return the appointment's position within the calendar year.                                                                                                                                                                                                 |
| **Q15**  | Retrieve appointments scheduled on Saturdays and Sundays, including their weekday names.                                         | Uses `DATENAME(WEEKDAY, ...)` to filter by weekday names and `DATEPART(WEEKDAY, ...)` with `@@DATEFIRST` checked to filter by numeric weekday values; the numeric mapping depends on the session setting.                                                                                      |
| **Q16**  | Retrieve each patient's ID, name, date of birth, and calendar birth quarter.                                                     | Uses `CONCAT()` to display the patient's full name and combines `DATEPART(QUARTER, ...)` with `CONCAT()` to label the birth quarter Q1–Q4.                                                                                                                                                     |
| **Q17**  | Retrieve each appointment's ID and timestamp, separate year and month components, and a combined year-month reporting value.     | Uses `DATEPART(YEAR, ...)` and `DATEPART(MONTH, ...)` for the separate components, and `FORMAT(..., 'yyyyMM')` to produce the combined year-month string (e.g., `202501`).                                                                                                                     |
| **Q18**  | Retrieve the number of patient registrations for each weekday.                                                                   | Uses `DATENAME(WEEKDAY, ...)` to display weekday names, `COUNT(PatientID)` to count registrations, groups by `DATENAME(WEEKDAY, ...)` and `DATEPART(WEEKDAY, ...)`, and orders by the numeric weekday value.                                                                                   |
| **Q19**  | Retrieve doctors who joined between July and December, including their IDs, names, and joining dates.                            | Provides two alternative filters: `DATEPART(MONTH, ...) BETWEEN 7 AND 12` and `DATENAME(MONTH, ...) IN (...)` for July–December. Both queries return `DoctorID`, `DoctorName`, and `JoiningDate`.                                                                                              |
| **Q20**  | Report the number of appointments for each calendar year and quarter.                                                            | Uses `DATEPART(YEAR, ...)` and `DATEPART(QUARTER, ...)` to group appointments by year-quarter, `CONCAT()` to label quarters Q1–Q4, `COUNT(*)` to count appointments, and `ORDER BY` to sort chronologically.                                                                                   |
| **Q21**  | Retrieve each patient's ID, name, date of birth, and current age in completed years.                                             | Uses `DATEDIFF(YEAR, ...)` to calculate the year difference, `DATEADD(YEAR, ...)` to determine the birthday in the current year, `GETDATE()` for the current date/time, `CAST(... AS DATE)` to compare dates, and `CASE` to subtract one if the birthday has not yet occurred.                 |
| **Q22**  | Retrieve each patient's ID, name, registration date, and the number of days elapsed since registration.                          | Uses `DATEDIFF(DAY, ...)` with `GETDATE()` to calculate the number of calendar-day boundaries crossed since each patient's `RegistrationDate`.                                                                                                                                                 |
| **Q23**  | Retrieve each appointment's ID, appointment date, and the number of days remaining until each appointment.                       | Uses `DATEDIFF(DAY, ...)` to calculate the difference between the current date and appointment date, with `CAST(... AS DATE)` removing the time portions from both values.                                                                                                                     |
| **Q24**  | Retrieve each doctor's ID, name, joining date, and completed years of service.                                                   | Uses `DATEDIFF(YEAR, ...)` to calculate the year difference and `GETDATE()`, `MONTH()`, and `DAY()` with `CASE` to subtract one when the doctor's work anniversary has not yet occurred this year.                                                                                             |
| **Q25**  | Retrieve each appointment's ID, original appointment timestamp, and the timestamp 30 days later.                                 | Uses `DATEADD(DAY, 30, AppointmentDateTime)` to add 30 days to each appointment timestamp, preserving its time component.                                                                                                                                                                      |
| **Q26**  | Retrieve each bill's ID, bill date, and calculated payment deadline 15 days after the bill date.                                 | Uses `DATEADD(DAY, 15, BillDate)` to add the hospital's 15-day payment period to each bill date and return the result as `PaymentDeadline`.                                                                                                                                                    |
| **Q27**  | Retrieve each bill's ID, bill date, and the last calendar day of the billing month.                                              | Uses `EOMONTH(BillDate)` to return the last calendar date of the month in which each bill was generated, aliased as `LastDayOfBillingMonth`.                                                                                                                                                   |
| **Q28**  | Retrieve each patient's ID, name, registration date, and the number of months elapsed since registration.                        | Uses `DATEDIFF(MONTH, RegistrationDate, GETDATE())` to calculate the number of month boundaries crossed since each patient's registration date, returning the result as `MonthsSinceRegistration`.                                                                                             |
| **Q29**  | Validate supplied date values and display whether SQL Server recognises each value as a valid date.                              | Uses `ISDATE()` on values supplied through a `VALUES` table constructor to return a validity indicator (`1` or `0`). The constructor also includes a `TRY_CONVERT(DATE, ..., 103)` result cast to `VARCHAR`; ambiguous date strings can depend on session language and `DATEFORMAT` settings.  |
| **Q30**  | Retrieve each appointment's ID, original timestamp, and the timestamp exactly one year earlier.                                  | Uses `DATEADD(YEAR, -1, AppointmentDateTime)` to subtract one year from each appointment timestamp, returning the result as `OneYearEarlierDate`.                                                                                                                                              |
| **Q31**  | Calculate each patient's age in completed years, accounting for birthdays that have not yet occurred this year.                  | Uses `DATEDIFF(YEAR, DateOfBirth, GETDATE())` to calculate the calendar-year difference, then uses `MONTH()`, `DAY()`, and `CASE` to subtract one when the patient's birthday is still upcoming. Returns the result as `ExactAge` alongside the patient's ID, name, gender, and date of birth. |
| **Q32**  | Retrieve each appointment's ID, booking timestamp, and elapsed time since booking in separate days, hours, minutes, and seconds. | Captures the current timestamp once in a `DATETIME2` variable using `SYSDATETIME()`. Uses `DATEDIFF_BIG(SECOND, ...)` to calculate elapsed seconds, integer division (`/`) to derive days, hours, and minutes, and the modulo operator (`%`) to obtain the remaining time components.          |
| **Q33**  | Retrieve each appointment's ID, booking timestamp, appointment timestamp, and waiting period in days.                            | Uses `DATEDIFF(DAY, BookingDateTime, AppointmentDateTime)` to calculate the number of calendar-day boundaries crossed between booking and appointment timestamps, returning the result as `WaitingPeriod`.                                                                                     |
| **Q34**  | Identify unpaid and pending bills whose 15-day payment deadline has passed, showing the bill details and number of overdue days. | Uses `DATEADD(DAY, 15, BillDate)` to calculate `PaymentDeadline`, filters for `Unpaid` and `Pending` bills with `PaymentStatus IN (...)`, and uses `DATEDIFF(DAY, ...)` with `GETDATE()` to calculate `OverdueDays`.                                                                           |

**Progress:** Module 1 Questions 1–10 (Beginner) and Questions 11–20 (Intermediate) have been implemented. All ten Module 2 Beginner Questions (Q21–Q30) and the first four Module 2 Intermediate Questions (Q31–Q34) have been completed. Module 2 Intermediate Questions 35–40 and Module 3 remain to be completed.

## Getting Started

1. Open **SQL Server Management Studio (SSMS)** and connect to a SQL Server instance.
2. Open `module-0-hospital-database-setup.sql` and execute it to create `HospitalDB`, its four tables, and the sample records. Run the setup script **once** on a fresh database.
3. Confirm the sample data is available:

   ```sql
   USE HospitalDB;
   GO

   SELECT * FROM Patients;
   SELECT * FROM Doctors;
   SELECT * FROM Appointments;
   SELECT * FROM Billing;
   ```

4. Work through the practice questions in numerical order, using the question descriptions in the SQL files as your guide.
5. Write and execute your solutions in the corresponding `.sql` files. Module 1 Q1–Q10 are in `module-1-retrieving__component-functions-beginner-level.sql`, Q11–Q20 are in `module-1-retrieving__component-functions-intermediate-level.sql`, Module 2 Q21–Q30 are in `module-2-math__modification-functions-beginner-level.sql`, and Q31–Q34 are in `module-2-math__modification-functions-intermediate-level.sql`.

> **Note:** `CURRENT_TIMESTAMP` returns the current SQL Server system date and time. `SYSDATETIME()` returns a higher-precision local timestamp, while `SYSUTCDATETIME()` returns a higher-precision UTC timestamp. Questions using current-time functions produce results relative to the SQL Server system clock. Date parsing, weekday names, and `ISDATE()` results may depend on session language and date-format settings. Time-zone questions state assumptions about the source timestamps.

## Progress Tracker

- [ ] **Module 1:** Retrieving and Component Functions (Q1–Q20; Q1–Q10 beginner and Q11–Q20 intermediate implemented)
- [ ] **Module 2:** Math and Modification Functions (Q21–Q40; Q21–Q30 beginner and Q31–Q34 intermediate implemented)
- [ ] **Module 3:** Formatting, Conversions, and Advanced Logic (Q41–Q60)

**Current status:** Database schema and sample data prepared in `module-0-hospital-database-setup.sql`; Module 1 beginner Questions 1–10 implemented in `module-1-retrieving__component-functions-beginner-level.sql`, and intermediate Questions 11–20 implemented in `module-1-retrieving__component-functions-intermediate-level.sql`. All Module 2 beginner Questions 21–30 are implemented in `module-2-math__modification-functions-beginner-level.sql`, and intermediate Questions 31–34 are implemented in `module-2-math__modification-functions-intermediate-level.sql`. Remaining SQL solutions will be added progressively.

## Project Purpose

This repository documents hands-on T-SQL learning through realistic, date-driven hospital operations. It is intended to build confidence in writing SQL queries for data analysis, operational reporting, and business scenarios.
