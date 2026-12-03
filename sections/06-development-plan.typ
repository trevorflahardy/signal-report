#import "../template.typ": *

== Development Plan

=== Budget and Resources

We ask for \$100,000, and the team is 10 recent graduates of USF's computer science and engineering program.
Our main budget assumes their labor comes in addition to the award, so none of the \$100,000 pays wages.
Paying 10 people Florida's \$15.00 minimum wage @fla-const-x-24 full time for 26 weeks would cost \$156,000, more than the whole award.
So the award pays for what the team cannot produce itself.

The 10 roles are one product manager, three backend engineers, one integrations engineer (employer portal, code checks, and outcome reports across hiring systems), one security and operations (DevOps) engineer, two frontend engineers, one data and evaluation researcher, and one user experience (UX) and accessibility researcher.
The team lacks legal expertise, which the budget buys from outside counsel, and USF faculty mentors advise in kind (see @tbl-budget[table]).

#figure(
  kind: table,
  caption: [Budget for the Pilot],
  table(
    columns: (1.9fr, 1.0fr, 3.3fr),
    table.header([Line], [Amount], [Notes]),
    [Security review and penetration test], [\$15,000], [External test of the web app plus a review of the token cryptography],
    [Outside legal counsel], [\$15,000], [FCRA position, employment-agency status, FERPA, records retention, antitrust review of the participation agreement, terms of use, and privacy policy],
    [Accessibility audit and testing], [\$7,000], [Third-party WCAG 2.2 AA audit, sessions with assistive-technology users, and test devices],
    [Research participant incentives], [\$9,500], [400 students at \$15 for two surveys (\$6,000); 24 recruiter interviews at \$100 (\$2,400); 22 usability sessions at \$50 (\$1,100)],
    [Independent evaluation review], [\$5,000], [Outside statistician reviews the analysis plan and the analysis],
    [Third-party privacy audit], [\$4,000], [Checks data stores, logs, and retention before launch and at the end],
    [Peer career coaches and outreach], [\$5,000], [2 student coaches at \$15.00 an hour, 10 hours a week for 12 weeks (\$3,600); workshops and materials (\$1,400)],
    [Recent-graduate verification], [\$1,500], [Part-time assistant at \$15.00 an hour, 8 hours a week for 10 weeks (\$1,200); text-message sign-in codes (\$300)],
    [Employer recruitment and onboarding], [\$6,000], [Events with Career Services and the Tampa Bay Partnership, onboarding sessions, and materials],
    [Advisory board], [\$2,500], [5 members at \$500 (student, disability services, employer, privacy, and labor)],
    [Cloud hosting, database, and monitoring], [\$4,000], [Production and staging for 6 months],
    [Software and tools], [\$2,000], [Design, continuous integration, error tracking, and captioning],
    [Open-source release and pilot report], [\$3,000], [Documentation, public report, and presenting results],
    [Insurance], [\$2,500], [Cyber and general liability, if USF's coverage does not extend to the pilot],
    [Subtotal of direct lines], [\$82,000], [],
    [Contingency], [\$8,000], [About 10% of the direct lines],
    [University indirect costs], [\$10,000], [Assumes the funder caps indirect costs at 10% of the award; USF accepts a reduced rate when a solicitation requires one @usf-cchip-021],
    [Total], [\$100,000], [],
  ),
) <tbl-budget>

We also priced the other case, in which labor must come from the award.
In that case we pay the 10 graduates as half-time fellows.
At 20 hours a week for 26 weeks and \$15.00 an hour, that is \$78,000, plus roughly \$8,000 in payroll taxes.
The remaining \$14,000 covers a smaller security review (\$5,000), legal review (\$4,000), hosting (\$2,000), incentives (\$2,000), and contingency (\$1,000).
The accessibility audit, evaluation review, and coaching move to in-kind USF support, and 5,200 fellow hours, half of the full-time plan, would be tight. We would start from the eight-employer floor and leave out account-bound mode, so transfers past the trigger would pause issuance instead.
The privacy audit, graduate verification, and employer recruitment also move to in-kind support, the advisory board serves unpaid, and insurance depends on USF's own coverage. The fellows write the documentation and report and use free tools.
The month-2 legal gate then relies on USF's own counsel.
Without that, or without a waiver of indirect costs, the fallback shrinks to the simulation and, if the IRB allows it, the usability study.
Neither budget includes an ID-and-selfie check, which would add per-check fees from \$0.33 @didit-pricing to \$1.89 @veriff-plans.

