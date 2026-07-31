-- PostgreSQL

CREATE TABLE lms_homework_answers (
    id               bigint NOT NULL DEFAULT nextval('lms_homework_answers_id_seq'::regclass),
    uuid             uuid DEFAULT gen_random_uuid(),
    iam_account_id   bigint NOT NULL,
    iam_user_id      bigint NOT NULL,
    lms_homework_id  bigint NOT NULL,
    answer           text NOT NULL,
    created_at       timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at       timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at       timestamp with time zone,
    CONSTRAINT lms_homework_answers_pkey PRIMARY KEY (id)
);
