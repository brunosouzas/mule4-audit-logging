# API reference

The public functions and variables of the four modules in [`src/main/dw/audit/`](../src/main/dw/audit). The tests in [`src/test/dw/audit/`](../src/test/dw/audit) cover part of this behaviour.

```dataweave
import audit::AuditEvent as Audit
import audit::AuditConstants as Core
import truncate, compact from audit::AuditUtils
import extractCompositeErrors, hasCompositeErrors from audit::CompositeErrors
```

## `audit::AuditEvent`

### `buildEvent(processStage: String, eventType: String, fields: Object = {}): Object`

Returns `{ processStage, eventType }` followed by `fields`, without the keys whose value is `null`. The removal is one level deep.

The function concatenates the two objects, so a key in `fields` named `processStage` or `eventType` does not replace the argument: the result has the key twice.

```dataweave
Audit::buildEvent("ORDER_API", Core::EVENT_REQUEST_COMPLETED, {
    correlationId: correlationId,
    outcome: Core::OUTCOME_SUCCESS
})
```

### `buildFlowError(processStage: String, step: String, errorType: String, errorMessage: String, fields: Object = {}): Object`

An event with `eventType` `FLOW_ERROR` and the keys `outcome` (`ERROR`), `step`, `errorType` and `errorMessage` (truncated to 500 characters plus `...`), followed by `fields`. Pass a string as `errorMessage`; apply `default` first when the source can be `null`. Do not repeat these keys in `fields`, or the result has them twice.

### `buildAsyncError(processStage: String, fields: Object = {}): Object`

An event with `eventType` `ASYNC_ERROR` and `outcome` `ERROR`, followed by `fields`. For errors of asynchronous processing, such as a queue consumer or a callback handler.

## `audit::AuditUtils`

### `truncate(message: String, maxLength: Number = 500): String`

Returns `""` for an empty string and the message itself when it has at most `maxLength` characters. Otherwise returns the first `maxLength` characters followed by `...`, so the result is three characters longer than `maxLength`.

### `compact(fields: Object): Object`

Removes the keys whose value is `null`, one level deep.

## `audit::CompositeErrors`

See [Composite errors](composite-errors.md) for payload shapes and examples.

| Function | Result |
|---|---|
| `extractCompositeErrors(payload: Any): Array<Object>` | Every error in the `compositeResponse` of a payload (object or JSON string) |
| `hasCompositeErrors(payload: Any): Boolean` | `true` when `extractCompositeErrors` is not empty |
| `fromCompositeItem(item: Object): Array<Object>` | The errors of one `compositeResponse` item, with its `referenceId` and `httpStatusCode` when present |
| `bodyErrors(body: Any): Array<Object>` | `errorCode` and `errorMessage` of each error in one `body` (array or object) |

## `audit::AuditConstants`

Generic values only. Process stages and domain events belong to the application ([Custom audit vocabulary](custom-audit-vocabulary.md)).

### Integration types

| Constant | Value |
|---|---|
| `INTEGRATION_REST_API` | `REST_API` |
| `INTEGRATION_REST_CLIENT` | `REST_CLIENT` |
| `INTEGRATION_MESSAGE_QUEUE` | `MESSAGE_QUEUE` |
| `INTEGRATION_SCHEDULER` | `SCHEDULER` |
| `INTEGRATION_EMAIL` | `EMAIL` |
| `INTEGRATION_EXTERNAL_API` | `EXTERNAL_API` |

### Event types

| Constant | Value |
|---|---|
| `EVENT_FLOW_START` | `FLOW_START` |
| `EVENT_FLOW_END` | `FLOW_END` |
| `EVENT_REQUEST_RECEIVED` | `REQUEST_RECEIVED` |
| `EVENT_REQUEST_COMPLETED` | `REQUEST_COMPLETED` |
| `EVENT_MESSAGE_RECEIVED` | `MESSAGE_RECEIVED` |
| `EVENT_MESSAGE_PUBLISHED` | `MESSAGE_PUBLISHED` |
| `EVENT_MESSAGE_PROCESSED` | `MESSAGE_PROCESSED` |
| `EVENT_RECORD_FETCHED` | `RECORD_FETCHED` |
| `EVENT_RECORD_SKIPPED` | `RECORD_SKIPPED` |
| `EVENT_CALLBACK_RECEIVED` | `CALLBACK_RECEIVED` |
| `EVENT_CALLBACK_PROCESSED` | `CALLBACK_PROCESSED` |
| `EVENT_CALLBACK_END` | `CALLBACK_END` |
| `EVENT_FLOW_ERROR` | `FLOW_ERROR` |
| `EVENT_ASYNC_ERROR` | `ASYNC_ERROR` |

### Outcomes

| Constant | Value |
|---|---|
| `OUTCOME_SUCCESS` | `SUCCESS` |
| `OUTCOME_ERROR` | `ERROR` |
| `OUTCOME_NOT_FOUND` | `NOT_FOUND` |
| `OUTCOME_SKIPPED` | `SKIPPED` |
| `OUTCOME_PARTIAL` | `PARTIAL` |
| `OUTCOME_NO_ERRORS` | `NO_ERRORS` |
| `OUTCOME_ERRORS_FOUND` | `ERRORS_FOUND` |
