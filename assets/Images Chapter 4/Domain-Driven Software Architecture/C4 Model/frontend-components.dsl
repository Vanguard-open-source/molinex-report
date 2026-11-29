// Angular source groups and components.
feCommercialOverview = component "Commercial Engagement" "Plan catalog, inquiries, Stripe checkout, paid registration and mill subscription access." "Angular feature" {
    tags "Frontend Context"
}

feIdentityOverview = component "Identity and Access Management" "Authentication, account, mill selection and administration, and paid registration." "Angular feature" {
    tags "Frontend Context"
}

feProductionOverview = component "Production Management" "Raw material intake, batches, production recording, history and traceability." "Angular feature" {
    tags "Frontend Context"
}

feQualityOverview = component "Quality and Yield Control" "Rice quality assessments, production waste, rice composition, and yield indicators." "Angular feature" {
    tags "Frontend Context"
}

feMaintenanceOverview = component "Asset and Maintenance Management" "Machinery overview, machine registration and preventive or corrective maintenance." "Angular feature" {
    tags "Frontend Context"
}

feIntelligenceOverview = component "Operational Intelligence" "Machine-filtered telemetry, anomaly acknowledgement, alert handling and recommendations." "Angular feature" {
    tags "Frontend Context"
}

feReportingOverview = component "Reporting and Analytics" "Operational summary, detail reports and trends for the selected mill." "Angular feature" {
    tags "Frontend Context"
}

feSharedKernelOverview = component "Frontend Shared Modules" "Reusable UI, HTTP and session/access coordination; separate production-quality value types." "Angular feature" {
    tags "Frontend Context"
}

group "Commercial Engagement" {
    group "Presentation" {
        feCommercialCommercialInquiryForm = component "CommercialInquiryForm" "Files: commercial-inquiry-form.ts, commercial-inquiry-form.html, commercial-inquiry-form.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feCommercialPlanCatalog = component "PlanCatalog" "Files: plan-catalog.ts, plan-catalog.html, plan-catalog.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feCommercialPlanPurchaseView = component "PlanPurchaseView" "Files: plan-purchase.ts, plan-purchase.html, plan-purchase.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feCommercialSubscriptionOverview = component "SubscriptionOverview" "Files: subscription-overview.ts, subscription-overview.html." "Angular component" {
            tags "Frontend Presentation"
        }
        feCommercialValuePropositionView = component "ValuePropositionView" "Files: value-proposition.ts, value-proposition.html, value-proposition.css." "Angular component" {
            tags "Frontend Presentation"
        }
    }
    group "Application" {
        feCommercialState = component "commercial-engagement/application" "CommercialStore, PlanPurchaseStore, SubscriptionAccessStore, SubscriptionStore." "Angular Signals / TypeScript" {
            tags "Frontend Application Layer"
        }
    }
    group "Domain" {
        feCommercialModel = component "commercial-engagement/domain" "Checkout, CommercialInquiry, PlanCode, PlanFeatureEntry, PlanPrice, PlanPurchase and related declarations." "TypeScript types" {
            tags "Frontend Domain"
        }
    }
    group "Infrastructure" {
        feCommercialHttp = component "commercial-engagement/infrastructure" "CommercialApi, CommercialInquiriesApiEndpoint, PlanPurchaseApi, SubscriptionAccessApi, subscriptionFeatureGuard, SubscriptionsApiEndpoint." "Angular / TypeScript" {
            tags "Frontend Infrastructure"
        }
    }
}

