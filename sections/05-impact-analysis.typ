#import "../template.typ": *

== Impact Analysis

=== Local Impact

==== Demographics

Signal's first users live in a metro area of an estimated 3,418,895 people (United States, Census Bureau, "Resident Population").
In Hillsborough County, 19.7% of residents are foreign-born and 86,621 are veterans, in 2020 to 2024 survey estimates (United States, Census Bureau, "QuickFacts").
USF enrolled 49,875 students in fall 2025, 9.5% of them international (_Pocket Fact Book 2025-2026_ 5, 8).
It counted more than 4,300 first-generation students in 2023, an undercount because students report that status voluntarily (Smith).
Bellini College graduates nearly 500 students a year (Delamarter).

Those numbers describe who Signal can help and who it cannot.
Bellini students and recent graduates are entry-level job seekers in a metro where unemployment ran above the national rate (see the Problem Description).
A signal gives them a way to show local employers, who otherwise see only volume, which jobs they want most.
We expect that benefit and will measure it through review rates and response times.
The cost is that the pilot leaves people out: veterans, workers without degrees, and USF students outside Bellini cannot use it.
Phase 2 would bring in the rest of USF and then CareerSource Tampa Bay, which already runs veteran services (_CareerSource Tampa Bay_).

==== Industry, Government, and Academia

If the national vendor data in the Problem Description hold in Tampa, local employers face the same high application volume and need a usable signal.
Professional and business services employ 284,800 people in the metro, and financial activities employ 142,200, in preliminary September 2026 figures (United States, Bureau of Labor Statistics, "Tampa").
Why would one of them join?
We use the regulation, reputation, and revenue frame from class (Chagal-Feferkorn, "Class 2") to answer.
On regulation, Signal supplies notice language for jobs under state AI laws; on reputation, it gives the employer an accurate claim to make; on revenue, it may help recruiters reach interested applicants sooner, which we ask about in the recruiter interviews.
Because signals in an interview auction helped less desirable firms most (Laschever and Weinstein 5), mid-size employers may have the most to gain if that result carries over, and the Tampa Bay Partnership, whose UpSkill Tampa Bay pilot promoted skills-based hiring, is one channel to them ("Workforce").
Joining costs an employer reporting time and some extra reading.
The portal pre-fills each report, and we aim to keep the work under an hour a report.

On the government side, CareerSource Tampa Bay, the regional workforce board, serves job seekers and employers in Hillsborough and Pinellas counties (_CareerSource Tampa Bay_).
It announced that its Brandon-area center would close on 28 August 2026, leaving six centers (Dawson), which limits in-person capacity for phase 2.
Phase 2 does not rely on those centers at first: all USF students become eligible before the CareerSource route, which would need its own funding (see Continuing Support).
Because USF operates Signal, its employer-side records are likely public records (see table 4), and employers are told so before they sign.

Inside the university, Signal depends on USF IT, the registrar, Career Services, Bellini College, and the IRB, and we would ask Student Accessibility Services to help with accessibility testing.
We file all approval requests in month 1 and will ask each office the pilot depends on for a letter of support before the grant starts (see Timeline).
Every Bellini student already belongs to tCAP, announced in September 2026 (Maready), and peer coaching can run through it.

==== Weather

The live pilot runs in hurricane season, and USF's recent history shows what that can mean.
USF closed all campuses for Hurricane Helene from 25 to 27 September 2024 ("USF Update on Hurricane Helene").
It closed them again for Hurricane Milton on 7 October 2024 and expected normal operations only on 21 October ("USF Update on Hurricane Milton").

A storm is the clearest example of what the risk lecture called a common-cause failure, one event that takes out several parts of a system at once (Chagal-Feferkorn, "Class 21").
So we designed around it.
A closure like these would not stop issued tokens or code checks from working: tokens already issued keep working and employers can still check codes, because Signal runs in a cloud region outside Florida and checking a code does not touch USF systems.
New sign-ins still depend on USF's login and Career Services staff, though, and a closure would put the pilot's timing at risk.
For that case we adopt a storm rule.
If USF closes for a declared emergency, the expiring month's key stays valid and employer deadlines slip for the length of the closure, but never past the month-6 data cutoff.

=== Global, Economic, Environmental, Societal, and Other Relevant Contexts

==== Global

