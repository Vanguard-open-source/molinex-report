-- Molinex Platform | Commercial Engagement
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