group "Identity and Access Management" {
    group "Presentation" {
        feIdentityAuthenticationSection = component "AuthenticationSection" "Files: authentication-section.ts, authentication-section.html, authentication-section.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feIdentityMillList = component "MillList" "Files: mill-list.ts, mill-list.html." "Angular component" {
            tags "Frontend Presentation"
        }
        feIdentityProfile = component "Profile" "Files: profile.ts, profile.html." "Angular component" {
            tags "Frontend Presentation"
        }
        feIdentityRegisterMill = component "RegisterMill" "Files: register-mill.ts, register-mill.html." "Angular component" {
            tags "Frontend Presentation"
        }
        feIdentitySignIn = component "SignIn" "Files: sign-in.ts, sign-in.html." "Angular component" {
            tags "Frontend Presentation"
        }
        feIdentityUserList = component "UserList" "Files: user-list.ts, user-list.html." "Angular component" {
            tags "Frontend Presentation"
        }
    }
    group "Application" {
        feIdentityState = component "identity-access-management/application" "IamStore, MillsStore, TeamStore." "Angular Signals / TypeScript" {
            tags "Frontend Application Layer"
        }
    }
    group "Domain" {
        feIdentityModel = component "identity-access-management/domain" "AccountStatus, AuthenticatedSession, CreateMillCommand, Mill, RegisterMillOwnerCommand, RegisterUserCommand and related declarations." "TypeScript types" {
            tags "Frontend Domain"
        }
    }
    group "Infrastructure" {
        feIdentityHttp = component "identity-access-management/infrastructure" "IamApi, iamGuard, iamInterceptor, millGuard, MillsApiEndpoint, roleGuard and related declarations." "Angular / TypeScript" {
            tags "Frontend Infrastructure"
        }
    }
}

group "Production Management" {
    group "Presentation" {
        feProductionProductionProcessFlow = component "ProductionProcessFlow" "Files: production-process-flow.ts, production-process-flow.html, production-process-flow.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feProductionProductionTraceability = component "ProductionTraceability" "Files: production-traceability.ts, production-traceability.html, production-traceability.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feProductionProductionBatchForm = component "ProductionBatchForm" "Files: production-batch-form.ts, production-batch-form.html, production-batch-form.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feProductionProductionBatchList = component "ProductionBatchList" "Files: production-batch-list.ts, production-batch-list.html, production-batch-list.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feProductionProductionHistory = component "ProductionHistory" "Files: production-history.ts, production-history.html, production-history.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feProductionProductionOverview = component "ProductionOverview" "Files: production-overview.ts, production-overview.html, production-overview.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feProductionProductionRecordForm = component "ProductionRecordForm" "Files: production-record-form.ts, production-record-form.html, production-record-form.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feProductionRawMaterialReceptionForm = component "RawMaterialReceptionForm" "Files: raw-material-reception-form.ts, raw-material-reception-form.html, raw-material-reception-form.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feProductionRawMaterialReceptionList = component "RawMaterialReceptionList" "Files: raw-material-reception-list.ts, raw-material-reception-list.html, raw-material-reception-list.css." "Angular component" {
            tags "Frontend Presentation"
        }
    }
    group "Application" {
        feProductionState = component "production-management/application" "ProductionManagementStore." "Angular Signals / TypeScript" {
            tags "Frontend Application Layer"
        }
    }
    group "Domain" {
        feProductionModel = component "production-management/domain" "ProductionBatch, ProductionDetails, ProductionRecord, ProductionStatus, RawMaterialReception." "TypeScript types" {
            tags "Frontend Domain"
        }
    }
    group "Infrastructure" {
        feProductionHttp = component "production-management/infrastructure" "ProductionBatchesApiEndpoint, ProductionManagementApi, ProductionRecordsApiEndpoint, RawMaterialReceptionsApiEndpoint." "Angular / TypeScript" {
            tags "Frontend Infrastructure"
        }
    }
}

