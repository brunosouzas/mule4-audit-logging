# mule4-audit-logging

> Reusable DataWeave library for structured operational audit logs in MuleSoft applications.

Build the log `content` of a JSON logger with a consistent envelope: `processStage` + `eventType` + context fields. Domain vocabulary lives in app-local `auditCustom.dwl`.

## Table of Contents

- [About](#about)
- [Features](#features)
- [Prerequisites](#prerequisites)
- [Getting Started](#getting-started)
- [Usage](#usage)
- [Documentation](#documentation)
- [License](#license)

## About

A DataWeave `dw-library` that builds the content of audit logs with one envelope across applications. It builds data only: the application writes it with its logger.

## Features

- `audit::AuditEvent` — `buildEvent`, `buildFlowError`, `buildAsyncError`
- `audit::AuditConstants` — generic integration types and outcomes
- `audit::AuditUtils` — `truncate`, `compact`
- `audit::CompositeErrors` — Salesforce composite callback parsing

## Prerequisites

| Requirement | Notes |
|-------------|-------|
| A JSON logger | In the consuming Mule application; the examples use the third-party [json-logger](https://github.com/mulesoft-consulting/json-logger), archived by its owners |
| DataWeave | 2.9.x |
| Java and Maven | Java 17, Maven 3.9 |

## Getting Started

```bash
mvn clean verify
```

Builds the library and runs the DataWeave tests in `src/test/dw`. No MuleSoft Enterprise credential is needed.

## Usage

The library is not published to a Maven repository. Install it in your local one with `mvn clean install`, then reference it (to share it through your Anypoint Exchange, publish it with your organization ID as the `groupId`):

```xml
<dependency>
  <groupId>com.brunosouzas.mulesoft</groupId>
  <artifactId>mule4-audit-logging</artifactId>
  <version>1.0.2</version>
  <classifier>dw-library</classifier>
</dependency>
```

```dataweave
import audit::AuditEvent as Audit
import audit::AuditConstants as Core
import dwl::audit::auditCustom as Custom
---
Audit::buildEvent(Custom::ORDER_API, Custom::ORDER_REQUEST_COMPLETED, {
    correlationId: correlationId,
    integrationType: Core::INTEGRATION_REST_API,
    outcome: Core::OUTCOME_SUCCESS
})
```

An example of the app-local vocabulary is in [examples/audit-custom.example.dwl](examples/audit-custom.example.dwl).

## Documentation

- [Getting started](docs/getting-started.md)
- [API reference](docs/api-reference.md)
- [Custom audit vocabulary](docs/custom-audit-vocabulary.md)
- [Composite errors](docs/composite-errors.md)

## License

See [LICENSE](LICENSE).
