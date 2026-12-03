#import "../template.typ": *

= Appendix: Generative AI Use Disclosure <sec-appendix>

We used generative AI nine times during this project.
For each use, in date order, we give the tool and version, what we gave it, what it produced, what we did with the output, and where to find the output.

On 1 October 2026 we used Claude (Anthropic; model Claude Opus 5.5), in the Claude app, to research our topic and propose projects @claude-research-brief.
We asked Claude to find our group's topic on the professor's sign-up sheet, analyze what was happening on that topic in 2026, and propose five to ten well-developed project ideas, noting that another group had the same topic.
Claude also read the _Final Project Instructions_ @final-project-instructions and the syllabus.
It ran six research tracks (labor market disruption, employment AI law, hiring fraud and trust, algorithmic management, retraining policy, and Tampa Bay) and combined them into a 2026 workforce landscape report with 209 sources.
From that report it wrote a project brief that ranked eight ideas, with Signal third, and a separate check of 21 of the brief's legal and factual claims corrected the draft.
In this first research round we compared the eight ideas and chose Signal (see #link(<sec-alternates>)[Alternate Positions Considered]).
The chat is at #link("https://claude.ai/chat/6ca4fb55-9358-4fd4-90af-bf3d8b49aa70")[claude.ai/chat/6ca4fb55-9358-4fd4-90af-bf3d8b49aa70].
The brief and the report are in our final\_project folder in Google Drive (#link("https://drive.google.com/drive/folders/12FAOJJ0W946hmyY3nHQywdWB7qKIysyK")[drive.google.com/drive/folders/12FAOJJ0W946hmyY3nHQywdWB7qKIysyK]) as "Team 12 final project brief.md" and "research/2026 workforce landscape report.md."

On 7 and 8 October 2026 we gave Gemini Deep Research (Google, Gemini app) eight prompts.
Google's April 2026 announcement says its Deep Research agents for developers are built with Gemini 3.1 Pro @haas2026, but it does not say which model ran Deep Research in the Gemini app, so we give no model number.
R1 asked for evidence on AI-generated application volume and fake candidates.
R2 asked about signaling and scarcity theory, R3 about verification technology, and R4 about competing products.
R5 asked which laws apply to a scarce-signal, identity-verification hiring tool.
The last three prompts asked for ethics, alternate positions, the ACM Code, and a conflict register (R6), for local, global, environmental, economic, and societal impacts (R7), and for feasibility, budget, timeline, measurement, and sustainability (R8).
Prompts R5 to R8 also listed the facts already verified from the first four reports, told Gemini to cite the originating document instead of a summary of it, and asked it to compare two verification designs and three ways of delivering Signal.
Gemini returned one research report per prompt @gemini-reports.
We did not cite these reports; we had Claude agents check every claim in them first.
The prompts, the reports, and our verification notes (source.md) are in our shared project folder, ethics-final-project-reference-research (#link("https://drive.google.com/drive/folders/1-KtzWg6RXNEzHBEuN9mMx1Iim-smH_Oh")[drive.google.com/drive/folders/1-KtzWg6RXNEzHBEuN9mMx1Iim-smH\_Oh]).

On 7 and 8 October 2026 we also used Claude (Anthropic; model Claude Opus 5.5) to check each claim in the eight reports against its primary source @claude-factcheck.
One Claude agent per report traced each claim to its original source and marked it confirmed, partial, disputed, or unverified, and a lead agent rechecked the two findings our decisions depended on most, Greenhouse's Dream Job and LinkedIn's Top Choice.
The agents added their results to each report under the heading "Verification (Claude)," and source.md, last updated 8 October 2026, summarizes them, including a list of claims not to cite.
Of the 297 claims (@tbl-gemini[table]), 104 were only partly right and 29 were disputed, often because a real number was attached to the wrong study or population.
That is why the body of this report cites none of the Gemini reports. It cites original sources where they could be opened, and otherwise the law-firm or news report that was read, as described below.
The verification notes are in the same shared project folder.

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
) <tbl-gemini>
#table-note[_Source_: our verification notes (source.md) in the shared project folder.]

A week later, on 15 October 2026, we used Claude (Anthropic; model Claude Opus 5.5), in the Claude app, to organize our plan in the team's "In Class Tasks" Google Doc @claude-planning.
We gave it the research above and the decisions our group had made.
It wrote the "Final Project Ideas" and "Signal" planning tabs, drafted an early version of Alternate Positions Considered from those decisions, and built a "Presentation Requirements" tab from the presentation rubric.
The Signal tab, including the Alternate Positions draft, became our working plan and an input to the report draft.
The chat is at #link("https://claude.ai/chat/539213d7-e084-4b4f-97b9-7fc6baafe640")[claude.ai/chat/539213d7-e084-4b4f-97b9-7fc6baafe640].

From 20 to 27 October 2026, under our direction, AI agents running Claude (Anthropic; model Claude Opus 5.5, ID claude-opus-5-5) verified the sources for this report, drafted its text, and ran review rounds against the course template, the rubric, and a requirements specification @claude-drafting.
The verification agents opened each cited source and recorded its status, safe wording, and caveats.
Where a court docket or an original report could not be opened, we cite the news or law-firm report the agents read instead, as each References entry shows, and the note under @tbl-legal[table] lists those cases.
The inputs were our working plan in the "In Class Tasks" Google Doc (#link("https://docs.google.com/document/d/1ftFDigPudDn_T_5XfFYlUs-RxGw_8_VHNrjkDUpo0Mc/edit")[docs.google.com/document/d/1ftFDigPudDn\_T\_5XfFYlUs-RxGw\_8\_VHNrjkDUpo0Mc/edit]), the professor's template, the lecture slides and readings, and the verified source lists.
The prose of this report was written by AI from our research and decisions, and the body cites no AI output.
Some design details were settled during drafting, among them the storm rule, refunds for jobs that close unreviewed, and the response to signal clustering.
The draft went into its own tab of the same Google Doc, and the chat is at #link("https://claude.ai/chat/fab64f72-5271-42d8-bd69-2a413b07f857")[claude.ai/chat/fab64f72-5271-42d8-bd69-2a413b07f857].

On 9 November 2026, under our direction, Claude agents (Anthropic; model Claude Opus 5.5) prepared the final text @claude-closing.
We gave them the report as it stood in the Google Doc, the professor's template and rubric, our planning tabs, source.md with its list of claims not to cite, and rules for the text: no em or en dashes, an MLA citation for every outside fact, and only sources an agent had opened.
The agents closed the report's remaining open items, including this appendix, and rechecked the legal statuses in @tbl-legal[table] and in the text against current sources as of that date.
They then reviewed the whole text for patterns common in machine-generated prose, using the open-source humanizer checklist, version 3.1.0, which is based on Wikipedia's "Signs of AI writing" guide @chen-humanizer, and revised the passages it flagged.
Last, they set the report in Typst, a typesetting system, for the final PDF.
The session is at #link("https://claude.ai/code/session_01CFicLEqyfw1dR262pSWJpi")[claude.ai/code/session\_01CFicLEqyfw1dR262pSWJpi].

On 19 November 2026 we used Claude (Anthropic; model Claude Fable 5.2), in the Claude app with access to our course folder, to revise the report @claude-final-revision.
We gave it the report's Typst source, the professor's template, instructions, and rubric, the lecture slides and class notes, our research folder and planning tabs, and samples of a team member's earlier coursework as a reference for how we write.
We asked it to check the report against the course material and the rubric, close anything still open, recheck the facts, and revise the prose so that it reads the way we write.
It rewrote the body prose section by section and left the tables, the figure, and the citations in place apart from the updates described below.
It confirmed that every link in References still opens and rechecked the time-sensitive statuses, which are current as of 19 November 2026.
That recheck changed the text in a few places.
The Tampa and national unemployment rates and the metro employment figures now use September 2026 data, and the unemployment-duration figure uses October 2026 data.
The _Mobley_ row of @tbl-legal[table] adds Workday's November opposition to class certification, and the statuses of the EEOC rule, the Colorado rules, and the antitrust guidelines carry the new date.
It also tied the report to the November lectures on risk analysis, ACM CARE, and RESOLVEDD, which the earlier draft predated, added page numbers to the Rawls and Nussbaum citations, corrected a count in Hardest Problems from seven to eight, and replaced a note to confirm USF's indirect-cost rate with the university's published policy.
The session is at #link("https://claude.ai/code/session_01CFicLGZubDfaCvo33shece")[claude.ai/code/session\_01CFicLGZubDfaCvo33shece].

From 24 November to 1 December 2026 we used Claude (Anthropic; models Claude Fable 5.2 and Claude Opus 5.5), in Claude Code, to audit the report and propose edits @claude-audit.
We gave it the report's PDF and Typst source, the _Final Project Instructions_, our planning tabs, and, for the fabrication checks, source.md and the research reports.
We asked it to check the report's flow, consistency, and narrative, to recheck its own findings against the text, and then to fix what it found.
Claude Fable 5.2 audited the report and planned the edits, and Claude Opus 5.5 wrote them, with more Claude agents auditing the results.
It added no outside sources.
Some edits change the design or a position, and the pull request descriptions list them.
The edits were proposed as separate pull requests so that the group could accept or reject each one, and they are in the report's repository at #link("https://github.com/trevorflahardy/signal-report")[github.com/trevorflahardy/signal-report].

On 2 and 3 December 2026 we used Claude (Anthropic; model Claude Fable 5.2, and Claude Opus 5.5 for one pass on 2 December), in Claude Code, for the last edits @claude-final-edits.
We gave it the report's Typst source and PDF, the template, instructions, and rubric, and the feedback on our video from the professor and from two peer groups.
On 2 December it reordered Problem Description and Group Position for a reader new to the project, removed wording that referred to the course or the assignment, split long sections under new subheadings, and revised sentences flagged by stop-slop, an open-source checklist of machine-writing patterns by Hardik Pandya; Claude Opus 5.5 wrote the last of those revisions.
On 3 December it added links between sections, graded the report against the rubric, and wrote the changes that answer the feedback.
Those are the sections on enforcing the no-filter promise and on measuring misuse without identifying anyone, the commitments table, and the additions to Impact Analysis on applicants from other colleges, the issuer, and the transfer of recruiter attention.
Some of these settle design details: the same-day rejection count, the student-side check on employers' figures, the randomized-response question, and the live-pilot budget lines held until the month-3 gate.
It added one outside source, Warner's 1965 paper, and checked its publication details against the Crossref record.
The edits are pull requests in the same repository.

All six members review and approve the final text before submission, and their edits are tracked in the report's version history, a git repository of the Typst source.

#pagebreak(weak: true)
