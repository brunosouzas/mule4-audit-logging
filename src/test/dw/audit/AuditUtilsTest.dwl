%dw 2.0
import * from dw::test::Tests
import * from dw::test::Asserts

import truncate, compact from audit::AuditUtils

---
"AuditUtils" describedBy [
    "truncate" describedBy [
        "returns empty for empty string" in do {
            truncate("") must equalTo("")
        },
        "truncates long messages" in do {
            truncate("abcdefghij", 5) must equalTo("abcde...")
        }
    ],
    "compact" describedBy [
        "removes null values" in do {
            compact({ a: 1, b: null, c: "x" }) must equalTo({ a: 1, c: "x" })
        }
    ]
]
