# Custom audit vocabulary

The library holds the builders and the generic values. Each application holds its own names, in `src/main/resources/dwl/audit/auditCustom.dwl`.

| Layer | Location | Holds |
|---|---|---|
| Generic | `audit::AuditConstants` | Integration types, lifecycle events, generic outcomes |
| Domain | The application's `dwl/audit/auditCustom.dwl` | Process stages, domain event types, domain outcomes |
| Builders | `audit::AuditEvent` | `buildEvent`, `buildFlowError`, `buildAsyncError` |

## Start from the example

[examples/audit-custom.example.dwl](../examples/audit-custom.example.dwl):

```dataweave
%dw 2.0

// processStage: one per application boundary or business process
var ORDER_API = "ORDER_API"
var ORDER_SYNC = "ORDER_SYNC"

// eventType: domain-specific names
var ORDER_REQUEST_RECEIVED = "ORDER_REQUEST_RECEIVED"
var ORDER_REQUEST_COMPLETED = "ORDER_REQUEST_COMPLETED"
var ORDER_MESSAGE_PUBLISHED = "ORDER_MESSAGE_PUBLISHED"

// domain outcomes, beyond Core::OUTCOME_*
var OUTCOME_CANCELLED = "CANCELLED"
```

Import the module under a name and read each value through it:

```dataweave
import audit::AuditEvent as Audit
import audit::AuditConstants as Core
import dwl::audit::auditCustom as Custom
---
Audit::buildEvent(Custom::ORDER_API, Custom::ORDER_REQUEST_RECEIVED, {
    correlationId: correlationId,
    integrationType: Core::INTEGRATION_REST_API
})
```

## Naming guidelines

The library takes any string; these are conventions.

| Value | Guideline |
|---|---|
| `processStage` | Name the application boundary or business process (`ORDER_API`), not the upstream system or the protocol |
| `eventType` | Name a milestone that happened (`ORDER_REQUEST_RECEIVED`); use a `Core::EVENT_*` value when one fits |
| `integrationType` | Use a `Core::INTEGRATION_*` value: it says how the step integrates |
| `outcome` | Use a `Core::OUTCOME_*` value; add a domain outcome only for a decision the generic ones do not describe |

Log searches and dashboards depend on the values of `eventType` and `outcome`: adding a value is safe, renaming one breaks the searches that use it.
