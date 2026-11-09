#import "../template.typ": *

= Appendix: Generative AI Use Disclosure

We used generative AI at three stages of this project.
This appendix names each tool, what we gave it, what it produced, and what we did with the output.

On 7 and 8 October 2026, we gave Gemini Deep Research (Google; \[team: add the Gemini model name shown in the app\]) eight prompts.
R1 asked for evidence on AI-generated application volume and fake candidates.
R2 asked about signaling and scarcity theory, R3 about verification technology, and R4 about competing products.
R5 asked which laws apply to a scarce-signal, identity-verification hiring tool.
R6 asked for ethics, alternate positions, the ACM Code, and a conflict register.
R7 asked for local, global, environmental, economic, and societal impacts, and R8 for feasibility, budget, timeline, measurement, and sustainability (Research reports R1 to R8).
The prompts and reports are in our shared project folder \[TODO team: add the shared-folder link\].

In early October 2026, we used Claude (Anthropic; \[TODO team: add the model name “CLAUDE OPUS 5.5” and chat links\]) to check each claim in the eight reports against its primary source.
Each claim was marked confirmed, partial, disputed, or unverified (Claim-by-claim fact-check).
Table 9 shows the result.
Of 297 claims, 104 were only partly right and 29 were disputed, often because a real number was attached to the wrong study or population.
So this report cites only original sources.

#figure(
  kind: table,
  caption: [Results of Checking the Gemini Research Reports],
  table(
    columns: (1.9fr, 1.0fr, 1.0fr, 1.0fr, 1.0fr),
    table.header([Report], [Confirmed], [Partial], [Disputed], [Unverified]),
    [R1 Problem evidence], [6], [13], [3], [7],
    [R2 Signaling theory], [17], [12], [7], [1],
    [R3 Verification technology], [19], [13], [3], [0],
    [R4 Competitors], [24], [11], [2], [6],
    [R5 Legal], [18], [15], [5], [9],
    [R6 Ethics], [9], [12], [2], [5],
    [R7 Impacts], [11], [17], [3], [7],
    [R8 Feasibility], [17], [11], [4], [8],
  ),
)
#table-note[_Source_: our verification notes (source.md) in the shared project folder.]

On 20 October 2026, under our direction, AI agents running Claude (Anthropic; model claude-opus-5-5) verified the sources for this report, drafted its text, and ran review rounds against the course template, the rubric, and a requirements specification (Source verification).
The verification agents opened each cited source and recorded its status, safe wording, and caveats.
Where a court docket or an original report could not be opened, we cite the news or law-firm report the agents read instead, as each Works Cited entry shows, and the note under table 4 lists those cases.
The inputs were our working plan in the "In Class Tasks" Google Doc (#link("https://docs.google.com/document/d/1ftFDigPudDn_T_5XfFYlUs-RxGw_8_VHNrjkDUpo0Mc/edit")[docs.google.com/document/d/1ftFDigPudDn\_T\_5XfFYlUs-RxGw\_8\_VHNrjkDUpo0Mc/edit]), the professor's template, the lecture slides and readings, and the verified source lists.
The prose of this report was written by AI from our research and decisions, and the body cites no AI output.
Some design details were settled during drafting, among them the storm rule, refunds for jobs that close unreviewed, and the response to signal clustering.
Legal statuses are current as of 20 October 2026, and the team must recheck them before submitting on 4 December \[team: confirm that all six members reviewed and approved the text, and describe the edits members made\].

\[TODO team: confirm which tool produced the 1 October 2026 workforce research and project brief, and add its model name, prompts, and links here if it was generative AI.\]

#pagebreak(weak: true)
