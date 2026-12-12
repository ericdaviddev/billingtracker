CREATE ROLE billing_app LOGIN;

GRANT CONNECT ON DATABASE billingtracker to billing_app;

GRANT USAGE ON SCHEMA billing to billing_app;

GRANT SELECT, INSERT, UPDATE
ON ALL TABLES IN SCHEMA billing
TO billing_app;