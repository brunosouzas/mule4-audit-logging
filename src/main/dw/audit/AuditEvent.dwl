%dw 2.0
import audit::AuditUtils as Utils
import audit::AuditConstants as Core

/**
 * Builds a structured audit event for json-logger content.
 *
 * `processStage` and `eventType` are defined by the application in auditCustom.dwl.
 * Optional `integrationType` (from Core) describes REST, MQ, scheduler, etc.
 *
 * Example:
 * ```
 * import audit::AuditEvent as Audit
 * import audit::AuditConstants as Core
 * import dwl::audit::auditCustom as Custom
 * ---
 * Audit::buildEvent(Custom::ORDER_API, Custom::ORDER_CREATED, {
 *   correlationId: correlationId,
 *   integrationType: Core::INTEGRATION_REST_API,
 *   outcome: Core::OUTCOME_SUCCESS
 * })
 * ```
 */
fun buildEvent(processStage: String, eventType: String, fields: Object = {}): Object =
    Utils::compact({
        processStage: processStage,
        eventType: eventType
    } ++ fields)

/**
 * Standard error event for any process stage.
 */
fun buildFlowError(
    processStage: String,
    step: String,
    errorType: String,
    errorMessage: String,
    fields: Object = {}
): Object =
    buildEvent(processStage, Core::EVENT_FLOW_ERROR, {
        outcome: Core::OUTCOME_ERROR,
        step: step,
        errorType: errorType,
        errorMessage: Utils::truncate(errorMessage default "")
    } ++ fields)

/**
 * Async / callback processing error (MQ consumer, webhook handler, etc.).
 * Pass the domain processStage from auditCustom.dwl.
 */
fun buildAsyncError(processStage: String, fields: Object = {}): Object =
    buildEvent(processStage, Core::EVENT_ASYNC_ERROR, {
        outcome: Core::OUTCOME_ERROR
    } ++ fields)
