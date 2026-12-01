systemContext molinex "MolinexSystemContext" {
    include visitor
    include administrator
    include maintenanceTechnician
    include productionOperator
    include sensorClient
    include notificationService
    include stripe
    include molinex
    autoLayout lr
    title "Molinex Platform - System Context Diagram"
}

container molinex "MolinexContainers" {
    include visitor
    include administrator
    include maintenanceTechnician
    include productionOperator
    include sensorClient
    include notificationService
    include stripe
    include molinex.landingPage
    include molinex.webApplication
    include molinex.apiApplication
    include molinex.database
    autoLayout tb
    title "Molinex Platform - Container Diagram"
}

component molinex.webApplication "MolinexFrontendComponents" {
    include visitor
    include administrator
    include maintenanceTechnician
    include productionOperator
    include molinex.apiApplication
    include molinex.webApplication.feCommercialOverview
    include molinex.webApplication.feIdentityOverview
    include molinex.webApplication.feProductionOverview
    include molinex.webApplication.feQualityOverview
    include molinex.webApplication.feMaintenanceOverview
    include molinex.webApplication.feIntelligenceOverview
    include molinex.webApplication.feReportingOverview
    include molinex.webApplication.feSharedKernelOverview
    autoLayout lr
    title "Molinex Frontend - Component Overview by Bounded Context"
}

component molinex.webApplication "MolinexFrontendCommercial" {
    include molinex.webApplication.feCommercialCommercialInquiryForm
    include molinex.webApplication.feCommercialPlanCatalog
    include molinex.webApplication.feCommercialPlanPurchaseView
    include molinex.webApplication.feCommercialSubscriptionOverview
    include molinex.webApplication.feCommercialValuePropositionView
    include molinex.webApplication.feCommercialState
    include molinex.webApplication.feCommercialModel
    include molinex.webApplication.feCommercialHttp
    include molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Commercial Engagement Components"
}

component molinex.webApplication "MolinexFrontendIdentity" {
    include molinex.webApplication.feIdentityAuthenticationSection
    include molinex.webApplication.feIdentityMillList
    include molinex.webApplication.feIdentityProfile
    include molinex.webApplication.feIdentityRegisterMill
    include molinex.webApplication.feIdentitySignIn
    include molinex.webApplication.feIdentityUserList
    include molinex.webApplication.feIdentityState
    include molinex.webApplication.feIdentityModel
    include molinex.webApplication.feIdentityHttp
    include molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Identity and Access Management Components"
}

component molinex.webApplication "MolinexFrontendProduction" {
    include molinex.webApplication.feProductionProductionProcessFlow
    include molinex.webApplication.feProductionProductionTraceability
    include molinex.webApplication.feProductionProductionBatchForm
    include molinex.webApplication.feProductionProductionBatchList
    include molinex.webApplication.feProductionProductionHistory
    include molinex.webApplication.feProductionProductionOverview
    include molinex.webApplication.feProductionProductionRecordForm
    include molinex.webApplication.feProductionRawMaterialReceptionForm
    include molinex.webApplication.feProductionRawMaterialReceptionList
    include molinex.webApplication.feProductionState
    include molinex.webApplication.feProductionModel
    include molinex.webApplication.feProductionHttp
    include molinex.apiApplication
    autoLayout lr
    title "Molinex Frontend - Production Management Components"
}

component molinex.webApplication "MolinexFrontendQuality" {
    include molinex.webApplication.feQualityQualityAssessmentForm
    include molinex.webApplication.feQualityQualityOverview
    include molinex.webApplication.feQualityRiceCompositionView
    include molinex.webApplication.feQualityWasteOverview
    include molinex.webApplication.feQualityWasteRecordForm
    include molinex.webApplication.feQualityYieldIndicators
    include molinex.webApplication.feQualityState
    include molinex.webApplication.feQualityModel
    include molinex.webApplication.feQualityHttp
    include molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Quality and Yield Control Components"
}

