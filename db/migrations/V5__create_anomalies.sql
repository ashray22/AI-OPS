CREATE TABLE anomalies (
    id BIGSERIAL PRIMARY KEY,
    project_id UUID NOT NULL,
    metric_name VARCHAR(100),
    severity VARCHAR(20),
    description TEXT,
    detected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_anomalies_project
        FOREIGN KEY (project_id)
        REFERENCES projects(id)
        ON DELETE CASCADE
);