The United Nations' \#Envision2030 page notes that the Sustainable Development Goals rest on "leaving no one behind" (United Nations, "\#Envision2030").
Target 8.5 calls for "full and productive employment and decent work for all women and men, including for young people and persons with disabilities" (United Nations, "Goal 8"), and Target 10.3 asks countries to "ensure equal opportunity and reduce inequalities of outcome" (United Nations, "Goal 10").
Signal's design is consistent with both targets.
Its users are students and recent graduates entering work, and it never penalizes assistive writing tools, which matters to the young people and persons with disabilities that Target 8.5 names.
Every eligible person gets the same three free signals, in line with Target 10.3's call for equal opportunity.

Signaling has already moved from economics to political science and medicine ("Signaling for Interviews"; "eJobs Job Market Signaling"; Alkhouri et al.), and a design like Signal's could move again with these features intact, though the portability trap discussed in Alternate Positions applies to any such move.
The global risk is exclusion.
Systems built on identity checks shut out people who cannot prove who they are: just under 850 million people had no official proof of identity in 2021 (Clark et al.), and 2.2 billion remain offline (_Measuring Digital Development_).
Signal therefore verifies people through institutions they already belong to, offers routes that use no biometrics, and never requires a signal for a normal application.

==== Economic

Search time is costly.
The national median duration of unemployment was 11.9 weeks in October 2026, up from 11.5 weeks in September (United States, Bureau of Labor Statistics, "Table A-12").
Signal's main economic benefit would be timing: a signal lets a recruiter reach likely sincere applications sooner, and an applicant may spend more effort on fewer, better-chosen jobs.
It does not shrink the pile, because employers agree not to skip applications without a signal.
Both effects are expectations; the recruiter interviews and the exit survey ask about them.

There are costs on the other side of the ledger.
Part of the cost shifts to employers as extra reading and as reporting time, which the pre-filled reports keep small.
A project under budget pressure could also start selling extra signals, as LinkedIn does through Premium (Hutchinson).
Signal's charter keeps it free to applicants, and any employer fee buys no visibility or data.
Some of what is at stake does not have a price at all.
The social cost-benefit analysis from class counts harms that money does not measure well, such as losing a job (Chagal-Feferkorn, "Class 21"), and a student wrongly blocked by verification bears a cost of that kind.
That is why table 3 counts those students directly instead of folding them into a dollar figure.

==== Environmental

Signal is a small web service that trains no models and uses neither a blockchain nor proof-of-work.
Its main environmental cost is added servers, kept small by efficient hosting.
The possible saving is fewer AI-generated applications, and we checked whether it amounts to anything.
Google estimates that its median Gemini text prompt uses 0.24 watt-hours, a self-reported figure (Vahdat and Dean), and an outside estimate puts a typical ChatGPT query at roughly 0.3 watt-hours (You).
Suppose each of the pilot's roughly 750 signals replaced 10 AI-written applications at 0.3 watt-hours each.
The saving would be about 2.25 kilowatt-hours, too small to separate from Signal's own hosting energy.
Whether Signal saves or costs energy overall, the effect is negligible, and we claim no net environmental benefit.

==== Societal

Trust in automated evaluation is low: only 26% of job candidates in a 2025 Gartner survey trusted AI to evaluate them fairly ("Gartner Survey Shows").
For people entering work, a signal is a different kind of thing from AI evaluation, because it is information the applicant chooses to send.
Signal also never penalizes assistive writing tools.
That matters for people with a disability, whose employment-population ratio, the share of a group with a job, was 22.8% in 2025, against 65.2% for people without one, 11-month averages not strictly comparable with other years (United States, Bureau of Labor Statistics, "People with a Disability").

The societal risks are real, too.
Signals could give insiders an advantage and leave first-generation students behind.
Coaching that starts with first-generation students, together with monthly expiry, which leaves no reason to hold signals back, is meant to narrow that gap.
Signals could also come to feel mandatory, so the portal never labels an application unsignaled.
And a student who reveals a top choice could lose bargaining power at the offer stage, which onboarding warns about.
Table 3 tracks the first-generation gap in signal use and any drop in the review rate for unsignaled applications.

==== Other

On security, Signal has less to lose than a competing product that asks applicants for a selfie and a government ID ("Greenhouse and CLEAR"), because Signal holds neither.
Any verification layer is still a target.
Signal is tested before launch, and a breach of personal information as Florida law defines it pauses issuance and triggers notice within 30 days (Fla. Stat. § 501.171(4)(a)).

Employers may also run their own AI tools on the signaled pool, which Signal cannot see.
In a simulated audit, text embedding models used for resume screening favored White-associated names in 85.1% of cases (Wilson and Caliskan).
A signal adds only a short code to the application, and the agreement bars filtering or scoring down an application for lacking one.
We check for filtering by tracking each employer's unsignaled review rate; we cannot see how an employer's own tool scores an application.

