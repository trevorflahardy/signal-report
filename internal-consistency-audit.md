# Internal consistency audit

2 December 2026. About 120 claims in sections 01 to 08 (plus tables, the title page, and the mock-screen figure) were mapped into 14 clusters and each was checked against every other place it appears.

Arithmetic and thresholds are clean. Eight wording mismatches were found and fixed in this PR.

| # | Where | Mismatch | Fix |
|---|---|---|---|
| 1 | `03:26` vs `03:33–36` | "Three ways of delivering Signal", but four are listed (USF pilot, open standard alone, own platform, incumbent partner). | Count dropped in `03:26`. `08:23` still says three because it records the prompt; confirm. |
| 2 | `04:8` vs `06:84`, `06:96` | Who runs Signal after the grant: Career Services alone in one place, Career Services and Bellini College in another. | `04:8` now names both. |
| 3 | `02:97` vs table 1 step 5 | Refund "only" for a job never reviewed; table 1 also refunds when an employer is paused. | `02:97` no longer narrows it. |
| 4 | Table 4 note (`04:305`) | Lists _Kistler_ among the table's statuses, but _Kistler_ is only in the prose below. | Note now says "discussed below the table". |
| 5 | `04:317` vs `04:275` | _Kistler_ status is as of 20 October; everything else claims 19 November. | States that 20 October is the date of the cited summary. |
| 6 | `02:94` vs `04:278` | What Signal adds beyond the law: one list has coaching, the other has the charter. | Both now list charter, coaching, audits, and thresholds or triggers. |
| 7 | `05:182` vs `05:46`, `04:356` | "Signal's own servers" vs a cloud region and a cloud provider. | Table 6 now says "cloud deployment". |
| 8 | `02:42`, `02:62–67` | "These five" follows "five conflicts" but means five theories; "would run / would count" where the rest of the report uses present tense. | "These five theories"; present tense. |

Left as is: `08:82` says a Hardest Problems count went "from seven to eight" and the body now says eleven (a later audit changed it); `08:68` mentions an MLA rule and the report is now IEEE (historical); `02:14` "computing graduates" vs `06:7` "computer science and engineering program".

Verified consistent: budget sums, timeline and month numbering, monthly gates, all 11 table 3 thresholds against table 6 and the prose, stated counts (11 problems, 11 measures, 14 ACM principles, 5 Code conflicts, table 9 totals), tag wording, eligibility, phase 2 order, and every table and section pointer.
