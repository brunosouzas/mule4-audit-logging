%dw 2.0
import audit::AuditUtils as Utils

/**
 * Extracts structured error details from a Salesforce composite callback payload.
 */
fun bodyErrors(body: Any): Array<Object> =
    if (body is Array)
        (body filter ((item) -> (item.errorCode default null) is String))
            map ((item) -> {
                errorCode: item.errorCode,
                errorMessage: Utils::truncate((item.message default item.errorMessage default "") as String)
            })
    else if (body is Object and (body.errorCode default null) is String)
        [{
            errorCode: body.errorCode,
            errorMessage: Utils::truncate((body.message default body.errorMessage default "") as String)
        }]
    else
        [] as Array<Object>

fun fromCompositeItem(item: Object): Array<Object> =
    bodyErrors(item.body default []) map ($ ++ Utils::compact({
        referenceId: item.referenceId default null,
        httpStatusCode: item.httpStatusCode default null
    }))

fun extractCompositeErrors(payload: Any): Array<Object> = do {
    var root =
        if (payload is String)
            read(payload, "application/json")
        else
            payload
    var compositeResponse =
        if ((root.payload default {}).compositeResponse is Array)
            (root.payload.compositeResponse as Array<Object>)
        else if (root.compositeResponse is Array)
            (root.compositeResponse as Array<Object>)
        else
            [] as Array<Object>
    ---
    flatten(compositeResponse map fromCompositeItem($))
}

fun hasCompositeErrors(payload: Any): Boolean =
    sizeOf(extractCompositeErrors(payload)) > 0
