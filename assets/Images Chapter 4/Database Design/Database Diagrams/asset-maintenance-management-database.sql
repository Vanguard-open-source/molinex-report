-- Molinex Platform | Asset and Maintenance Management
-- Schema only. Generated from the current Java mappings with Spring Boot dev,demo and MySQL 8.0.
-- Run in an empty MySQL schema with utf8mb4. The database is selected by the caller.

-- com/molinex/platform/assets/infrastructure/persistence/jpa/entities/MachinePersistenceEntity.java
CREATE TABLE `machines` (
  `created_at` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `mill_id` bigint NOT NULL,
  `status_changed_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) NOT NULL,
  `code` varchar(50) NOT NULL,
  `model` varchar(120) NOT NULL,
  `name` varchar(120) NOT NULL,
  `status` enum('OPERATIONAL','OUT_OF_SERVICE','REQUIRES_ATTENTION','UNDER_MAINTENANCE') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_machine_mill_code` (`mill_id`,`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- com/molinex/platform/assets/infrastructure/persistence/jpa/entities/MaintenanceRecordPersistenceEntity.java
CREATE TABLE `maintenance_records` (
  `downtime_minutes` int DEFAULT NULL,
  `anomaly_id` bigint DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `machine_id` bigint NOT NULL,
  `mill_id` bigint NOT NULL,
  `performed_at` datetime(6) NOT NULL,
  `principal_id` bigint NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `display_name` varchar(150) NOT NULL,
  `action_taken` varchar(2000) DEFAULT NULL,
  `cause` varchar(2000) DEFAULT NULL,
  `description` varchar(2000) NOT NULL,
  `failure` varchar(2000) DEFAULT NULL,
  `type` enum('CORRECTIVE','PREVENTIVE') NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
