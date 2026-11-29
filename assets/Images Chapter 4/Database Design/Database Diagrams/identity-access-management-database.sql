-- Molinex Platform | Identity and Access Management
-- Schema only. Generated from the current Java mappings with Spring Boot dev,demo and MySQL 8.0.
-- Run in an empty MySQL schema with utf8mb4. The database is selected by the caller.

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

-- com/molinex/platform/iam/infrastructure/persistence/jpa/entities/UserPersistenceEntity.java
CREATE TABLE `user_memberships` (
  `user_id` int NOT NULL,
  `mill_id` bigint NOT NULL,
  `role` enum('ADMINISTRATOR','OPERATOR','TECHNICIAN') NOT NULL,
  UNIQUE KEY `uk_user_membership_mill` (`user_id`,`mill_id`),
  CONSTRAINT `FK3aftj3ypdb19itnsapcxykedv` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
