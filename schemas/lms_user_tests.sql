-- PostgreSQL

CREATE TABLE lms_user_tests (
    id              bigint NOT NULL DEFAULT nextval('lms_user_tests_id_seq'::regclass),
    uuid            uuid DEFAULT gen_random_uuid(),
    iam_account_id  bigint NOT NULL,
    iam_user_id     bigint NOT NULL,
    lms_test_id     bigint NOT NULL,
    created_at      timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at      timestamp with time zone,
    CONSTRAINT lms_user_tests_pkey PRIMARY KEY (id)
);
