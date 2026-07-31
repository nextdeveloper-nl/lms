-- PostgreSQL

CREATE TABLE lms_tests (
    id              bigint NOT NULL DEFAULT nextval('lms_tests_id_seq'::regclass),
    uuid            uuid DEFAULT gen_random_uuid(),
    iam_account_id  bigint NOT NULL,
    iam_user_id     bigint NOT NULL,
    name            text NOT NULL,
    abstract        text,
    description     text,
    created_at      timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at      timestamp with time zone,
    CONSTRAINT lms_tests_pkey PRIMARY KEY (id)
);