group "Quality and Yield Control" {
    group "Presentation" {
        feQualityQualityAssessmentForm = component "QualityAssessmentForm" "Files: quality-assessment-form.ts, quality-assessment-form.html, quality-assessment-form.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feQualityQualityOverview = component "QualityOverview" "Files: quality-overview.ts, quality-overview.html, quality-overview.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feQualityRiceCompositionView = component "RiceCompositionView" "Files: rice-composition.ts, rice-composition.html." "Angular component" {
            tags "Frontend Presentation"
        }
        feQualityWasteOverview = component "WasteOverview" "Files: waste-overview.ts, waste-overview.html, waste-overview.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feQualityWasteRecordForm = component "WasteRecordForm" "Files: waste-record-form.ts, waste-record-form.html, waste-record-form.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feQualityYieldIndicators = component "YieldIndicators" "Files: yield-indicators.ts, yield-indicators.html." "Angular component" {
            tags "Frontend Presentation"
        }
    }
    group "Application" {
        feQualityState = component "quality-yield-control/application" "QualityControlStore." "Angular Signals / TypeScript" {
            tags "Frontend Application Layer"
        }
    }
    group "Domain" {
        feQualityModel = component "quality-yield-control/domain" "Percentage, ProductionBatchReference, ProductionRecordReference, QualityAssessment, QualityIndicator, QualityMeasurement and related declarations." "TypeScript types" {
            tags "Frontend Domain"
        }
    }
    group "Infrastructure" {
        feQualityHttp = component "quality-yield-control/infrastructure" "QualityAssessmentsApiEndpoint, QualityControlApi, WasteRecordsApiEndpoint." "Angular / TypeScript" {
            tags "Frontend Infrastructure"
        }
    }
}

group "Asset and Maintenance Management" {
    group "Presentation" {
        feMaintenanceCorrectiveMaintenanceForm = component "CorrectiveMaintenanceForm" "Files: corrective-maintenance-form.ts, corrective-maintenance-form.html, corrective-maintenance-form.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feMaintenanceMachineForm = component "MachineForm" "Files: machine-form.ts, machine-form.html, machine-form.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feMaintenanceMachineryOverview = component "MachineryOverview" "Files: machinery-overview.ts, machinery-overview.html, machinery-overview.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feMaintenanceMaintenanceOverview = component "MaintenanceOverview" "Files: maintenance-overview.ts, maintenance-overview.html, maintenance-overview.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feMaintenancePreventiveMaintenanceForm = component "PreventiveMaintenanceForm" "Files: preventive-maintenance-form.ts, preventive-maintenance-form.html, preventive-maintenance-form.css." "Angular component" {
            tags "Frontend Presentation"
        }
    }
    group "Application" {
        feMaintenanceState = component "asset-maintenance-management/application" "AssetMaintenanceStore." "Angular Signals / TypeScript" {
            tags "Frontend Application Layer"
        }
    }
    group "Domain" {
        feMaintenanceModel = component "asset-maintenance-management/domain" "CorrectiveMaintenanceDetails, MachineCode, MachineStatus, Machine, MaintenanceDescription, MaintenanceRecord and related declarations." "TypeScript types" {
            tags "Frontend Domain"
        }
    }
    group "Infrastructure" {
        feMaintenanceHttp = component "asset-maintenance-management/infrastructure" "AssetMaintenanceApi, MachinesApiEndpoint, MaintenanceRecordsApiEndpoint." "Angular / TypeScript" {
            tags "Frontend Infrastructure"
        }
    }
}

group "Operational Intelligence" {
    group "Presentation" {
        feIntelligenceMachineFilter = component "MachineFilter" "Files: machine-filter.ts." "Angular component" {
            tags "Frontend Presentation"
        }
        feIntelligenceAlertList = component "AlertList" "Files: alerts.ts, alerts.html." "Angular component" {
            tags "Frontend Presentation"
        }
        feIntelligenceOperationalAnomalies = component "OperationalAnomalies" "Files: anomalies.ts, anomalies.html." "Angular component" {
            tags "Frontend Presentation"
        }
        feIntelligenceOperationalReadings = component "OperationalReadings" "Files: readings.ts, readings.html." "Angular component" {
            tags "Frontend Presentation"
        }
        feIntelligenceMaintenanceRecommendations = component "MaintenanceRecommendations" "Files: recommendations.ts, recommendations.html." "Angular component" {
            tags "Frontend Presentation"
        }
    }
    group "Application" {
        feIntelligenceState = component "operational-intelligence/application" "OperationalIntelligenceStore." "Angular Signals / TypeScript" {
            tags "Frontend Application Layer"
        }
    }
    group "Domain" {
        feIntelligenceModel = component "operational-intelligence/domain" "AlertPriority, AlertStatus, Alert, AnomalyStatus, MachineReference, MaintenanceRecommendation and related declarations." "TypeScript types" {
            tags "Frontend Domain"
        }
    }
    group "Infrastructure" {
        feIntelligenceHttp = component "operational-intelligence/infrastructure" "AlertsApiEndpoint, OperationalAnomaliesApiEndpoint, OperationalIntelligenceApi, OperationalReadingsApiEndpoint." "Angular / TypeScript" {
            tags "Frontend Infrastructure"
        }
    }
}

