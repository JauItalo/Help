CREATE TABLE tickets (
    id                    UUID         PRIMARY KEY,
    protocol              VARCHAR(20)  NOT NULL,
    title                 VARCHAR(200) NOT NULL,
    description           TEXT         NOT NULL,
    requester_id          UUID         NOT NULL,
    assignee_id           UUID,
    category_id           UUID         NOT NULL,
    priority              VARCHAR(20)  NOT NULL,
    status                VARCHAR(30)  NOT NULL,
    opened_at             TIMESTAMPTZ  NOT NULL,
    first_response_due_at TIMESTAMPTZ  NOT NULL,
    resolution_due_at     TIMESTAMPTZ  NOT NULL,
    first_responded_at    TIMESTAMPTZ,
    resolved_at           TIMESTAMPTZ,
    closed_at             TIMESTAMPTZ,
    solution              TEXT,
    created_at            TIMESTAMPTZ  NOT NULL DEFAULT now(),
    updated_at            TIMESTAMPTZ  NOT NULL DEFAULT now(),
    CONSTRAINT uk_tickets_protocol UNIQUE (protocol),
    CONSTRAINT fk_tickets_requester FOREIGN KEY (requester_id) REFERENCES users (id),
    CONSTRAINT fk_tickets_assignee FOREIGN KEY (assignee_id) REFERENCES users (id),
    CONSTRAINT fk_tickets_category FOREIGN KEY (category_id) REFERENCES categories (id),
    CONSTRAINT ck_tickets_priority CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    CONSTRAINT ck_tickets_status CHECK (status IN
        ('OPEN', 'IN_TRIAGE', 'IN_PROGRESS', 'WAITING_REQUESTER', 'RESOLVED', 'CLOSED', 'CANCELED')),
    CONSTRAINT ck_tickets_resolved_has_solution CHECK (
        status NOT IN ('RESOLVED', 'CLOSED') OR (solution IS NOT NULL AND resolved_at IS NOT NULL))
);

CREATE INDEX idx_tickets_status_priority ON tickets (status, priority);
CREATE INDEX idx_tickets_requester ON tickets (requester_id, opened_at DESC);
CREATE INDEX idx_tickets_assignee ON tickets (assignee_id, status);
CREATE INDEX idx_tickets_category ON tickets (category_id);
CREATE INDEX idx_tickets_opened_at ON tickets (opened_at DESC);

CREATE INDEX idx_tickets_resolution_due_active ON tickets (resolution_due_at)
    WHERE status NOT IN ('RESOLVED', 'CLOSED', 'CANCELED');
CREATE INDEX idx_tickets_first_response_due_pending ON tickets (first_response_due_at)
    WHERE first_responded_at IS NULL AND status NOT IN ('RESOLVED', 'CLOSED', 'CANCELED');