-- PostgreSQL

CREATE TABLE lms_answers (
    id               bigint NOT NULL DEFAULT nextval('lms_answers_id_seq'::regclass),
    uuid             uuid DEFAULT gen_random_uuid(),
    iam_account_id   bigint NOT NULL,
    iam_user_id      bigint NOT NULL,
    lms_question_id  bigint NOT NULL,
    answers          text NOT NULL,
    created_at       timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at       timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at       timestamp with time zone,
    CONSTRAINT lms_answers_pkey PRIMARY KEY (id)
);