group "Reporting and Analytics" {
    group "Presentation" {
        feReportingReportHeader = component "ReportHeader" "Files: report-header.ts, report-header.html, report-header.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feReportingTrendChart = component "TrendChart" "Files: trend-chart.ts, trend-chart.html, trend-chart.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feReportingDetailReport = component "DetailReport" "Files: detail-report.ts, detail-report.html." "Angular component" {
            tags "Frontend Presentation"
        }
        feReportingOperationalSummaryReport = component "OperationalSummaryReport" "Files: summary.ts, summary.html." "Angular component" {
            tags "Frontend Presentation"
        }
        feReportingOperationalTrends = component "OperationalTrends" "Files: trends.ts, trends.html." "Angular component" {
            tags "Frontend Presentation"
        }
    }
    group "Application" {
        feReportingState = component "reporting-analytics/application" "ReportingStore." "Angular Signals / TypeScript" {
            tags "Frontend Application Layer"
        }
    }
    group "Domain" {
        feReportingModel = component "reporting-analytics/domain" "Metric, OperationalSummary, TrendPoint, OperationalTrend, TrendQuery, ReportPeriod and related declarations." "TypeScript types" {
            tags "Frontend Domain"
        }
    }
    group "Infrastructure" {
        feReportingHttp = component "reporting-analytics/infrastructure" "ReportingApi." "Angular / TypeScript" {
            tags "Frontend Infrastructure"
        }
    }
}

group "Shared" {
    group "Presentation" {
        feSharedKernelAsyncState = component "AsyncState" "Files: async-state.ts, async-state.html, async-state.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feSharedKernelFooterContent = component "FooterContent" "Files: footer-content.ts, footer-content.html, footer-content.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feSharedKernelLanguageSwitcher = component "LanguageSwitcher" "Files: language-switcher.ts, language-switcher.html, language-switcher.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feSharedKernelLayout = component "Layout" "Files: layout.ts, layout.html, layout.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feSharedKernelSectionOverview = component "SectionOverview" "Files: section-overview.ts, section-overview.html, section-overview.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feSharedKernelSideNavigation = component "SideNavigation" "Files: side-navigation.ts, side-navigation.html, side-navigation.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feSharedKernelTopBar = component "TopBar" "Files: top-bar.ts, top-bar.html, top-bar.css." "Angular component" {
            tags "Frontend Presentation"
        }
        feSharedKernelPageNotFound = component "PageNotFound" "Files: page-not-found.ts, page-not-found.html, page-not-found.css." "Angular component" {
            tags "Frontend Presentation"
        }
    }
    group "Application" {
        feSharedKernelState = component "shared/application" "AccessCoordinator, SessionCoordinator." "Angular Signals / TypeScript" {
            tags "Frontend Application Layer"
        }
    }
    group "Domain" {
        feSharedKernelModel = component "shared/domain" "EntityId, BaseEntity, PlanFeature." "TypeScript types" {
            tags "Frontend Domain"
        }
        feSharedKernelProductionQualityValues = component "production-quality-shared-kernel" "MeasurementUnit, Weight." "TypeScript value types" {
            tags "Frontend Domain"
        }
    }
    group "Infrastructure" {
        feSharedKernelHttp = component "shared/infrastructure" "BaseApiEndpoint, BaseApi, languageInterceptor." "Angular / TypeScript" {
            tags "Frontend Infrastructure"
        }
    }
}
