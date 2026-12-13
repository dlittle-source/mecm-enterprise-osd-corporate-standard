# Microsoft Configuration Manager — Enterprise Windows 11 OSD

## Golden Image Build #02 — Corporate Standard

**Project Status:** Successfully Completed  
**Completion Date:** December 13, 2026  
**Engineer:** Demarko Little  
**Environment:** Enterprise Simulation Lab

## Project Overview

Designed, implemented, and validated an enterprise-style Windows 11 25H2 operating system deployment solution using Microsoft Configuration Manager (MECM), Active Directory Domain Services, Group Policy, and PowerShell.

The objective was to develop a repeatable, automated corporate workstation deployment that minimizes manual configuration and delivers a standardized end-user experience.

## Technologies Used

- Microsoft Configuration Manager (MECM/SCCM)
- Windows Server 2025
- Windows 11 Pro 25H2
- Active Directory Domain Services
- Group Policy Management
- Windows PowerShell
- Microsoft Hyper-V
- PXE Boot
- CMTrace

## Infrastructure

| System | Responsibility |
|---|---|
| WIN-DC01 | Active Directory, DNS, and Group Policy |
| WIN-CM01 | MECM Primary Site and Distribution Point |
| WIN-OSD02 | Windows 11 OSD validation workstation |
| corp.example.com | Active Directory lab domain |

## Engineering Implementation

### 1. Operating System Deployment

- Reused an existing validated OSD Task Sequence.
- Created Golden Image Build #02 - Corporate Standard.
- Configured automated Windows 11 deployment.
- Configured Configuration Manager client installation.
- Configured corporate application deployment.
- Implemented a controlled pilot deployment using PXE.

### 2. Automated Corporate Branding

- Created a corporate wallpaper package.
- Prepared a PowerShell installation script.
- Distributed package content to the MECM Distribution Point.
- Integrated PowerShell execution into the OSD Task Sequence.
- Automated local corporate wallpaper distribution.
- Separated corporate branding from the base operating system image to simplify future maintenance.

### 3. Active Directory Integration

- Configured automated domain join.
- Configured the Task Sequence to target the Pilot OU.
- Delegated computer object permissions to the OSD service account.
- Implemented least-privilege administration.
- Prepared the existing workstation computer account for redeployment.

### 4. Group Policy Configuration

Implemented and validated the following Group Policy Objects:

- GPO-Workstation-UserExperience-Pilot
- GPO-Workstation-CorporateBranding-Pilot

Configured Group Policy Loopback Processing in Merge Mode to deliver workstation-specific user settings.

The configuration provided corporate wallpaper enforcement and a streamlined first-sign-in experience.

### 5. Controlled Pilot Deployment

| Setting | Configuration |
|---|---|
| Task Sequence | Golden Image Build #02 - Corporate Standard |
| Device Collection | Corporate - OSD Pilot |
| Deployment Purpose | Available |
| Test Workstation | WIN-OSD02 |
| Destination OU | Workstations / Pilot |

## Deployment Architecture

```mermaid
flowchart TD
    A[Microsoft Configuration Manager] --> B[OSD Task Sequence]
    B --> C[PXE Deployment]
    D[Distribution Point] --> C
    C --> E[Windows 11 Workstation]
    B --> F[PowerShell Corporate Branding]
    F --> E
    E --> G[Active Directory Domain Join]
    G --> H[Pilot OU]
    H --> I[Group Policy Processing]
    I --> J[Corporate Standard Workstation]
```

## Deployment Validation

| Validation | Result |
|---|---|
| Windows 11 deployment | Passed |
| MECM client installation and registration | Passed |
| Task Sequence execution | Passed |
| Active Directory domain join | Passed |
| Pilot OU placement | Passed |
| Automated corporate wallpaper distribution | Passed |
| Corporate Branding GPO | Passed |
| User Experience GPO | Passed |
| Group Policy Loopback Processing | Passed |
| Installed application presence | Confirmed |
| Standard domain user authentication | Passed |
| First-sign-in experience | Passed |
| MECM deployment monitoring | Passed |

## Deployment Monitoring

Deployment success was verified through the MECM Monitoring workspace.

- Deployment ID: COR20004
- Message ID: 11171
- Deployment Status: Success

Task Sequence logs were reviewed using CMTrace.

Log location:

`C:\Windows\CCM\Logs\smsts.log`

## Standard User Acceptance Testing

A standard domain user account was used to validate the newly deployed workstation.

The following results were confirmed:

- Successful domain authentication.
- Corporate wallpaper displayed automatically.
- No unnecessary first-sign-in configuration prompts.
- Both pilot Group Policy Objects successfully applied.
- User policy validation completed without administrative elevation.

Validation commands:

```powershell
whoami
gpresult /r /scope user
```

## Security and Engineering Best Practices

- Least-privilege Active Directory delegation.
- Dedicated OSD service account.
- Controlled pilot device collection.
- Available deployment rather than mandatory reimaging.
- Separation of corporate branding from the base image.
- Deployment monitoring and log validation.
- Standard user acceptance testing.

## Project Outcome

Successfully delivered a repeatable enterprise-style Windows 11 deployment integrating operating system deployment, endpoint management, identity services, automated corporate branding, and Group Policy.

The project demonstrates practical Microsoft infrastructure engineering and endpoint deployment capabilities applicable to enterprise and government environments.

## Project Evidence

Deployment screenshots and technical implementation evidence will be maintained in the screenshots directory.

## Author

**Demarko Little**

Microsoft Systems Engineer

Windows Infrastructure | Active Directory | MECM/SCCM | Hybrid Identity | Enterprise Endpoint Management

## Disclaimer

This project was implemented in a personal enterprise simulation lab for professional development and technical demonstration. No production government or customer systems were used.

