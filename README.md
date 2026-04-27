# GDPR-Compliant-HR-Data-Masking---Oracle-PL-SQL

Project Overview
A production-grade PL/SQL solution that anonymizes employee Personally Identifiable Information (PII) stored in Oracle HR tables, in full compliance with the EU General Data Protection Regulation (GDPR — Regulation 2016/679).
Built to simulate a real-world use case in Belgian/EU enterprise environments: protecting employee data in non-production environments (development, testing, UAT) while maintaining referential integrity and data realism.

Business Context
Belgian companies running Oracle EBS HR modules face a critical GDPR obligation: personal data must not be accessible in non-production systems without anonymization. This includes:

Employee names and national identity numbers (NISS / Rijksregisternummer)
Belgian IBAN bank account numbers
Contact details (email, phone, address)
Date of birth

Violating this obligation can result in fines up to €20 million or 4% of global annual turnover under GDPR Article 83.
This project demonstrates a reusable masking framework that any Oracle DBA or techno-functional consultant can deploy before a data refresh into lower environments.

GDPR Articles Addressed
ArticleRequirementHow This Project Addresses ItArt. 5(1)(c)Data minimisationMasks fields not needed in non-prodArt. 25Data protection by designMasking applied at DB layer, not app layerArt. 30Records of processingFull audit log of every masking actionArt. 32Security of processingIrreversible masking using deterministic algorithmsArt. 83PenaltiesFramework prevents accidental PII exposure

Project Structure
gdpr-hr-masking-oracle/
├── README.md
└── sql/
    ├── 01_schema.sql               -- HR employee table + audit log table
    ├── 02_sample_data.sql          -- 20 realistic Belgian employee records
    ├── 03_pkg_gdpr_masking_spec.sql -- Package specification (public API)
    ├── 04_pkg_gdpr_masking_body.sql -- Package body (masking logic)
    └── 05_test_masking.sql         -- Verification and test script

Execution Order
Run scripts in sequence on any Oracle 12c+ (or Oracle XE 21c) instance:
sql@sql/01_schema.sql
@sql/02_sample_data.sql
@sql/03_pkg_gdpr_masking_spec.sql
@sql/04_pkg_gdpr_masking_body.sql
@sql/05_test_masking.sql

What Gets Masked
FieldOriginal ExampleMasked ExampleMethodfull_nameJan JanssenEMP_00001_ANONStatic prefix + IDnational_id (NISS)85.04.12-123.45XX.XX.XX-XXX.XXFull redactionemailjan.janssen@acme.beemp_1_anon@masked.invalidLocal part replacedphone+32 478 12 34 56+32 XXX XX XX XXPartial redactiondate_of_birth1985-04-121985-01-01Day/month zeroedaddressGrote Markt 1, BrusselANONYMIZED ADDRESSFull redactionibanBE68 5390 0754 7034BEXX XXXX XXXX XXXXFull redaction

Key Features

Idempotent: Running masking twice on the same record is safe — already-masked records are skipped
Selective masking: Mask a single employee or all employees in bulk
Full audit trail: Every masking action logged with timestamp, user, and reason
GDPR reason codes: Audit log records legal basis for each masking operation
Belgian data awareness: NISS format, Belgian IBAN (BE prefix), +32 phone numbers


Tools & Environment

Oracle Database 12c / 19c / 21c XE (free)
Oracle SQL Developer or SQLcl for execution
No external dependencies — pure PL/SQL


How to Run Locally (Free)

Download Oracle Database 21c XE — free
Connect as SYSTEM or create a dedicated schema
Run scripts in order as shown above
Use SQL Developer to inspect results


Author
Tilottama — Oracle Techno-Functional Developer | Data Analytics

Built as a portfolio demonstration of Oracle PL/SQL expertise applied to EU GDPR compliance in Belgian enterprise environments.
