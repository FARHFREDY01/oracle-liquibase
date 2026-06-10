--liquibase formatted sql

--changeset admin:7 runOnChange:false
--comment: Tag version 1.0 estable
SELECT 1 FROM dual;
--rollback SELECT 1 FROM dual;
