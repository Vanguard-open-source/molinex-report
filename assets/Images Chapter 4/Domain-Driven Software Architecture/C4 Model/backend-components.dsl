// Spring Boot modules and component responsibilities.
beCommercialOverview = component "Commercial Engagement" "Publishes the offer, owns purchase and subscription lifecycles, and confirms Stripe payments." "Java module" {
    tags "Backend Context"
}

beIdentityOverview = component "Identity and Access Management" "Issues JWTs and manages users, mills, membership roles and paid owner onboarding." "Java module" {
    tags "Backend Context"
}

beProductionOverview = component "Production Management" "Records raw material intake, batches and production, and publishes production metrics." "Java module" {
    tags "Backend Context"
}

beQualityOverview = component "Quality and Yield Control" "Validates production references and records quality assessments and waste." "Java module" {
    tags "Backend Context"
}

beMaintenanceOverview = component "Asset and Maintenance Management" "Maintains the mill machinery catalog and records preventive and corrective work." "Java module" {
    tags "Backend Context"
}

beIntelligenceOverview = component "Operational Intelligence" "Receives operational readings, detects anomalies, generates alerts and can deliver them over HTTP." "Java module" {
    tags "Backend Context"
}

beReportingOverview = component "Reporting and Analytics" "Builds per-mill metric projections and serves summary, detail and trend queries." "Java module" {
    tags "Backend Context"
}

beSharedKernelOverview = component "Production-Quality Shared Kernel" "Weight and MeasurementUnit used by Production and Quality." "Java module" {
    tags "Backend Context"
}

group "Commercial Engagement" {
    group "Interfaces" {
        beCommercialCatalogAndContact = component "Commercial Engagement: Catalog and Contact" "CommercialInquiriesController, SubscriptionPlansController." "Spring Web MVC" {
            tags "Backend Interfaces"
        }
        beCommercialPlanPurchases = component "Commercial Engagement: Plan Purchases" "PlanPurchasesController." "Spring Web MVC" {
            tags "Backend Interfaces"
        }
        beCommercialSubscriptionsAndAccess = component "Commercial Engagement: Subscriptions and Access" "SubscriptionAccessController, SubscriptionCheckoutsController, SubscriptionsController." "Spring Web MVC" {
            tags "Backend Interfaces"
        }
        beCommercialStripeWebhook = component "Commercial Engagement: Stripe Webhook" "StripeWebhooksController." "Spring Web MVC" {
            tags "Backend Interfaces"
        }
    }
    group "Domain" {
        beCommercialDomain = component "Commercial Engagement: Commercial Engagement Domain" "CommercialInquiry, PlanPurchase, Subscription." "Java model and repository ports" {
            tags "Backend Domain"
        }
    }
    group "Application" {
        beCommercialCommands = component "Commercial Engagement: Command Services" "CommercialInquiryCommandServiceImpl, PlanPurchaseCommandServiceImpl, PlanPurchasePaymentNotificationCommandServiceImpl, SubscriptionCancellationCommandServiceImpl, SubscriptionCheckoutCommandServiceImpl, SubscriptionCommandServiceImpl and related declarations." "Spring application services" {
            tags "Backend Application Layer"
        }
        beCommercialQueries = component "Commercial Engagement: Query Services" "PlanPurchaseQueryServiceImpl, SubscriptionAccessQueryServiceImpl, SubscriptionPlanQueryServiceImpl, SubscriptionQueryServiceImpl, PlanPurchaseQueryService, SubscriptionAccessQueryService and related declarations." "Spring application services" {
            tags "Backend Application Layer"
        }
        beCommercialAcl = component "Commercial Engagement: Context Facades and ACL" "CommercialContextFacade, CommercialContextFacadeImpl, PaidPurchaseFacade, PaidPurchaseFacadeImpl, PurchaseCustomerAccess." "Java interfaces and adapters" {
            tags "Backend Application Layer"
        }
    }
    group "Infrastructure" {
        beCommercialPersistence = component "Commercial Engagement: Commercial Engagement Persistence" "CommercialInquiryPersistenceEntity, PaymentCheckoutPersistenceEntity, PaymentEventReceiptPersistenceEntity, PlanPurchasePersistenceEntity, SubscriptionPersistenceEntity. Persists subscriptions and pre-registration purchases." "Spring Data JPA / Hibernate" {
            tags "Backend Infrastructure"
        }
        beCommercialStripe = component "Commercial Engagement: Stripe API Adapter" "VisitorCheckoutGatewayAdapter and StripeSubscriptionPaymentGateway create or retrieve Checkout sessions and payment state." "Java HTTP Client" {
            tags "Backend Infrastructure"
        }
    }
}