=== Relevant Ethical Codes

Most of Signal's design follows the Code of Ethics of the Association for Computing Machinery (ACM), the main professional society for computing, but parts of it conflict with the Code.
We checked Signal against 14 principles from all three sections of the Code (table 5).

#figure(
  kind: table,
  caption: [ACM Code Principles Applied to Signal],
  table(
    columns: (1.0fr, 1.5fr, 1.4fr),
    table.header([Principle], [How Signal conforms], [How Signal could conflict]),
    [1\.1 Contribute to society and to human well-being], [Lets applicants show which jobs they want most; first-generation outreach follows the Code's call to give the needs of "those less advantaged" increased priority ("ACM Code")], [Could widen gaps if people outside the pilot fall further behind],
    [1\.2 Avoid harm], [Earlier reads for interested applicants; refunds for jobs that close unreviewed], [Verification failures can lock real people out],
    [1\.3 Be honest and trustworthy], [The tag claims only that eligibility was checked and that the applicant, by their own statement, spent a limited signal on this job as a top choice; we disclose that transfers are possible], [Applicants may assume a signal guarantees review; a transferred signal misstates the sender],
    [1\.4 Be fair and take action not to discriminate], [The same three signals for every eligible person; a manual verification path], [Signals can favor insiders; any identity check can fail some groups more],
    [1\.6 Respect privacy], [No authorship checks, no biometrics, no record linking students to jobs in anonymous mode], [Keyed hashes, graduate accounts, surveys, and outcome reports are still personal data],
    [2\.1 High quality in processes and products], [Built on Privacy Pass and RFC 9474 and on signaling evidence from other job markets], [A launch with high verification failures would damage trust in a university service],
    [2\.3 Existing rules], [Table 4 and counsel review], [Unsettled law, such as the FCRA question, means we could be wrong],
    [2\.4 Professional review], [Penetration test, cryptography review, independent statistician, privacy and accessibility audits], [Reviews before launch can miss problems that appear in use],
    [2\.5 Evaluations and risks], [Verification failure rates and impact ratios by group], [A small pilot can miss intersectional effects],
    [2\.6 Competence], [Counsel and faculty mentors cover the team's missing legal expertise], [Legal judgments between reviews are made by non-lawyers],
    [2\.9 Robustly and usably secure systems], [Keeps bots and reused tokens out with a login students already use], [Transfers remain possible; stricter checks would not be usably secure],
    [3\.1 Public good as the central concern], [Free for applicants by charter], [Pressure to sell extra signals],
    [3\.6 Care when modifying or retiring systems], [Account-bound mode built and consented in advance; retention schedule; handoff], [The switch would create new records about students],
    [3\.7 Care with systems that become infrastructure], [Published specification and audits; phase 2 eligibility beyond Bellini], [A flawed protocol that becomes a standard could lock in bias],
  ),
)
#table-note[_Note_: Principle labels are the Code's headings, some shortened.]

Signal still conflicts with the Code in five places.
For each one we give the reason we accept it.

The first is honesty.
Anonymous tokens make transfers possible, which means a tag can misstate who sent a signal and strains Principle 1.3.
We accept that because in anonymous mode unlinkable tokens let Signal keep no record linking students to jobs, following Principle 1.6's rule that "only the minimum amount of personal information necessary should be collected in a system" ("ACM Code").

The second is inclusion.
V1 excludes everyone who is not a Bellini student or recent graduate.
Principle 1.4 warns that "failure to design for inclusiveness and accessibility may constitute unfair discrimination," and Principle 3.7 asks for "policies for fair system access, including for those who may have been excluded" ("ACM Code").
A small, non-biometric pilot is what 10 graduates can build and test responsibly in six months, and the alternative that reaches more people, an ID and selfie check, would exclude a different group.
We name the groups the pilot leaves out and plan to extend eligibility in phase 2.

The third and fourth are about data.
The voluntary demographic surveys collect sensitive data that Principle 1.6 would have us avoid.
We keep them, since without them no one can tell whether verification or signals work worse for some groups, as Principles 1.4 and 2.5 require, but they stay voluntary and separate from tokens.
Employer outcome reports collect hiring data too.
They are the only way to tell whether employers ignore signals, and they carry codes, dates, counts, and yes or no answers only.

The fifth is priority.
Principle 1.1 gives priority to the less advantaged, while Signal gives everyone the same three signals.
Extra help comes through coaching instead, because weighting signals by background would require tying sensitive data to each student's signals and would label students. Coaches learn that a student is first-generation only if the student says so.

Principle 2.9 adds that "in cases where misuse or harm are predictable or unavoidable, the best option may be to not implement the system" ("ACM Code").
We took that seriously.
We applied it to V2, which we did not build, and we apply it to V1 through the triggers in table 6.

#figure(
  kind: table,
  caption: [Conflict Register (Reduce, Monitor, and Stop)],
  table(
    columns: (1.0fr, 1.3fr, 1.1fr, 1.5fr),
    table.header([Risk (ACM principle)], [Reduce], [Monitor], [Stop or review trigger]),
    [Verification excludes eligible people (1.4)], [USF login for students; graduate accounts; manual path], [Failures at the issuer and in the manual-path log; groups from the voluntary survey], [Over 10% for any group of 30 or more, or a gap over 5 points: the route is fixed and retested, and until then people it fails are verified in person by Career Services; smaller groups go to the advisory board],
    [Signals cluster at a few employers (1.4)], [Show students where signals are clustering; coaching on where a signal carries weight], [Share of signals going to the 3 most-signaled employers], [Over 75% in a month: advisory board review and, if needed, a cap on signals each job can accept, shown to students before they spend one],
    [Identity data is kept longer or used for more than eligibility (1.6)], [Keyed hashes and counts; separate approved stores (table 2); USF's retention schedule], [Weekly check of stores and retention dates by the security engineer; third-party privacy audit before launch and at the end], [Any identity-linked record outside its approved store or past its retention date pauses issuance],
    [Applicants avoid legitimate AI help out of fear (1.2)], [Onboarding says Signal does not check authorship and that employers set their own AI rules], [Onboarding and exit surveys], [Over 15% report avoiding assistive tools: onboarding is rewritten and retested],
    [Employers ignore signals (1.3)], [Publish review rates and response times; optional 10-day pledge; refunds for jobs that close unreviewed], [Share of signaled applications a person reviewed, from the outcome reports], [An employer under 50% for two reports in a row, as the participation agreement counts them, is paused; under 50% pilot-wide means redesign],
    [Employers reject, filter out, or skip applications without a signal (1.4)], [The agreement bans it; the portal never labels an application unsignaled; onboarding check of hiring-system rules], [Unsignaled review rate versus the employer's pre-pilot rate, which can show skipping but not rejection after a read], [A drop past the table 3 threshold pauses that employer],
    [Signals are sold or given away (1.3)], [Terms ban transfers; single-use tokens and codes; monthly expiry], [Mismatch reports (a lower bound) and the anonymous exit survey], [Mismatch reports past the table 3 threshold switch the pilot to account-bound signals],
    [First-generation students use fewer signals (1.4)], [Peer coaching that reaches first-generation students first; monthly expiry], [Self-reported signal use by first-generation status, in a short anonymous poll at the end of August and in the exit survey], [A gap over 15 points with 30 or more respondents adds a second coaching round; smaller groups go to the advisory board],
    [Breach of Signal's servers (2.9)], [Signal's own servers, with no identity vendor in V1; only the records in table 2 stored], [Penetration tests and security monitoring], [Any breach of personal information pauses issuance and triggers notice under the Florida Information Protection Act],
    [Pressure to sell extra signals (3.1)], [The charter bans charging applicants for signals], [Advisory board review of every revenue plan], [Any proposal to charge applicants for more signals is rejected],
  ),
)

The register is also how we answer the ACM CARE questions from class, which walk a project through four stages: consider, analyze, review, and evaluate (Chagal-Feferkorn, "Class 22").
We considered who is affected in the impact sections above, including the people the pilot leaves out.
We analyzed which rights and which parts of the Code are in play in table 5.
We reviewed the alternatives and their mitigations in Alternate Positions, where V2 and bidding lost.
The last stage asks how the chosen alternative will be monitored, and table 6 is that answer: every row names what we watch, the point at which we act, and the action, which ranges from a second round of coaching to pausing Signal.

The register follows the Responsible AI pillars from class as well (Chagal-Feferkorn, "Class 2").
For the lifecycle pillar, monitoring runs from launch through handoff.
Governance comes from the charter, which bans charging applicants, and from an advisory board of a student, a disability services representative, an employer, a privacy expert, and a labor representative, which reviews any fee or design change.
Cross-functional dialogue happens when that board, outside counsel, and the IRB each review the design.
Alternate Positions sets out the main objections to each of our choices, as the dialectics pillar asks, and because monthly gates can stop the pilot, the plan follows the last pillar: progression, not perfection.
Each row also applies the liability advice from class: think about who can be harmed, take measures to reduce the risk, and document them (Chagal-Feferkorn, "Class 8").
