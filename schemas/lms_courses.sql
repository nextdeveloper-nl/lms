-- PostgreSQL

CREATE TABLE lms_courses (
    id                  bigint NOT NULL DEFAULT nextval('lms_courses_id_seq'::regclass),
    uuid                uuid DEFAULT gen_random_uuid(),
    iam_account_id      bigint NOT NULL,
    iam_user_id         bigint NOT NULL,
    course              text NOT NULL,
    abstract            text,
    description         text,
    bibliography        text,
    common_category_id  bigint NOT NULL,
    created_at          timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at          timestamp with time zone,
    CONSTRAINT lms_courses_pkey PRIMARY KEY (id)
);
