#import "../template.typ": *

== Development Plan

=== Budget and Resources

The template asks how we meet the \$100,000 budget "with the manpower provided (10 recent graduates of USF's CSE program)" (Licato).
We read this as providing the team's labor, since paying 10 people Florida's \$15.00 minimum wage (Fla. Const. art. X, § 24) full time for 26 weeks would cost \$156,000.
So the award pays for what the team cannot produce itself, and if labor must come from the award instead, the fallback below applies.
The 10 roles are one product manager, three backend engineers, one integrations engineer, one security and operations (DevOps) engineer, two frontend engineers, one data and evaluation researcher, and one user experience (UX) and accessibility researcher.
The team lacks legal expertise, so the budget pays outside counsel, and USF faculty mentors advise in kind (see table 7).

#figure(
  kind: table,
  caption: [Budget for the V1 Pilot],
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
    [University indirect costs], [\$10,000], [Assumes a 10% cap on the award; confirm with USF Sponsored Research],
    [Total], [\$100,000], [],
  ),
)

If labor must come from the award, we pay the 10 graduates as half-time fellows.
At 20 hours a week for 26 weeks and \$15.00 an hour, that is \$78,000, plus roughly \$8,000 in payroll taxes.
The remaining \$14,000 covers a smaller security review (\$5,000), legal review (\$4,000), hosting (\$2,000), incentives (\$2,000), and contingency (\$1,000).
The accessibility audit, evaluation review, and coaching move to in-kind USF support, and 5,200 fellow hours suffice because the scope cuts removed live integrations and biometrics.
The month-2 legal gate then relies on USF's own counsel.
Without that, or without a waiver of indirect costs, the fallback shrinks to the simulation and usability study.
Neither budget includes V2, which would add per-check fees from \$0.33 ("Pricing") to \$1.89 ("Self-Serve Plans").

=== Timeline

Table 8 shows the six months from an April 2027 start, each with a go or no-go gate.
The live pilot runs from the start of month 5 (August) to a data cutoff in the middle of month 6.
Analysis, the final report, and the handoff use the rest of month 6.

#figure(
  kind: table,
  caption: [Six-Month Timeline with Gates],
  table(
    columns: (1.0fr, 6.5fr, 4.7fr),
    table.header([Month], [Milestone], [Go or no-go gate]),
    [1], [Faculty principal investigator named; architecture and threat model; IRB protocol submitted; USF IT single sign-on and enrollment-data release request; hosting security review; registrar FERPA review filed; counsel engaged; advisory board formed; employer recruitment starts (target 12); human-subjects research training (CITI)], [All approval requests filed; architecture and threat model reviewed],
    [2], [USF single sign-on working in test; token issuer and redemption service with the spent-token list; recent-graduate check designed with Career Services; participation agreement drafted and reviewed by counsel], [USF IT approval; tokens issue and redeem correctly in test; counsel signs off on the agreement and the FCRA position],
    [3], [Student app, graduate accounts, and employer portal; code upload and outcome reports; account-bound mode built behind a switch; accessibility built in; analysis plan registered], [IRB approval, and at least 8 employers signed on at least 2 hiring systems (if not, the pilot becomes a simulation plus a usability study)],
    [4], [Simulation (10,000 virtual applicants, 100 virtual employers, bot swarms, shared accounts, reused and transferred codes, both modes); penetration test and cryptography review; accessibility and privacy audits; student recruitment through Career Services and tCAP], [No critical vulnerabilities open; single-use tokens and codes hold in the simulation; no WCAG AA blockers],
    [5], [Live pilot begins: students get signals, employers see tags; peer coaching; first outcome reports], [Two weeks in: no duplicate token requests accepted, every employer has filed its first report, and no trigger hit],
    [6], [Live pilot runs to the data cutoff at mid-month; analysis; final report; open-source release; handoff to Career Services], [Every metric reported against its target; handoff plan signed],
  ),
)

Four approvals take the longest, so we file all of them in month 1: USF IT's approval for single sign-on and the data release, the registrar's FERPA review, the IRB protocol, and counsel's engagement.
Without IRB approval and at least eight employers on two hiring systems by month 3, the live pilot becomes the first-year plan.

The grant delivers something either way.
It produces audited, open-source software (the token issuer, student app, and employer portal) and a participation agreement and legal analysis reviewed by counsel.
It also produces the audit reports, the simulation results, and either live pilot results or a usability study.
Each depends on a USF office saying yes, so we will ask each office for a letter of support before the grant starts.

=== Continuing Support

Signal is built to continue after the grant without charging applicants.
Career Services and Bellini College would run it from their budgets plus grants.
The National Science Foundation's Pathways to Enable Secure Open-Source Ecosystems program offers Track 1 awards of up to \$300,000, with a next deadline of 2 March 2027.
But its principal investigator must hold a faculty, full-time research, or open-source program office role, and it funds organizations that manage open-source ecosystems (United States, National Science Foundation).
So it fits only once other universities use Signal's specification.
If neither source comes through, employers pay a flat fee that covers operating costs and buys no visibility or data.
Counsel re-reviews the FCRA position first, because a fee strengthens the reading that Signal is a reporting agency.

Our own estimate for yearly maintenance is about \$23,750, built from the pilot's lines.
It covers \$8,000 for hosting (twice the six-month cloud line), \$6,750 for 450 hours of student development at \$15.00 an hour, \$4,000 for a privacy audit, and \$5,000 for an evaluation report.
Career Services owns the service, the advisory board continues, and coaching runs in kind through Career Services and tCAP.
If coaching and the by-group reports cannot continue, Signal pauses instead of running without its safeguards.
Security patches follow library changes, the ongoing support duty Rachum-Twaig proposes (1171).
Phase 2 opens Signal to all USF students if the pilot meets its verification and usage targets, and a CareerSource route would need its own funding.
If the pilot fails, we publish the specification and results so any hiring platform can build on what worked.

=== Individual Written Response

\[TODO: Each member's individual reflection is submitted separately, as the Final Project Instructions require; if Dr. Chagal-Feferkorn asks for reflections here, each member adds their own text under their own name.\]