group "Identity and Access Management" {
    group "Interfaces" {
        beIdentityAuthenticationAndRegistration = component "Identity and Access Management: Authentication and Registration" "RegistrationsController, TokensController." "Spring Web MVC" {
            tags "Backend Interfaces"
        }
        beIdentityMillAndMembershipAdministration = component "Identity and Access Management: Mill and Membership Administration" "MembershipsController, MillsController, RolesController, UsersController." "Spring Web MVC" {
            tags "Backend Interfaces"
        }
    }
    group "Domain" {
        beIdentityDomain = component "Identity and Access Management: Identity and Access Management Domain" "Mill, User." "Java model and repository ports" {
            tags "Backend Domain"
        }
    }
    group "Application" {
        beIdentityCommands = component "Identity and Access Management: Command Services" "AuthenticationCommandServiceImpl, MillCommandServiceImpl, PaidOwnerRegistrationCommandServiceImpl, UserCommandServiceImpl, AuthenticationCommandService, MillCommandService and related declarations." "Spring application services" {
            tags "Backend Application Layer"
        }
        beIdentityQueries = component "Identity and Access Management: Query Services" "MillQueryServiceImpl, RoleQueryServiceImpl, UserQueryServiceImpl, MillQueryService, RoleQueryService, UserQueryService." "Spring application services" {
            tags "Backend Application Layer"
        }
        beIdentityAcl = component "Identity and Access Management: Context Facades and ACL" "CustomerIdentityFacade, CustomerIdentityFacadeImpl, MillDirectoryFacade, RegistrationPurchaseAccess." "Java interfaces and adapters" {
            tags "Backend Application Layer"
        }
    }
    group "Infrastructure" {
        beIdentityPersistence = component "Identity and Access Management: Identity and Access Management Persistence" "MillPersistenceEntity, UserPersistenceEntity. Persists users and mills." "Spring Data JPA / Hibernate" {
            tags "Backend Infrastructure"
        }
        beIdentitySecurity = component "Identity and Access Management: JWT and Mill Access" "WebSecurityConfiguration, JWT filtering, memberships, and selected-mill request scope." "Spring Security" {
            tags "Backend Infrastructure"
        }
    }
}

group "Production Management" {
    group "Interfaces" {
        beProductionRESTInterface = component "Production Management: REST Interface" "ProductionBatchesController, ProductionRecordsController, RawMaterialReceptionsController." "Spring Web MVC" {
            tags "Backend Interfaces"
        }
    }
    group "Domain" {
        beProductionDomain = component "Production Management: Production Management Domain" "ProductionBatch, ProductionRecord, RawMaterialReception." "Java model and repository ports" {
            tags "Backend Domain"
        }
    }
    group "Application" {
        beProductionCommands = component "Production Management: Command Services" "ProductionCommandServiceImpl, ProductionRecordCommandServiceImpl, RawMaterialReceptionCommandServiceImpl, ProductionCommandService, ProductionRecordCommandService, RawMaterialReceptionCommandService." "Spring application services" {
            tags "Backend Application Layer"
        }
        beProductionQueries = component "Production Management: Query Services" "ProductionBatchQueryServiceImpl, ProductionRecordQueryServiceImpl, RawMaterialReceptionQueryServiceImpl, ProductionBatchQueryService, ProductionRecordQueryService, RawMaterialReceptionQueryService." "Spring application services" {
            tags "Backend Application Layer"
        }
        beProductionEvents = component "Production Management: Event Processing" "ProductionInformationEventHandler, ProductionMetricsEventHandler." "Spring application services" {
            tags "Backend Application Layer"
        }
        beProductionAcl = component "Production Management: Context Facades and ACL" "ProductionContextFacade, ProductionContextFacadeImpl, ProductionSubscriptionAccess." "Java interfaces and adapters" {
            tags "Backend Application Layer"
        }
    }
    group "Infrastructure" {
        beProductionPersistence = component "Production Management: Production Management Persistence" "ProductionBatchPersistenceEntity, ProductionRecordPersistenceEntity, RawMaterialReceptionPersistenceEntity. Persists production data." "Spring Data JPA / Hibernate" {
            tags "Backend Infrastructure"
        }
    }
}

