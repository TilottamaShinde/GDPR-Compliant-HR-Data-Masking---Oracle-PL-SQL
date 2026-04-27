# GDPR-Compliant HR Data Masking — MySQL 8.0


Project Overview
A production-grade MySQL stored procedure solution that anonymizes employee Personally Identifiable Information (PII) in HR tables, in full compliance with the EU General Data Protection Regulation (GDPR — Regulation 2016/679).
Built to simulate a real-world use case in Belgian/EU enterprise environments: protecting employee data in non-production environments (development, testing, UAT) while maintaining referential integrity and data realism.

Business Context
Belgian companies running HR databases face a critical GDPR obligation: personal data must not be accessible in non-production systems without anonymization. This includes:

Employee names and national identity numbers (NISS / Rijksregisternummer)
Belgian IBAN bank account numbers
Contact details (email, phone, address)
Date of birth

Violating this obligation can result in fines up to €20 million or 4% of global annual turnover under GDPR Article 83.

GDPR Articles Addressed
ArticleRequirementHow This Project Addresses ItArt. 5(1)(c)Data minimisationMasks fields not needed in non-prodArt. 25Data protection by designMasking applied at DB layerArt. 30Records of processingFull audit log of every masking actionArt. 32Security of processingIrreversible maskingArt. 83PenaltiesFramework prevents accidental PII exposure

## Project Structure

gdpr-hr-masking-mysql/

├── README.md

└── sql/

    ├── 01_schema.sql              -- HR table + audit log table
    
    ├── 02_sample_data.sql         -- 20 realistic Belgian employee records
    
    ├── 03_functions_masking.sql   -- Individual masking functions
    
    ├── 04_procedures_masking.sql  -- mask_employee, mask_all, get_summary
    
    └── 05_test_masking.sql        -- Verification and test queries

Execution Order
bashmysql -u root -p gdpr_demo < sql/01_schema.sql
mysql -u root -p gdpr_demo < sql/02_sample_data.sql
mysql -u root -p gdpr_demo < sql/03_functions_masking.sql
mysql -u root -p gdpr_demo < sql/04_procedures_masking.sql
mysql -u root -p gdpr_demo < sql/05_test_masking.sql
Or run sequentially in MySQL Workbench / DBeaver.

What Gets Masked
FieldOriginal ExampleMasked ExampleMethodfull_nameJan JanssenEMP_01001_ANONStatic prefix + IDnational_id (NISS)85.04.12-123.45XX.XX.XX-XXX.XXDigit replacementemailjan.janssen@acme.beemp_1001_anon@masked.invalidLocal part replacedphone+32 478 12 34 56+32 XXX XX XX XXPartial redactiondate_of_birth1985-04-121985-01-01Day/month zeroedaddressGrote Markt 1, BrusselANONYMIZED ADDRESSFull redactionibanBE68 5390 0754 7034BEXX XXXX XXXX XXXXCountry code kept

Tools & Environment

MySQL 8.0+ (uses REGEXP_REPLACE — available from 8.0)
MySQL Workbench, DBeaver, or TablePlus
No external dependencies — pure SQL + stored procedures

How to Run Locally (Free)

Install MySQL Community Server 8.0 — free
Create a schema: CREATE DATABASE gdpr_demo;
Run scripts in order
Use MySQL Workbench or DBeaver to inspect results


Author
Tilottama — Oracle Techno-Functional Developer | Data Analytics