component molinex.webApplication "MolinexFrontendMaintenance" {
    include molinex.webApplication.feMaintenanceCorrectiveMaintenanceForm
    include molinex.webApplication.feMaintenanceMachineForm
    include molinex.webApplication.feMaintenanceMachineryOverview
    include molinex.webApplication.feMaintenanceMaintenanceOverview
    include molinex.webApplication.feMaintenancePreventiveMaintenanceForm
    include molinex.webApplication.feMaintenanceState
    include molinex.webApplication.feMaintenanceModel
    include molinex.webApplication.feMaintenanceHttp
    include molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Asset and Maintenance Management Components"
}

component molinex.webApplication "MolinexFrontendIntelligence" {
    include molinex.webApplication.feIntelligenceMachineFilter
    include molinex.webApplication.feIntelligenceAlertList
    include molinex.webApplication.feIntelligenceOperationalAnomalies
    include molinex.webApplication.feIntelligenceOperationalReadings
    include molinex.webApplication.feIntelligenceMaintenanceRecommendations
    include molinex.webApplication.feIntelligenceState
    include molinex.webApplication.feIntelligenceModel
    include molinex.webApplication.feIntelligenceHttp
    include molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Operational Intelligence Components"
}

component molinex.webApplication "MolinexFrontendReporting" {
    include molinex.webApplication.feReportingReportHeader
    include molinex.webApplication.feReportingTrendChart
    include molinex.webApplication.feReportingDetailReport
    include molinex.webApplication.feReportingOperationalSummaryReport
    include molinex.webApplication.feReportingOperationalTrends
    include molinex.webApplication.feReportingState
    include molinex.webApplication.feReportingModel
    include molinex.webApplication.feReportingHttp
    include molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Reporting and Analytics Components"
}

component molinex.webApplication "MolinexFrontendSharedKernel" {
    include molinex.webApplication.feSharedKernelAsyncState
    include molinex.webApplication.feSharedKernelFooterContent
    include molinex.webApplication.feSharedKernelLanguageSwitcher
    include molinex.webApplication.feSharedKernelLayout
    include molinex.webApplication.feSharedKernelSectionOverview
    include molinex.webApplication.feSharedKernelSideNavigation
    include molinex.webApplication.feSharedKernelTopBar
    include molinex.webApplication.feSharedKernelPageNotFound
    include molinex.webApplication.feSharedKernelState
    include molinex.webApplication.feSharedKernelModel
    include molinex.webApplication.feSharedKernelProductionQualityValues
    include molinex.webApplication.feSharedKernelHttp
    include molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Shared Modules Components"
}

component molinex.apiApplication "MolinexBackendComponents" {
    include sensorClient
    include notificationService
    include stripe
    include molinex.webApplication
    include molinex.landingPage
    include molinex.database
    include molinex.apiApplication.beCommercialOverview
    include molinex.apiApplication.beIdentityOverview
    include molinex.apiApplication.beProductionOverview
    include molinex.apiApplication.beQualityOverview
    include molinex.apiApplication.beMaintenanceOverview
    include molinex.apiApplication.beIntelligenceOverview
    include molinex.apiApplication.beReportingOverview
    include molinex.apiApplication.beSharedKernelOverview
    autoLayout tb
    title "Molinex Backend - Component Overview by Bounded Context"
}

component molinex.apiApplication "MolinexBackendCommercial" {
    include molinex.apiApplication.beCommercialCatalogAndContact
    include molinex.apiApplication.beCommercialPlanPurchases
    include molinex.apiApplication.beCommercialSubscriptionsAndAccess
    include molinex.apiApplication.beCommercialStripeWebhook
    include molinex.apiApplication.beCommercialDomain
    include molinex.apiApplication.beCommercialCommands
    include molinex.apiApplication.beCommercialQueries
    include molinex.apiApplication.beCommercialAcl
    include molinex.apiApplication.beCommercialPersistence
    include molinex.apiApplication.beCommercialStripe
    include molinex.webApplication
    include molinex.database
    include stripe
    include molinex.landingPage
    include molinex.apiApplication.beIdentityAcl
    autoLayout tb
    title "Molinex Backend - Commercial Engagement Components"
}