group "Quality and Yield Control" {
    group "Interfaces" {
        beQualityRESTInterface = component "Quality and Yield Control: REST Interface" "QualityAssessmentsController, RiceCompositionController, WasteRecordsController, YieldIndicatorsController." "Spring Web MVC" {
            tags "Backend Interfaces"
        }
    }
    group "Domain" {
        beQualityDomain = component "Quality and Yield Control: Quality and Yield Control Domain" "QualityAssessment, WasteRecord." "Java model and repository ports" {
            tags "Backend Domain"
        }
    }
    group "Application" {
        beQualityCommands = component "Quality and Yield Control: Command Services" "QualityAssessmentCommandServiceImpl, WasteRecordCommandServiceImpl, QualityAssessmentCommandService, WasteRecordCommandService." "Spring application services" {
            tags "Backend Application Layer"
        }
        beQualityQueries = component "Quality and Yield Control: Query Services" "QualityAssessmentQueryServiceImpl, RiceCompositionQueryServiceImpl, WasteRecordQueryServiceImpl, YieldIndicatorQueryServiceImpl, QualityAssessmentQueryService, RiceCompositionQueryService and related declarations." "Spring application services" {
            tags "Backend Application Layer"
        }
        beQualityEvents = component "Quality and Yield Control: Event Processing" "QualityMetricsEventHandler." "Spring application services" {
            tags "Backend Application Layer"
        }
        beQualityAcl = component "Quality and Yield Control: Context Facades and ACL" "ExternalProductionService, QualitySubscriptionAccess." "Java interfaces and adapters" {
            tags "Backend Application Layer"
        }
    }
    group "Infrastructure" {
        beQualityPersistence = component "Quality and Yield Control: Quality and Yield Control Persistence" "QualityAssessmentPersistenceEntity, QualityMeasurementPersistenceEntity, WasteRecordPersistenceEntity. Persists assessments and waste." "Spring Data JPA / Hibernate" {
            tags "Backend Infrastructure"
        }
    }
}

group "Asset and Maintenance Management" {
    group "Interfaces" {
        beMaintenanceRESTInterface = component "Asset and Maintenance Management: REST Interface" "MachinesController, MaintenanceRecordsController." "Spring Web MVC" {
            tags "Backend Interfaces"
        }
    }
    group "Domain" {
        beMaintenanceDomain = component "Asset and Maintenance Management: Asset and Maintenance Management Domain" "Machine, MaintenanceRecord." "Java model and repository ports" {
            tags "Backend Domain"
        }
    }
    group "Application" {
        beMaintenanceCommands = component "Asset and Maintenance Management: Command Services" "MachineCommandServiceImpl, MaintenanceRecordCommandServiceImpl, MachineCommandService, MaintenanceRecordCommandService." "Spring application services" {
            tags "Backend Application Layer"
        }
        beMaintenanceQueries = component "Asset and Maintenance Management: Query Services" "MachineQueryServiceImpl, MaintenanceRecordQueryServiceImpl, MachineQueryService, MaintenanceRecordQueryService." "Spring application services" {
            tags "Backend Application Layer"
        }
        beMaintenanceEvents = component "Asset and Maintenance Management: Event Processing" "MaintenanceMetricsEventHandler." "Spring application services" {
            tags "Backend Application Layer"
        }
        beMaintenanceAcl = component "Asset and Maintenance Management: Context Facades and ACL" "AssetContextFacade, AssetContextFacadeImpl, AssetSubscriptionAccess." "Java interfaces and adapters" {
            tags "Backend Application Layer"
        }
    }
    group "Infrastructure" {
        beMaintenancePersistence = component "Asset and Maintenance Management: Asset and Maintenance Management Persistence" "MachinePersistenceEntity, MaintenanceRecordPersistenceEntity. Persists machines and maintenance." "Spring Data JPA / Hibernate" {
            tags "Backend Infrastructure"
        }
    }
}