==== Commitments We Need and When <sec-commit>

The plan depends on people who do not work for us, and none of them has committed yet.
We cannot write their commitments for them.
What we can do is say what we ask of each, how much of their time it takes, what we need in writing before the grant starts, and what happens without it (@tbl-commit[table]).
The staff hours are our estimates, and each office corrects them in its letter.

#figure(
  kind: table,
  caption: [Commitments the Pilot Needs],
  table(
    columns: (0.9fr, 2.0fr, 1.6fr, 1.7fr),
    table.header([Who], [What we ask], [In writing before the grant starts], [Without it]),
    [Bellini College], [A faculty principal investigator, about 2 hours a week; a decision by the month-4 gate on sharing ownership after the pilot], [A letter naming the investigator], [No start, because the grant would have no home at USF],
    [Career Services], [A staff supervisor for the paid verification assistant and the manual path, about 3 hours a week in months 4 to 6; two employer events; a decision by the month-4 gate on owning Signal afterward], [A letter naming the supervisor and saying whether it will consider ownership], [No start; with no owner by month 4, students are told at sign-up that Signal may end with the pilot],
    [USF IT], [Single sign-on setup, release of the Bellini enrollment flag, and a hosting security review; about 20 staff hours, mostly in months 1 and 2], [A letter naming a contact and agreeing to review the request in month 1], [The grant can start; a missed month-2 gate means the simulation fallback],
    [Registrar], [FERPA review of the consent route; degree lookups for Career Services], [A letter agreeing to review the request in month 1], [The same as USF IT],
    [IRB], [Review of the protocol filed in month 1], [Nothing, since the IRB promises no outcome in advance], [No live pilot; the month-3 gate decides],
    [Employers], [A signed participation agreement, a named recruiter, the rule checks, and under an hour a week on the report], [Letters of intent from at least 4 employers on 2 hiring systems], [The grant can start; fewer than 8 signed by month 3 means the fallback],
  ),
) <tbl-commit>

We ask the funder to make the award conditional on the Bellini and Career Services letters.
The other letters lower the risk without removing it, and the monthly gates catch what they miss.

We also limit what the funder risks before those commitments turn into signatures.
About \$16,000 of the budget pays for things only a live pilot needs: participant incentives (\$9,500), peer coaches (\$5,000), and graduate verification (\$1,500).
We spend none of it before the month-3 gate passes.
If the fallback runs instead, the usability sessions use \$1,100 of it and the rest goes back to the funder.

=== Timeline <sec-timeline>

The six months run from an April 2027 start, and each month has a go or no-go gate (@tbl-timeline[table]).
The live pilot runs from the start of month 5 (August) to a data cutoff in the middle of month 6.
Analysis, the final report, and the handoff use the rest of month 6.

#figure(
  kind: table,
  caption: [Six-Month Timeline with Gates],
  table(
    columns: (1.0fr, 6.5fr, 4.7fr),
    table.header([Month], [Milestone], [Go or no-go gate]),
    [1], [Faculty principal investigator named; architecture and threat model; IRB protocol submitted; USF IT single sign-on and enrollment-data release request; hosting security review; registrar FERPA review filed; Career Services agreement requested; counsel engaged; advisory board formed; employer recruitment starts (target 12); human-subjects research training (CITI)], [All approval requests filed; architecture and threat model reviewed],
    [2], [USF single sign-on working in test; token issuer and redemption service with the spent-token list; recent-graduate check designed with Career Services; participation agreement drafted and reviewed by counsel], [USF IT, registrar, and Career Services approval; tokens issue and redeem correctly in test; counsel signs off on the agreement, the FCRA position, employment-agency status, and the retention schedule],
    [3], [Student app, graduate accounts, and employer portal; code upload and outcome reports; account-bound mode built behind a switch; accessibility built in; analysis plan registered], [IRB approval, and at least 8 employers signed on at least 2 hiring systems (if not, the pilot becomes a simulation plus, if the IRB allows it, a usability study)],
    [4], [Simulation (10,000 virtual applicants, 100 virtual employers, bot swarms, shared accounts, reused and transferred codes, both modes); penetration test and cryptography review; accessibility and privacy audits; pre-pilot review rates collected from employers; student recruitment through Career Services and tCAP], [No critical vulnerabilities open; single-use tokens and codes hold in the simulation; no WCAG AA blockers; at least 8 employers with a baseline; ownership decision from Bellini and Career Services on record],
    [5], [Live pilot begins: students get signals, employers see tags; onboarding survey; peer coaching; first outcome reports; recruiter interviews start; short first-generation poll at month's end], [Two weeks in: no duplicate token requests accepted, at least 75% of employers have filed their first report, and no trigger that pauses the whole pilot],
    [6], [Live pilot runs to the data cutoff at mid-month; exit survey, last recruiter interviews, and second privacy audit; analysis; final report; open-source release; handoff to Career Services, or pause], [Every metric reported against its target; handoff or pause plan signed],
  ),
) <tbl-timeline>

