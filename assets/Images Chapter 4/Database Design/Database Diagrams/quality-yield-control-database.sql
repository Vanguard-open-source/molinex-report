-- Molinex Platform | Quality and Yield Control
-- Schema only. Generated from the current Java mappings with Spring Boot dev,demo and MySQL 8.0.
-- Run in an empty MySQL schema with utf8mb4. The database is selected by the caller.

-- com/molinex/platform/quality/infrastructure/persistence/jpa/entities/QualityAssessmentPersistenceEntity.java
CREATE TABLE `quality_assessments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `assessed_at` datetime(6) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `mill_id` bigint NOT NULL,
  `production_record_id` bigint NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- com/molinex/platform/quality/infrastructure/persistence/jpa/entities/WasteRecordPersistenceEntity.java
CREATE TABLE `waste_records` (
  `base_weight_value` decimal(18,4) DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  `percentage` decimal(5,2) DEFAULT NULL,
  `quantity_value` decimal(18,4) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `mill_id` bigint NOT NULL,
  `production_record_id` bigint NOT NULL,
  `recorded_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `base_weight_unit` enum('KILOGRAM','METRIC_TON') DEFAULT NULL,
  `quantity_unit` enum('KILOGRAM','METRIC_TON') NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- com/molinex/platform/quality/infrastructure/persistence/jpa/entities/QualityMeasurementPersistenceEntity.java
CREATE TABLE `quality_measurements` (
  `assessment_id` int NOT NULL,
  `expected_max_percentage` decimal(5,2) NOT NULL,
  `expected_min_percentage` decimal(5,2) NOT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  `value_percentage` decimal(5,2) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `mill_id` bigint NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `indicator` enum('BROKEN_GRAIN_PERCENTAGE','WHOLE_GRAIN_PERCENTAGE','YIELD_PERCENTAGE') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK4w1ncg9n6sv1vtuov8ntvp036` (`assessment_id`,`indicator`),
  CONSTRAINT `FKeijshdd9ih3lu73kar4vaxjg8` FOREIGN KEY (`assessment_id`) REFERENCES `quality_assessments` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
