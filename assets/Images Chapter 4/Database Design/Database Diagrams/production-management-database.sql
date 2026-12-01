-- Molinex Platform | Production Management
-- Schema only. Generated from the current Java mappings with Spring Boot dev,demo and MySQL 8.0.
-- Run in an empty MySQL schema with utf8mb4. The database is selected by the caller.

-- com/molinex/platform/production/infrastructure/persistence/jpa/entities/RawMaterialReceptionPersistenceEntity.java
CREATE TABLE `raw_material_receptions` (
  `quantity_value` decimal(18,4) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `mill_id` bigint NOT NULL,
  `received_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `quantity_unit` varchar(30) NOT NULL,
  `supplier_name` varchar(150) NOT NULL,
  `origin_description` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- com/molinex/platform/production/infrastructure/persistence/jpa/entities/ProductionBatchPersistenceEntity.java
CREATE TABLE `production_batches` (
  `created_at` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `mill_id` bigint NOT NULL,
  `reception_id` bigint NOT NULL,
  `registered_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `code` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_production_batch_mill_code` (`mill_id`,`code`),
  KEY `FKrrw0g0rx39ovxblgpgdbqruaf` (`reception_id`),
  CONSTRAINT `FKrrw0g0rx39ovxblgpgdbqruaf` FOREIGN KEY (`reception_id`) REFERENCES `raw_material_receptions` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- com/molinex/platform/production/infrastructure/persistence/jpa/entities/ProductionRecordPersistenceEntity.java
CREATE TABLE `production_records` (
  `processed_weight_value` decimal(18,4) NOT NULL,
  `batch_id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `finished_at` datetime(6) DEFAULT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `mill_id` bigint NOT NULL,
  `recorded_at` datetime(6) NOT NULL,
  `started_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `process_name` varchar(120) NOT NULL,
  `processed_weight_unit` enum('KILOGRAM','METRIC_TON') NOT NULL,
  `status` enum('COMPLETED','IN_PROGRESS','REGISTERED') NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ix_production_records_recorded_at` (`recorded_at`),
  KEY `FKf7rxtw0144bgfpvb2d3nllhr8` (`batch_id`),
  CONSTRAINT `FKf7rxtw0144bgfpvb2d3nllhr8` FOREIGN KEY (`batch_id`) REFERENCES `production_batches` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
