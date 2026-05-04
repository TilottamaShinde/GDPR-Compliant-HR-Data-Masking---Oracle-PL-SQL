-- =============================================================================
-- FILE: 02_sample_data.sql
-- PROJECT: GDPR-Compliant HR Data Masking — MySQL 8.0
-- DESCRIPTION: 20 realistic Belgian employee records with authentic PII formats.
-- NOTE: All data is entirely fictional.
-- =============================================================================

USE gdpr_demo;

INSERT INTO hr_employees (full_name, national_id, date_of_birth, email, phone, address, iban, department, job_title, hire_date, employment_status) VALUES
('Jan Janssen',       '85.04.12-123.45', '1985-04-12', 'jan.janssen@acmebe.com',       '+32 478 12 34 56', 'Grote Markt 14, 1000 Brussel',              'BE68 5390 0754 7034', 'Finance',        'Senior Accountant',           '2015-03-01', 'ACTIVE'),
('Marie Dubois',      '90.11.23-456.78', '1990-11-23', 'marie.dubois@acmebe.com',       '+32 493 23 45 67', 'Rue de la Loi 56, 1040 Etterbeek',          'BE43 0689 9999 0000', 'Human Resources','HR Business Partner',         '2018-06-15', 'ACTIVE'),
('Pieter Van den Berg','78.07.30-789.12','1978-07-30', 'p.vandenberg@acmebe.com',        '+32 475 34 56 78', 'Meir 22, 2000 Antwerpen',                   'BE32 1430 9799 3241', 'Supply Chain',   'Logistics Manager',           '2010-01-10', 'ACTIVE'),
('Sophie Lecomte',    '95.02.14-234.56', '1995-02-14', 'sophie.lecomte@acmebe.com',     '+32 468 45 67 89', 'Place Saint-Lambert 3, 4000 Liège',         'BE71 3630 6580 6934', 'IT',             'Oracle Developer',            '2021-09-01', 'ACTIVE'),
('Tom Vermeersch',    '82.09.05-345.67', '1982-09-05', 'tom.vermeersch@acmebe.com',     '+32 472 56 78 90', 'Vrijdagmarkt 8, 9000 Gent',                 'BE56 3101 5551 6743', 'Operations',     'Operations Director',         '2008-04-20', 'ACTIVE'),
('Nathalie Willems',  '88.06.19-456.89', '1988-06-19', 'n.willems@acmebe.com',          '+32 489 67 89 01', 'Naamsestraat 45, 3000 Leuven',              'BE45 0012 0055 0609', 'Finance',        'Financial Controller',        '2014-11-03', 'ACTIVE'),
('Luca Rossi',        '91.03.28-567.90', '1991-03-28', 'luca.rossi@acmebe.com',         '+32 497 78 90 12', 'Steenweg op Brussel 12, 2800 Mechelen',     'BE83 1925 0012 4890', 'IT',             'ERP Integration Specialist',  '2020-02-17', 'ACTIVE'),
('Fatima El Idrissi', '93.08.11-678.01', '1993-08-11', 'f.elidrissi@acmebe.com',        '+32 471 89 01 23', 'Antwerpsesteenweg 87, 1000 Brussel',        'BE02 3630 0677 9890', 'Procurement',    'Buyer',                       '2019-05-06', 'ACTIVE'),
('Dirk Claes',        '75.12.01-789.23', '1975-12-01', 'dirk.claes@acmebe.com',         '+32 496 90 12 34', 'Bondgenotenlaan 5, 3000 Leuven',            'BE23 5230 8066 8969', 'IT',             'IT Manager',                  '2005-08-01', 'ACTIVE'),
('Amelie Fontaine',   '87.05.22-890.34', '1987-05-22', 'amelie.fontaine@acmebe.com',    '+32 470 01 23 45', 'Avenue Louise 120, 1050 Ixelles',           'BE68 5390 0754 9999', 'Legal',          'GDPR Data Protection Officer','2018-01-15', 'ACTIVE'),
('Kevin De Smedt',    '96.10.07-901.45', '1996-10-07', 'kevin.desmedt@acmebe.com',      '+32 476 12 23 34', 'Oude Markt 7, 3000 Leuven',                 'BE56 3100 0012 3456', 'Supply Chain',   'WMS Analyst',                 '2022-03-14', 'ACTIVE'),
('Ingrid Bergström',  '83.01.15-012.56', '1983-01-15', 'ingrid.bergstrom@acmebe.com',   '+32 491 23 34 45', 'Mechelsesteenweg 200, 2018 Antwerpen',      'BE43 0012 0098 7654', 'HR',             'Payroll Specialist',          '2016-07-01', 'ACTIVE'),
('Abdoulaye Diallo',  '89.04.30-123.67', '1989-04-30', 'a.diallo@acmebe.com',           '+32 484 34 45 56', 'Rue Neuve 44, 1000 Brussel',                'BE71 3630 0111 2233', 'IT',             'Database Administrator',      '2017-10-09', 'ACTIVE'),
('Els Van Acker',     '80.08.25-234.78', '1980-08-25', 'els.vanacker@acmebe.com',       '+32 478 45 56 67', 'Graanmarkt 1, 9000 Gent',                   'BE83 3630 9988 7766', 'Finance',        'AP/AR Accountant',            '2011-02-28', 'ACTIVE'),
('Thomas Hermans',    '94.07.16-345.89', '1994-07-16', 'thomas.hermans@acmebe.com',     '+32 495 56 67 78', 'Stationsplein 3, 2800 Mechelen',            'BE02 5310 1234 5678', 'Procurement',    'Procurement Analyst',         '2023-01-02', 'ACTIVE'),
('Cécile Renard',     '86.11.09-456.90', '1986-11-09', 'cecile.renard@acmebe.com',      '+32 473 67 78 89', 'Rue du Fossé aux Loups 28, 1000 Brussel',   'BE56 1320 0987 6543', 'Legal',          'Compliance Officer',          '2013-09-23', 'ACTIVE'),
('Wouter Baert',      '77.02.03-567.01', '1977-02-03', 'wouter.baert@acmebe.com',       '+32 499 78 89 90', 'Korenmarkt 9, 9000 Gent',                   'BE45 0689 3344 5566', 'Operations',     'Warehouse Manager',           '2003-06-01', 'ACTIVE'),
('Laura Peeters',     '92.06.20-678.12', '1992-06-20', 'laura.peeters@acmebe.com',      '+32 474 89 90 01', 'Abdijstraat 5, 2000 Antwerpen',             'BE23 0012 8877 6655', 'HR',             'Talent Acquisition Specialist','2020-11-16', 'ACTIVE'),
('Bart Maes',         '84.10.28-789.23', '1984-10-28', 'bart.maes@acmebe.com',          '+32 492 90 01 12', 'Sint-Jacobsmarkt 13, 2000 Antwerpen',       'BE68 5390 5544 3322', 'IT',             'SAP Functional Consultant',   '2012-04-02', 'ACTIVE'),
('Nina Goossens',     '98.03.31-890.34', '1998-03-31', 'nina.goossens@acmebe.com',      '+32 487 01 12 23', 'Bondgenotenlaan 88, 3000 Leuven',           'BE83 1925 7766 8899', 'Finance',        'Junior Accountant',           '2023-09-01', 'ACTIVE');

SELECT CONCAT('Inserted: ', COUNT(*), ' employee records') AS status FROM hr_employees;
