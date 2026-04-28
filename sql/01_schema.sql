-- =============================================================================
-- FILE: 01_schema.sql
-- PROJECT: GDPR-Compliant HR Data Masking — Oracle PL/SQL
-- DESCRIPTION: Creates HR employee table (simulating Oracle EBS PER_ALL_PEOPLE_F
--              key columns) and GDPR masking audit log table.
-- GDPR BASIS: Art. 25 (Data Protection by Design), Art. 30 (Records of Processing)
-- AUTHOR: Tilottama
-- =============================================================================

-- -----------------------------------------------------------------------------
-- DROP existing objects (safe re-run)
-- -----------------------------------------------------------------------------
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE gdpr_masking_audit_log CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE hr_employees CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE hr_employees_seq';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE gdpr_audit_seq';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

-- -----------------------------------------------------------------------------
-- HR_EMPLOYEES — simulates key PII columns from Oracle EBS PER_ALL_PEOPLE_F
-- Belgian-context fields: NISS (national ID), Belgian IBAN, +32 phone numbers
-- -----------------------------------------------------------------------------
CREATE TABLE hr_employees (
    employee_id         NUMBER(10)      NOT NULL,
    full_name           VARCHAR2(150)   NOT NULL,       -- GDPR: PII - direct identifier
    national_id         VARCHAR2(20),                   -- GDPR: Special category — Belgian NISS
                                                        -- Format: YY.MM.DD-XXX.CC
    date_of_birth       DATE,                           -- GDPR: PII
    email               VARCHAR2(200),                  -- GDPR: PII - direct identifier
    phone               VARCHAR2(30),                   -- GDPR: PII
    address             VARCHAR2(500),                  -- GDPR: PII
    iban                VARCHAR2(34),                   -- GDPR: Financial data — Belgian IBAN
                                                        -- Format: BExx xxxx xxxx xxxx
    department          VARCHAR2(100),                  -- Non-PII — kept as-is
    job_title           VARCHAR2(150),                  -- Non-PII — kept as-is
    hire_date           DATE,                           -- Non-PII — kept as-is
    employment_status   VARCHAR2(20)    DEFAULT 'ACTIVE',
    is_masked           VARCHAR2(1)     DEFAULT 'N',    -- Y = record has been anonymized
    masked_by           VARCHAR2(100),                  -- DB user who ran the masking
    masked_date         DATE,                           -- Timestamp of masking
    CONSTRAINT pk_hr_employees PRIMARY KEY (employee_id),
    CONSTRAINT chk_is_masked CHECK (is_masked IN ('Y','N')),
    CONSTRAINT chk_emp_status CHECK (employment_status IN ('ACTIVE','INACTIVE','TERMINATED'))
);

-- Sequence for employee_id
CREATE SEQUENCE hr_employees_seq
    START WITH 1001
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

COMMENT ON TABLE  hr_employees               IS 'HR employee master — simulates Oracle EBS PER_ALL_PEOPLE_F PII columns. GDPR sensitivity: HIGH.';
COMMENT ON COLUMN hr_employees.national_id   IS 'Belgian NISS (Numéro Identification Sécurité Sociale). Format: YY.MM.DD-XXX.CC. GDPR Art.9 special category.';
COMMENT ON COLUMN hr_employees.iban          IS 'Belgian IBAN bank account. Format: BExx xxxx xxxx xxxx (16 chars). GDPR financial data.';
COMMENT ON COLUMN hr_employees.is_masked     IS 'Y = all PII fields have been anonymized per GDPR Art.25. N = original data present.';

-- -----------------------------------------------------------------------------
-- GDPR_MASKING_AUDIT_LOG — records every masking operation
-- GDPR Basis: Art. 30 (Records of Processing Activities)
-- -----------------------------------------------------------------------------
CREATE TABLE gdpr_masking_audit_log (
    audit_id            NUMBER(10)      NOT NULL,
    operation_type      VARCHAR2(50)    NOT NULL,       -- MASK_SINGLE / MASK_BULK / MASK_SKIPPED
    employee_id         NUMBER(10),                     -- NULL for bulk operations
    records_affected    NUMBER(10)      DEFAULT 0,
    performed_by        VARCHAR2(100)   NOT NULL,       -- DB user (SYS_CONTEXT)
    performed_at        TIMESTAMP       DEFAULT SYSTIMESTAMP NOT NULL,
    gdpr_reason_code    VARCHAR2(50)    NOT NULL,       -- Legal basis code
    gdpr_reason_desc    VARCHAR2(500),                  -- Human-readable reason
    source_environment  VARCHAR2(50),                   -- DEV / UAT / TEST
    session_info        VARCHAR2(200),                  -- OS user + machine
    status              VARCHAR2(20)    DEFAULT 'SUCCESS',
    error_message       VARCHAR2(1000),
    CONSTRAINT pk_gdpr_audit PRIMARY KEY (audit_id),
    CONSTRAINT chk_op_type CHECK (operation_type IN ('MASK_SINGLE','MASK_BULK','MASK_SKIPPED','RESTORE')),
    CONSTRAINT chk_audit_status CHECK (status IN ('SUCCESS','FAILED','PARTIAL'))
);

-- GDPR reason codes used in this project:
-- ART25_DESIGN  : Data protection by design — masking before env refresh
-- ART32_SECURITY: Security of processing — preventing unauthorised access
-- ART5_MINIMISE : Data minimisation — non-prod does not need real PII

CREATE SEQUENCE gdpr_audit_seq
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

COMMENT ON TABLE  gdpr_masking_audit_log                  IS 'Immutable audit trail of all GDPR masking operations. Art.30 record of processing.';
COMMENT ON COLUMN gdpr_masking_audit_log.gdpr_reason_code IS 'Legal basis: ART25_DESIGN | ART32_SECURITY | ART5_MINIMISE';

-- -----------------------------------------------------------------------------
-- Indexes
-- -----------------------------------------------------------------------------
CREATE INDEX idx_hr_emp_masked    ON hr_employees(is_masked);
CREATE INDEX idx_audit_emp_id     ON gdpr_masking_audit_log(employee_id);
CREATE INDEX idx_audit_performed  ON gdpr_masking_audit_log(performed_at);

COMMIT;

PROMPT Schema created: hr_employees + gdpr_masking_audit_log
PROMPT Sequences created: hr_employees_seq + gdpr_audit_seq
