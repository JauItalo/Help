CREATE TABLE categories (
    id         UUID         PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    parent_id  UUID,
    active     BOOLEAN      NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ  NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ  NOT NULL DEFAULT now(),
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_id) REFERENCES categories (id),
    CONSTRAINT ck_categories_not_own_parent CHECK (parent_id IS NULL OR parent_id <> id)
);

CREATE UNIQUE INDEX uk_categories_parent_name
    ON categories (COALESCE(parent_id, '00000000-0000-0000-0000-000000000000'::uuid), lower(name));
CREATE INDEX idx_categories_parent ON categories (parent_id);

CREATE TABLE sla_configs (
    id                     UUID        PRIMARY KEY,
    category_id            UUID        NOT NULL,
    priority               VARCHAR(20) NOT NULL,
    first_response_minutes INTEGER     NOT NULL,
    resolution_minutes     INTEGER     NOT NULL,
    created_at             TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at             TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT fk_sla_configs_category FOREIGN KEY (category_id) REFERENCES categories (id),
    CONSTRAINT uk_sla_configs_category_priority UNIQUE (category_id, priority),
    CONSTRAINT ck_sla_configs_priority CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    CONSTRAINT ck_sla_configs_minutes CHECK (first_response_minutes > 0 AND resolution_minutes >= first_response_minutes)
);