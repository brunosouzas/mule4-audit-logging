%dw 2.0
import * from dw::test::Tests
import * from dw::test::Asserts

import extractCompositeErrors, hasCompositeErrors from audit::CompositeErrors

var compositePayload = {
    correlationId: "run-001",
    payload: {
        compositeResponse: [
            {
                referenceId: "update-account-ref-1",
                httpStatusCode: 400,
                body: [
                    {
                        errorCode: "INVALID_FIELD",
                        message: "No such column 'Foo__c' on entity 'Account'"
                    }
                ]
            },
            {
                referenceId: "success-ref",
                httpStatusCode: 200,
                body: [{ id: "001xx" }]
            }
        ]
    }
}
---
"CompositeErrors" describedBy [
    "extractCompositeErrors" describedBy [
        "extracts errors from nested callback payload" in do {
            extractCompositeErrors(compositePayload) must equalTo([
                {
                    errorCode: "INVALID_FIELD",
                    errorMessage: "No such column 'Foo__c' on entity 'Account'",
                    referenceId: "update-account-ref-1",
                    httpStatusCode: 400
                }
            ])
        },
        "returns empty array when no errors" in do {
            extractCompositeErrors({
                payload: {
                    compositeResponse: [
                        {
                            httpStatusCode: 200,
                            body: [{ id: "001" }]
                        }
                    ]
                }
            }) must equalTo([])
        }
    ],
    "hasCompositeErrors" describedBy [
        "returns true when errors exist" in do {
            hasCompositeErrors(compositePayload) must equalTo(true)
        },
        "returns false when no errors" in do {
            hasCompositeErrors({ payload: { compositeResponse: [] } }) must equalTo(false)
        }
    ]
]
