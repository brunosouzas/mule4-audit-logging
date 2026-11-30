%dw 2.0
import * from dw::test::Tests
import * from dw::test::Asserts

import buildEvent, buildFlowError, buildAsyncError from audit::AuditEvent
import INTEGRATION_REST_API, EVENT_REQUEST_COMPLETED, EVENT_FLOW_ERROR, EVENT_ASYNC_ERROR, OUTCOME_SUCCESS, OUTCOME_ERROR from audit::AuditConstants

---
"AuditEvent" describedBy [
    "buildEvent" describedBy [
        "includes processStage and eventType" in do {
            buildEvent("ORDER_API", EVENT_REQUEST_COMPLETED, {
                recordCount: 2,
                integrationType: INTEGRATION_REST_API,
                outcome: null
            }) must equalTo({
                processStage: "ORDER_API",
                eventType: EVENT_REQUEST_COMPLETED,
                recordCount: 2,
                integrationType: INTEGRATION_REST_API
            })
        },
        "omits null fields" in do {
            buildEvent("ORDER_SYNC", EVENT_REQUEST_COMPLETED, {
                entityId: "123",
                agency: null,
                outcome: OUTCOME_SUCCESS
            }) must equalTo({
                processStage: "ORDER_SYNC",
                eventType: EVENT_REQUEST_COMPLETED,
                entityId: "123",
                outcome: OUTCOME_SUCCESS
            })
        }
    ],
    "buildFlowError" describedBy [
        "builds standard error shape" in do {
            buildFlowError("ORDER_SYNC", "HTTP", "HTTP:TIMEOUT", "Connection timed out", {
                correlationId: "abc-123"
            }) must equalTo({
                processStage: "ORDER_SYNC",
                eventType: EVENT_FLOW_ERROR,
                outcome: OUTCOME_ERROR,
                step: "HTTP",
                errorType: "HTTP:TIMEOUT",
                errorMessage: "Connection timed out",
                correlationId: "abc-123"
            })
        }
    ],
    "buildAsyncError" describedBy [
        "uses domain processStage and ASYNC_ERROR event" in do {
            buildAsyncError("CALLBACK", {
                errorCode: "INVALID_FIELD",
                correlationId: "xyz"
            }) must equalTo({
                processStage: "CALLBACK",
                eventType: EVENT_ASYNC_ERROR,
                outcome: OUTCOME_ERROR,
                errorCode: "INVALID_FIELD",
                correlationId: "xyz"
            })
        }
    ]
]
