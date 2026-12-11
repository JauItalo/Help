CREATE TABLE comments (
    id         UUID        PRIMARY KEY,
    ticket_id  UUID        NOT NULL,
    author_id  UUID        NOT NULL,
    content    TEXT        NOT NULL,
    internal   BOOLEAN     NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT fk_comments_ticket FOREIGN KEY (ticket_id) REFERENCES tickets (id),
    CONSTRAINT fk_comments_author FOREIGN KEY (author_id) REFERENCES users (id)
);

CREATE INDEX idx_comments_ticket_created ON comments (ticket_id, created_at);

CREATE TABLE attachments (
    id           UUID         PRIMARY KEY,
    ticket_id    UUID         NOT NULL,
    comment_id   UUID,
    file_name    VARCHAR(255) NOT NULL,
    stored_name  VARCHAR(100) NOT NULL,
    content_type VARCHAR(150) NOT NULL,
    size_bytes   BIGINT       NOT NULL,
    uploaded_by  UUID         NOT NULL,
    created_at   TIMESTAMPTZ  NOT NULL DEFAULT now(),
    CONSTRAINT uk_attachments_stored_name UNIQUE (stored_name),
    CONSTRAINT fk_attachments_ticket FOREIGN KEY (ticket_id) REFERENCES tickets (id),
    CONSTRAINT fk_attachments_comment FOREIGN KEY (comment_id) REFERENCES comments (id),
    CONSTRAINT fk_attachments_uploaded_by FOREIGN KEY (uploaded_by) REFERENCES users (id),
    CONSTRAINT ck_attachments_size CHECK (size_bytes > 0)
);

CREATE INDEX idx_attachments_ticket ON attachments (ticket_id);

CREATE TABLE ticket_history (
    id         UUID        PRIMARY KEY,
    ticket_id  UUID        NOT NULL,
    actor_id   UUID        NOT NULL,
    action     VARCHAR(40) NOT NULL,
    field_name VARCHAR(60),
    old_value  TEXT,
    new_value  TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT fk_ticket_history_ticket FOREIGN KEY (ticket_id) REFERENCES tickets (id),
    CONSTRAINT fk_ticket_history_actor FOREIGN KEY (actor_id) REFERENCES users (id)
);

CREATE INDEX idx_ticket_history_ticket_created ON ticket_history (ticket_id, created_at);

CREATE TABLE ratings (
    id         UUID        PRIMARY KEY,
    ticket_id  UUID        NOT NULL,
    score      INTEGER     NOT NULL,
    feedback   TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uk_ratings_ticket UNIQUE (ticket_id),
    CONSTRAINT fk_ratings_ticket FOREIGN KEY (ticket_id) REFERENCES tickets (id),
    CONSTRAINT ck_ratings_score CHECK (score BETWEEN 1 AND 5)
);

CREATE TABLE notifications (
    id            UUID         PRIMARY KEY,
    user_id       UUID         NOT NULL,
    ticket_id     UUID,
    type          VARCHAR(40)  NOT NULL,
    subject       VARCHAR(200) NOT NULL,
    status        VARCHAR(20)  NOT NULL,
    error_message TEXT,
    sent_at       TIMESTAMPTZ,
    created_at    TIMESTAMPTZ  NOT NULL DEFAULT now(),
    updated_at    TIMESTAMPTZ  NOT NULL DEFAULT now(),
    CONSTRAINT fk_notifications_user FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT fk_notifications_ticket FOREIGN KEY (ticket_id) REFERENCES tickets (id),
    CONSTRAINT ck_notifications_status CHECK (status IN ('PENDING', 'SENT', 'FAILED'))
);

CREATE INDEX idx_notifications_user_created ON notifications (user_id, created_at DESC);
CREATE INDEX idx_notifications_pending ON notifications (created_at) WHERE status = 'PENDING';