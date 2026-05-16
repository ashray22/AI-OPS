-- Logs table: project + timestamp
CREATE INDEX idx_logs_project_time
ON logs(project_id, timestamp DESC);

-- Metrics table: project + timestamp
CREATE INDEX idx_metrics_project_time
ON metrics(project_id, timestamp DESC);

-- Anomalies table: project + detected_at
CREATE INDEX idx_anomalies_project_time
ON anomalies(project_id, detected_at DESC);
s