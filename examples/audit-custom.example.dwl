%dw 2.0
/**
 * Example domain audit vocabulary — copy to your Mule app as:
 *   src/main/resources/dwl/audit/auditCustom.dwl
 *
 * Import in flows:
 *   import audit::AuditEvent as Audit
 *   import audit::AuditConstants as Core
 *   import dwl::audit::auditCustom as Custom
 *
 * Use Core for integrationType and generic outcomes; Custom for stages and domain events.
 */

// processStage — one per application boundary or business process
var ORDER_API = "ORDER_API"
var ORDER_SYNC = "ORDER_SYNC"

// eventType — domain-specific names (stable strings for Monitoring searches)
var ORDER_REQUEST_RECEIVED = "ORDER_REQUEST_RECEIVED"
var ORDER_REQUEST_COMPLETED = "ORDER_REQUEST_COMPLETED"
var ORDER_MESSAGE_PUBLISHED = "ORDER_MESSAGE_PUBLISHED"

// domain outcomes (extend Core::OUTCOME_* when needed)
var OUTCOME_CANCELLED = "CANCELLED"
