%dw 2.0

/**
 * Truncates long messages for safe operational logging.
 */
fun truncate(message: String, maxLength: Number = 500): String =
    if (isEmpty(message))
        ""
    else if (sizeOf(message) <= maxLength)
        message
    else
        message[0 to (maxLength - 1)] ++ "..."

/**
 * Removes null values from an object (one level).
 */
fun compact(fields: Object): Object =
    fields filterObject ((value, key) -> value != null)