group "Operational Intelligence" {
    group "Interfaces" {
        beIntelligenceRESTInterface = component "Operational Intelligence: REST Interface" "AlertsController, AnomaliesController, MaintenanceRecommendationsController, OperationalReadingsController." "Spring Web MVC" {
            tags "Backend Interfaces"
        }
    }
    group "Domain" {
        beIntelligenceDomain = component "Operational Intelligence: Operational Intelligence Domain" "Alert, OperationalAnomaly, OperationalReading." "Java model and repository ports" {
            tags "Backend Domain"
        }
    }
    group "Application" {
        beIntelligenceCommands = component "Operational Intelligence: Command Services" "IntelligenceCommandServiceImpl, IntelligenceCommandService." "Spring application services" {
            tags "Backend Application Layer"
        }
        beIntelligenceQueries = component "Operational Intelligence: Query Services" "IntelligenceQueryServiceImpl, IntelligenceQueryService." "Spring application services" {
            tags "Backend Application Layer"
        }
        beIntelligenceEvents = component "Operational Intelligence: Event Processing" "IntelligenceMetricsEventHandler, OperationalAlertNotificationHandler, OperationalIntelligencePolicies." "Spring application services" {
            tags "Backend Application Layer"
        }
        beIntelligenceAcl = component "Operational Intelligence: Context Facades and ACL" "ExternalAssetService, IntelligenceSubscriptionAccess." "Java interfaces and adapters" {
            tags "Backend Application Layer"
        }
    }
    group "Infrastructure" {
        beIntelligencePersistence = component "Operational Intelligence: Operational Intelligence Persistence" "AlertPersistenceEntity, OperationalAnomalyPersistenceEntity, OperationalReadingPersistenceEntity. Persists readings, anomalies and alerts." "Spring Data JPA / Hibernate" {
            tags "Backend Infrastructure"
        }
        beIntelligenceNotifications = component "Operational Intelligence: HTTP Notification Adapter" "NotificationDeliveryAdapter sends configured alert notifications." "Spring HTTP Client" {
            tags "Backend Infrastructure"
        }
    }
}

group "Reporting and Analytics" {
    group "Interfaces" {
        beReportingRESTInterface = component "Reporting and Analytics: REST Interface" "ReportingController." "Spring Web MVC" {
            tags "Backend Interfaces"
        }
    }
    group "Domain" {
        beReportingDomain = component "Reporting and Analytics: Reporting and Analytics Domain" "MetricProjection." "Java model and repository ports" {
            tags "Backend Domain"
        }
    }
    group "Application" {
        beReportingQueries = component "Reporting and Analytics: Query Services" "ReportingQueryServiceImpl, ReportingQueryService." "Spring application services" {
            tags "Backend Application Layer"
        }
        beReportingEvents = component "Reporting and Analytics: Event Processing" "ReportingDomainEventSubscriber." "Spring application services" {
            tags "Backend Application Layer"
        }
        beReportingAcl = component "Reporting and Analytics: Context Facades and ACL" "ReportingSubscriptionAccess." "Java interfaces and adapters" {
            tags "Backend Application Layer"
        }
    }
    group "Infrastructure" {
        beReportingPersistence = component "Reporting and Analytics: Reporting and Analytics Persistence" "MetricProjectionPersistenceEntity. Persists metric projections." "Spring Data JPA / Hibernate" {
            tags "Backend Infrastructure"
        }
    }
}

group "Production-Quality Shared Kernel" {
    group "Domain" {
        beSharedKernelValues = component "Production-Quality Value Types" "MeasurementUnit, Weight." "Java value objects" {
            tags "Backend Domain"
        }
    }
}
