CREATE TABLE logs (
    id BIGSERIAL PRIMARY KEY,
    project_id UUID NOT NULL,
    level VARCHAR(20),
    message TEXT NOT NULL,
    source VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_logs_project
        FOREIGN KEY (project_id)
        REFERENCES projects(id)
        ON DELETE CASCADE
);