The schedule is built around the slowest steps, the approvals filed in month 1, and none of them is code.
Without IRB approval and at least eight employers on two hiring systems by month 3, the live pilot moves out of the grant period and into the following academic year, if it can be funded.

A funder gets something usable even in that case.
If the live pilot cannot run, the grant still produces audited, open-source software (the token issuer, student app, and employer portal) and a participation agreement and legal analysis reviewed by counsel.
It also produces the audit reports, the simulation results, and, if the IRB allows it, a usability study.
The software, the legal analysis, and the simulation do not wait on USF's login, the registrar, or the IRB; the live pilot needs all three and the usability study needs the IRB, so we ask each office for a letter of support before the grant starts (@tbl-commit[table]).

=== Continuing Support <sec-support>

Signal is built to continue after the grant without charging applicants.
Our plan is for Career Services and Bellini College to run it from their budgets plus grants.
Neither has committed, so the letters of support ask about it, and we ask both for a decision by the month-4 gate, before any student holds a signal (@tbl-commit[table]).
A student who signs up then knows whether Signal has an owner after September.
If they decline, Signal pauses instead of closing at once: issuing stops and the servers go offline while we look for another USF office to run it on the same terms, and if none agrees within one semester, Signal ends. Identity-linked records stay with USF under the retention schedule, and we publish the code and specification either way.

One grant could fit later, with conditions.
The National Science Foundation's Pathways to Enable Secure Open-Source Ecosystems program offers Track 1 awards of up to \$300,000, with a next deadline of 2 March 2027.
Its principal investigator, however, must hold a faculty, full-time research, or open-source program office role, and it funds organizations that manage open-source ecosystems @nsf-pesose.
So it fits only once other universities use Signal's specification, and the March deadline falls before our pilot starts; we would need a later deadline.

If Career Services and Bellini agree to run it but neither budgets nor grants cover it, employers pay a flat fee that covers operating costs and buys no visibility or data.
Counsel re-reviews the FCRA position first, because a fee strengthens the reading that Signal is a reporting agency.

Our own estimate for yearly maintenance is about \$23,750, built from the pilot's lines.
It covers \$8,000 for hosting (twice the six-month cloud line), \$6,750 for 450 hours of student development at \$15.00 an hour, \$4,000 for a privacy audit, and \$5,000 for an evaluation report.
Under that plan Career Services owns the service and, with tCAP, runs coaching and graduate checks in kind, the advisory board continues unpaid, and insurance depends on USF's own coverage.
If coaching and the by-group reports cannot continue, Signal pauses instead of running without its safeguards.
Security patches follow library changes, the ongoing support duty Rachum-Twaig proposes @rachumtwaig2020[p. 1171].

Signal opens to all USF students in phase 2 if the pilot meets its @tbl-metrics[table] targets for verification, the first-generation gap, signaled applications reviewed, the signaled-versus-unsignaled comparison, and the unsignaled review rate pooled across employers. A CareerSource route would need its own funding.
A result between a target and its failure threshold goes to the advisory board, which recommends repeating the pilot, changing it, or stopping.
If any of those five passes its failure threshold, phase 2 does not open, and we still publish the specification and results for any hiring platform to use. Failures on the other measures are reported and set off the action tables 3 and 6 name, if any.

=== Individual Written Response

This group report holds no individual text. Each member submits an individual written response separately.