component molinex.apiApplication "MolinexBackendIdentity" {
    include molinex.apiApplication.beIdentityAuthenticationAndRegistration
    include molinex.apiApplication.beIdentityMillAndMembershipAdministration
    include molinex.apiApplication.beIdentityDomain
    include molinex.apiApplication.beIdentityCommands
    include molinex.apiApplication.beIdentityQueries
    include molinex.apiApplication.beIdentityAcl
    include molinex.apiApplication.beIdentityPersistence
    include molinex.apiApplication.beIdentitySecurity
    include molinex.webApplication
    include molinex.database
    include molinex.apiApplication.beCommercialAcl
    autoLayout tb
    title "Molinex Backend - Identity and Access Management Components"
}

component molinex.apiApplication "MolinexBackendProduction" {
    include molinex.apiApplication.beProductionRESTInterface
    include molinex.apiApplication.beProductionDomain
    include molinex.apiApplication.beProductionCommands
    include molinex.apiApplication.beProductionQueries
    include molinex.apiApplication.beProductionEvents
    include molinex.apiApplication.beProductionAcl
    include molinex.apiApplication.beProductionPersistence
    include molinex.webApplication
    include molinex.database
    autoLayout tb
    title "Molinex Backend - Production Management Components"
}

component molinex.apiApplication "MolinexBackendQuality" {
    include molinex.apiApplication.beQualityRESTInterface
    include molinex.apiApplication.beQualityDomain
    include molinex.apiApplication.beQualityCommands
    include molinex.apiApplication.beQualityQueries
    include molinex.apiApplication.beQualityEvents
    include molinex.apiApplication.beQualityAcl
    include molinex.apiApplication.beQualityPersistence
    include molinex.webApplication
    include molinex.database
    include molinex.apiApplication.beProductionAcl
    autoLayout tb
    title "Molinex Backend - Quality and Yield Control Components"
}

component molinex.apiApplication "MolinexBackendMaintenance" {
    include molinex.apiApplication.beMaintenanceRESTInterface
    include molinex.apiApplication.beMaintenanceDomain
    include molinex.apiApplication.beMaintenanceCommands
    include molinex.apiApplication.beMaintenanceQueries
    include molinex.apiApplication.beMaintenanceEvents
    include molinex.apiApplication.beMaintenanceAcl
    include molinex.apiApplication.beMaintenancePersistence
    include molinex.webApplication
    include molinex.database
    autoLayout tb
    title "Molinex Backend - Asset and Maintenance Management Components"
}

component molinex.apiApplication "MolinexBackendIntelligence" {
    include molinex.apiApplication.beIntelligenceRESTInterface
    include molinex.apiApplication.beIntelligenceDomain
    include molinex.apiApplication.beIntelligenceCommands
    include molinex.apiApplication.beIntelligenceQueries
    include molinex.apiApplication.beIntelligenceEvents
    include molinex.apiApplication.beIntelligenceAcl
    include molinex.apiApplication.beIntelligencePersistence
    include molinex.apiApplication.beIntelligenceNotifications
    include molinex.webApplication
    include molinex.database
    include sensorClient
    include notificationService
    include molinex.apiApplication.beMaintenanceAcl
    autoLayout lr
    title "Molinex Backend - Operational Intelligence Components"
}

component molinex.apiApplication "MolinexBackendReporting" {
    include molinex.apiApplication.beReportingRESTInterface
    include molinex.apiApplication.beReportingDomain
    include molinex.apiApplication.beReportingQueries
    include molinex.apiApplication.beReportingEvents
    include molinex.apiApplication.beReportingAcl
    include molinex.apiApplication.beReportingPersistence
    include molinex.webApplication
    include molinex.database
    autoLayout tb
    title "Molinex Backend - Reporting and Analytics Components"
}

component molinex.apiApplication "MolinexBackendSharedKernel" {
    include molinex.apiApplication.beSharedKernelValues
    include molinex.apiApplication.beProductionDomain
    include molinex.apiApplication.beQualityDomain
    autoLayout tb
    title "Molinex Backend - Shared Kernel Components"
}
