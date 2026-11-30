# Getting started

Add `mule4-audit-logging` to a Mule application, define the application's audit vocabulary and write a first audit log.

## 1. Add the dependency

The application also needs a JSON logger, which writes the log entry. The examples use the third-party [json-logger](https://github.com/mulesoft-consulting/json-logger), archived by its owners. The library does not depend on it.

The library is not published to a Maven repository: build it and install it in your local one (see [Usage](../README.md#usage)).

```xml
<dependency>
    <groupId>com.brunosouzas.mulesoft</groupId>
    <artifactId>mule4-audit-logging</artifactId>
    <version>1.0.2</version>
    <classifier>dw-library</classifier>
</dependency>
```

## 2. Create the application's vocabulary

Copy [examples/audit-custom.example.dwl](../examples/audit-custom.example.dwl) to `src/main/resources/dwl/audit/auditCustom.dwl` in the application and replace its names. See [Custom audit vocabulary](custom-audit-vocabulary.md).

## 3. Write an audit log

```xml
<json-logger:logger config-ref="jsonLoggerConfig" message="Request received" tracePoint="START">
    <json-logger:content><![CDATA[#[%dw 2.0
output application/json
import audit::AuditEvent as Audit
import audit::AuditConstants as Core
import dwl::audit::auditCustom as Custom
---
Audit::buildEvent(Custom::ORDER_API, Core::EVENT_REQUEST_RECEIVED, {
    correlationId: correlationId,
    integrationType: Core::INTEGRATION_REST_API,
    httpMethod: attributes.method,
    resource: attributes.requestUri
})]]]></json-logger:content>
</json-logger:logger>
```

`jsonLoggerConfig` is the application's `json-logger` global configuration.

## 4. Log an error

```dataweave
%dw 2.0
output application/json
import audit::AuditEvent as Audit
import dwl::audit::auditCustom as Custom
---
Audit::buildFlowError(
    Custom::ORDER_SYNC,
    "http-create-order",
    (error.errorType.namespace default "MULE") ++ ":" ++ (error.errorType.identifier default "UNKNOWN"),
    error.description default "Unexpected error",
    { correlationId: correlationId }
)
```

On that logger, set `tracePoint="EXCEPTION"` and `priority="ERROR"`. The `json-logger` defaults are `START` and `INFO`.

## Next

- [API reference](api-reference.md)
- [Custom audit vocabulary](custom-audit-vocabulary.md)
- [Composite errors](composite-errors.md)
