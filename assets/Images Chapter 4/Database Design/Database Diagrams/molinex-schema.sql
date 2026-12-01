-- Molinex Platform | Consolidated MySQL schema
-- Schema only. Generated from the current Java mappings with Spring Boot dev,demo and MySQL 8.0.
-- Run in an empty MySQL schema with utf8mb4. The database is selected by the caller.

-- com/molinex/platform/commercial/infrastructure/persistence/jpa/entities/CommercialInquiryPersistenceEntity.java
CREATE TABLE `commercial_inquiries` (
  `created_at` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `submitted_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `phone_number` varchar(30) DEFAULT NULL,
  `company_name` varchar(150) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `message` varchar(2000) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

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

-- com/molinex/platform/iam/infrastructure/persistence/jpa/entities/MillPersistenceEntity.java
CREATE TABLE `mills` (
  `owner_id` int NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `updated_at` datetime(6) NOT NULL,
  `company_name` varchar(150) NOT NULL,
  `name` varchar(150) NOT NULL,
  `status` enum('ACTIVE','INACTIVE') NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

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

-- com/molinex/platform/commercial/infrastructure/persistence/jpa/entities/PaymentEventReceiptPersistenceEntity.java
CREATE TABLE `payment_event_receipts` (
  `processed_at` datetime(6) NOT NULL,
  `correlation_key` varchar(36) NOT NULL,
  `event_id` varchar(255) NOT NULL,
  PRIMARY KEY (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- com/molinex/platform/commercial/infrastructure/persistence/jpa/entities/PlanPurchasePersistenceEntity.java
CREATE TABLE `plan_purchases` (
  `amount` decimal(19,4) NOT NULL,
  `currency` varchar(3) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) DEFAULT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `mill_id` bigint DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  `version` bigint NOT NULL,
  `public_id` varchar(36) NOT NULL,
  `token_hash` varchar(64) NOT NULL,
  `email` varchar(254) NOT NULL,
  `reserved_email` varchar(254) DEFAULT NULL,
  `features` varchar(1000) NOT NULL,
  `checkout_url` varchar(2048) DEFAULT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `billing_period` enum('MONTHLY','YEARLY') NOT NULL,
  `plan_code` enum('BASIC','ENTERPRISE','PROFESSIONAL') NOT NULL,
  `state` enum('EXPIRED','PAID','PENDING_PAYMENT','REGISTERED') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKd6j3nmaq91qh26iwspd4vve1f` (`public_id`),
  UNIQUE KEY `UKax3hhbbp5xnig3o48ldmqojq` (`reserved_email`),
  UNIQUE KEY `UKn3isbr0ecmfwv0q0t6hubhv0s` (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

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

-- com/molinex/platform/commercial/infrastructure/persistence/jpa/entities/PaymentCheckoutPersistenceEntity.java
CREATE TABLE `subscription_checkouts` (
  `created_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) DEFAULT NULL,
  `mill_id` bigint NOT NULL,
  `subscription_id` bigint NOT NULL,
  `correlation_key` varchar(36) NOT NULL,
  `url` varchar(4096) DEFAULT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`correlation_key`),
  UNIQUE KEY `uq_checkout_subscription` (`mill_id`,`subscription_id`),
  UNIQUE KEY `UKbamjniugnhudyswwbohp6p9ij` (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- com/molinex/platform/commercial/infrastructure/persistence/jpa/entities/SubscriptionPersistenceEntity.java
CREATE TABLE `subscriptions` (
  `amount` decimal(19,4) NOT NULL,
  `currency` varchar(3) NOT NULL,
  `current_slot` int DEFAULT NULL,
  `activated_at` datetime(6) DEFAULT NULL,
  `cancellation_effective_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `ended_at` datetime(6) DEFAULT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `mill_id` bigint NOT NULL,
  `period_end` datetime(6) DEFAULT NULL,
  `period_start` datetime(6) DEFAULT NULL,
  `requested_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `version` bigint NOT NULL,
  `features` varchar(1000) NOT NULL,
  `external_reference` varchar(255) DEFAULT NULL,
  `billing_period` enum('MONTHLY','YEARLY') NOT NULL,
  `plan_code` enum('BASIC','ENTERPRISE','PROFESSIONAL') NOT NULL,
  `status` enum('ACTIVE','CANCELED','EXPIRED','PAST_DUE','PENDING_PAYMENT') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_subscription_mill_current` (`mill_id`,`current_slot`),
  UNIQUE KEY `UK4aebcjnvcq9wcj7lwj3jcmu0a` (`external_reference`),
  KEY `ix_subscription_mill_requested` (`mill_id`,`requested_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- com/molinex/platform/iam/infrastructure/persistence/jpa/entities/UserPersistenceEntity.java
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `version` bigint NOT NULL,
  `profile` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `credential` varchar(255) NOT NULL,
  `status` enum('ACTIVE','INACTIVE','LOCKED') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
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

-- com/molinex/platform/iam/infrastructure/persistence/jpa/entities/UserPersistenceEntity.java
CREATE TABLE `user_memberships` (
  `user_id` int NOT NULL,
  `mill_id` bigint NOT NULL,
  `role` enum('ADMINISTRATOR','OPERATOR','TECHNICIAN') NOT NULL,
  UNIQUE KEY `uk_user_membership_mill` (`user_id`,`mill_id`),
  CONSTRAINT `FK3aftj3ypdb19itnsapcxykedv` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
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
