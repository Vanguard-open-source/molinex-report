workspace "Molinex Platform" "C4 model of the current local Molinex implementation." {

    !identifiers hierarchical
    !impliedRelationships false

    model {
        properties {
            "structurizr.groupSeparator" "/"
        }

        visitor = person "Visitor / Buyer" "Compares plans, requests contact or pays before registering an owner account."
        administrator = person "Mill Administrator" "Manages the selected mill, memberships, subscriptions and operations."
        maintenanceTechnician = person "Maintenance Technician" "Maintains machinery and follows operational readings, anomalies and alerts."
        productionOperator = person "Production Operator" "Records production, quality and waste for the selected mill."

        sensorClient = softwareSystem "Sensor Client" "Sends operational measurements through the authenticated API; the local tools provide a demonstration client." {
            tags "External System"
        }
        notificationService = softwareSystem "HTTP Alert Receiver" "Receives operational alerts when the adapter is configured; the local demo includes a test receiver." {
            tags "External System"
        }
        stripe = softwareSystem "Stripe" "External payment service; the local walkthrough uses sandbox Checkout and signed webhooks." {
            tags "External System"
        }

        molinex = softwareSystem "Molinex Platform" "Manages rice-mill operations, plans, paid onboarding and operational reporting." {
            landingPage = container "Public Landing" "Serves product information, renders live plans and submits commercial inquiries." "HTML, CSS, JavaScript; local Python HTTP server" {
                tags "Landing Page"
            }
            webApplication = container "Web Application" "Browser-based user interface for purchase, identity, mill operations and reports; served locally by Angular CLI." "Angular 22, TypeScript, Angular Signals and Angular Material" {
                tags "SPA"
                !include frontend-components.dsl
            }
            apiApplication = container "REST API" "Modular monolith with mill-scoped operations, Spring events and payment integration." "Java 27, Spring Boot and Spring Data JPA" {
                tags "Backend Application"
                !include backend-components.dsl
            }
            database = container "Relational Database" "Stores users, mills, membership, billing, operations and projections in context-owned tables." "MySQL" {
                tags "Database"
            }
        }

        !include relationships.dsl
    }

    views {
        !include views.dsl

        styles {
            element "Element" {
                color #183B56
                stroke #2F5B8F
                strokeWidth 2
                fontSize 18
            }
            element "Person" {
                shape person
                background #2F5B8F
                color #FFFFFF
            }
            element "Software System" {
                background #3278B7
                color #FFFFFF
            }
            element "Container" {
                background #72ACD6
                color #102A43
            }
            element "Landing Page" {
                shape webBrowser
                background #DCEEF8
            }
            element "Web Application" {
                shape webBrowser
                background #B9DDF2
            }
            element "SPA" {
                shape webBrowser
                background #DCEEF8
            }
            element "Backend Application" {
                background #5B9CCB
                color #FFFFFF
            }
            element "Database" {
                shape cylinder
                background #A8C96F
                color #17324D
            }
            element "Component" {
                background #EAF4FB
                color #17324D
            }
            element "Frontend Context" {
                background #DCEEF8
            }
            element "Backend Context" {
                background #B9DDF2
            }
            element "Frontend Shared" {
                background #F3D49A
            }
            element "Shared Kernel" {
                background #F3D49A
            }
            element "Read Side" {
                background #CFE5A8
            }
            element "Frontend Presentation" {
                background #DCEEF8
            }
            element "Frontend Application" {
                background #B9DDF2
            }
            element "Frontend Domain" {
                background #CFE5A8
            }
            element "Frontend Infrastructure" {
                background #E4D5F7
            }
            element "Backend Interfaces" {
                background #8BBDE0
            }
            element "Backend Application Layer" {
                background #B9DDF2
            }
            element "Backend Domain" {
                background #CFE5A8
            }
            element "Backend Infrastructure" {
                background #E4D5F7
            }
            element "ACL" {
                background #FFE4B5
                stroke #A66D29
            }
            element "External System" {
                background #8C96A0
                color #FFFFFF
            }
            element "Group" {
                color #526D82
                stroke #607D8B
                strokeWidth 2
            }
            relationship "Relationship" {
                color #526D82
                thickness 2
                fontSize 15
            }
        }

        properties {
            "structurizr.metadata" "true"
            "structurizr.description" "true"
        }
    }

    configuration {
        scope softwaresystem
    }
}
