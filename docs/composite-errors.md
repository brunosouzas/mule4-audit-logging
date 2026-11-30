# Composite errors

`audit::CompositeErrors` ([source](../src/main/dw/audit/CompositeErrors.dwl)) turns a payload that carries a Salesforce `compositeResponse` array into a flat list of errors that can be logged.

## Accepted payloads

`extractCompositeErrors` takes an object, or a string that it reads as JSON (an invalid string raises an error). It looks for the array in `payload.compositeResponse` first, then in `compositeResponse` at the root. When neither is an array, the result is empty.

```json
{
  "payload": {
    "compositeResponse": [
      {
        "referenceId": "update-account-ref-1",
        "httpStatusCode": 400,
        "body": [
          { "errorCode": "INVALID_FIELD", "message": "No such column 'Foo__c' on entity 'Account'" }
        ]
      },
      { "referenceId": "success-ref", "httpStatusCode": 200, "body": [{ "id": "001xx" }] }
    ]
  }
}
```

## What counts as an error

| `body` of an item | Errors extracted |
|---|---|
| Array | One for each element whose `errorCode` is a string |
| Object | One, when its `errorCode` is a string |
| Anything else, or absent | None |

The `httpStatusCode` of an item is copied to its errors but does not decide whether there is an error.

## Result

For the payload above:

```json
[
  {
    "errorCode": "INVALID_FIELD",
    "errorMessage": "No such column 'Foo__c' on entity 'Account'",
    "referenceId": "update-account-ref-1",
    "httpStatusCode": 400
  }
]
```

| Field | Source |
|---|---|
| `errorCode` | `errorCode` of the body element |
| `errorMessage` | `message`, else `errorMessage`, else empty; truncated to 500 characters plus `...` |
| `referenceId` | `referenceId` of the item; omitted when absent |
| `httpStatusCode` | `httpStatusCode` of the item; omitted when absent |

## Log a processed callback

```dataweave
%dw 2.0
output application/json
import audit::AuditEvent as Audit
import audit::AuditConstants as Core
import extractCompositeErrors from audit::CompositeErrors
import dwl::audit::auditCustom as Custom
var errors = extractCompositeErrors(payload)
---
Audit::buildEvent(Custom::ORDER_SYNC, Core::EVENT_CALLBACK_PROCESSED, {
    correlationId: correlationId,
    outcome: if (isEmpty(errors)) Core::OUTCOME_NO_ERRORS else Core::OUTCOME_ERRORS_FOUND,
    compositeErrorCount: sizeOf(errors),
    compositeErrors: if (isEmpty(errors)) null else errors
})
```

With no errors, `compositeErrors` is `null` and `buildEvent` omits it; `compositeErrorCount` stays, with `0`.

Use `hasCompositeErrors(payload)` when only the yes or no is needed. It runs the extraction again, so compute the list once when you also log it.

When the message itself cannot be processed, that is not a composite error: log it with [`buildAsyncError`](api-reference.md#auditauditevent).
