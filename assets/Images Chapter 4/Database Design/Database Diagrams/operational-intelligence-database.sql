-- Molinex Platform | Operational Intelligence
-- Schema only. Generated from the current Java mappings with Spring Boot dev,demo and MySQL 8.0.
-- Run in an empty MySQL schema with utf8mb4. The database is selected by the caller.

-- com/molinex/platform/intelligence/infrastructure/persistence/jpa/entities/OperationalReadingPersistenceEntity.java
CREATE TABLE `operational_readings` (
  `measurement_value` decimal(18,4) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `machine_id` bigint NOT NULL,
  `mill_id` bigint NOT NULL,
  `recorded_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `unit_symbol` varchar(30) NOT NULL,
  `variable_name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ix_readings_machine_time` (`machine_id`,`recorded_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- com/molinex/platform/intelligence/infrastructure/persistence/jpa/entities/OperationalAnomalyPersistenceEntity.java
CREATE TABLE `operational_anomalies` (
  `attention_required` bit(1) NOT NULL,
  `maximum_value` decimal(18,4) NOT NULL,
  `minimum_value` decimal(18,4) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `detected_at` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `mill_id` bigint NOT NULL,
  `reading_id` bigint NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `version` bigint NOT NULL,
  `recommendation` varchar(1000) NOT NULL,
  `priority` enum('CRITICAL','HIGH','LOW','MEDIUM') NOT NULL,
  `status` enum('ACKNOWLEDGED','DETECTED','RESOLVED') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_anomaly_reading` (`reading_id`),
  CONSTRAINT `FKobxwnvg2ixeu0a4v5kra74rg5` FOREIGN KEY (`reading_id`) REFERENCES `operational_readings` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- com/molinex/platform/intelligence/infrastructure/persistence/jpa/entities/AlertPersistenceEntity.java
CREATE TABLE `alerts` (
  `anomaly_id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `generated_at` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `mill_id` bigint NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `version` bigint NOT NULL,
  `priority` enum('CRITICAL','HIGH','LOW','MEDIUM') NOT NULL,
  `status` enum('ACKNOWLEDGED','CLOSED','OPEN') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_alert_anomaly` (`anomaly_id`),
  CONSTRAINT `FKm71b93p5vk7n6qqt44gdyt0aj` FOREIGN KEY (`anomaly_id`) REFERENCES `operational_anomalies` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
