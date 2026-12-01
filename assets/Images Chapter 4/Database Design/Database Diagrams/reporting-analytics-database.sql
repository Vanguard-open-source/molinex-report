-- Molinex Platform | Reporting and Analytics
-- Schema only. Generated from the current Java mappings with Spring Boot dev,demo and MySQL 8.0.
-- Run in an empty MySQL schema with utf8mb4. The database is selected by the caller.

-- com/molinex/platform/reporting/infrastructure/persistence/jpa/entities/MetricProjectionPersistenceEntity.java
CREATE TABLE `metric_projections` (
  `metric_value` decimal(24,4) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `last_event_at` datetime(6) NOT NULL,
  `measured_at` datetime(6) NOT NULL,
  `mill_id` bigint NOT NULL,
  `source_aggregate_id` bigint NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `version` bigint NOT NULL,
  `unit` varchar(30) NOT NULL,
  `metric_name` varchar(100) NOT NULL,
  `source_context` varchar(100) NOT NULL,
  `category` enum('MAINTENANCE','OPERATIONAL','PRODUCTION','QUALITY') NOT NULL,
  `dimensions_json` json NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_projection_mill_source_metric` (`mill_id`,`source_context`,`source_aggregate_id`,`metric_name`),
  KEY `ix_projection_time` (`measured_at`),
  KEY `ix_projection_category_time` (`category`,`measured_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
