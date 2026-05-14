# Inactive AD User Cleanup

PowerShell-based Active Directory reporting tool for identifying inactive user accounts and exporting the results into CSV reports.

## Overview

A lightweight PowerShell script designed to identify inactive Active Directory user accounts based on last logon activity and export the results into a CSV report for administrative review.

## Features
- Detect inactive AD user accounts
- Export inactive users to CSV
- Simple and easy-to-read script
- Supports single-domain environments
- Lightweight administrative reporting tool

## Requirements
- Windows PowerShell 5.1 or later
- Active Directory PowerShell Module
- Domain-connected machine
- Read access to Active Directory

## Usage

Update the inactive day threshold if needed:

```powershell
$daysInactive = 90
```

Run the script:

```powershell
.\Inactive-AD-User-Cleanup.ps1
```

## Output File

The script generates:

```txt
Inactive_AD_Users_Report.csv
```

## Example CSV Output

| Name | SamAccountName | LastLogonDate |
|---|---|---|
| John Doe | jdoe | 2025-12-15 |
| Sarah Smith | ssmith | 2025-11-28 |
| Mike Johnson | mjohnson | 2025-10-05 |

## Example Use Cases
- AD cleanup reviews
- Security and compliance audits
- Identifying stale user accounts
- Administrative reporting tasks

## Domain Scope

This script is designed for single-domain Active Directory environments.

It targets the domain of the machine/server where the script is executed.

## Notes
- Script was tested in a lab environment and is intended for administrative and reporting purposes
- Review and validate the script before using it in production environments
- CSV output can be opened directly in Microsoft Excel

## Author

Lokesh Yadav  
Windows System Administrator
