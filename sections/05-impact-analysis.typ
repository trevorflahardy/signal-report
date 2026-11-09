#import "../template.typ": *

== Impact Analysis

Each context below gives researched positive and negative impacts and a mitigation for every negative.

=== Local Impact

==== Demographics

Signal's first users live in a metro area of an estimated 3,418,895 people (United States, Census Bureau, "Resident Population").
In Hillsborough County, 19.7% of residents are foreign-born and 86,621 are veterans, in 2020 to 2024 survey estimates (United States, Census Bureau, "QuickFacts").
USF enrolled 49,875 students in fall 2025, 9.5% of them international (_Pocket Fact Book 2025-2026_ 5, 8).
It counted more than 4,300 first-generation students in 2023, an undercount because students report that status voluntarily (Smith).
Bellini College graduates nearly 500 students a year (Delamarter).

The local positive is for those entry-level job seekers, in a metro where unemployment ran above the national rate (see the Problem Description).
A signal lets them show sincere interest to local employers who otherwise see only volume, an expected benefit measured by review rates and response times.
The local negative is exclusion.
Veterans, workers without degrees, and USF students outside Bellini cannot use the pilot, so phase 2 widens access through CareerSource Tampa Bay, which already runs veteran services (_CareerSource Tampa Bay_).

==== Industry, Government, and Academia

Tampa employers need a usable signal amid high application volume.
Professional and business services employ 288,800 people in the metro, and financial activities employ 142,400 (United States, Bureau of Labor Statistics, "Tampa").
The course's employer frame of regulation, reputation, and revenue (Chagal-Feferkorn, "Class 2") explains why one would join.
Signal supplies notice language for jobs under state AI laws, an accurate claim to make, and possible savings in recruiter hours, which the pilot measures.
Signals help less desirable firms most (Laschever and Weinstein 5), so mid-size employers have the most to gain.
The Tampa Bay Partnership, whose UpSkill Tampa Bay pilot promoted skills-based hiring, is one channel to them ("Workforce").
The cost to employers is reporting time, under an hour every two weeks by our estimate.

For government, CareerSource Tampa Bay serves job seekers and employers in Hillsborough and Pinellas counties (_CareerSource Tampa Bay_).
It announced that its Brandon-area center would close on 28 August 2026, leaving six centers (Dawson), which limits in-person capacity for phase 2.
Because USF operates Signal, its employer-side records are public records (see table 4).

In academia, Signal depends on Career Services, Bellini College, Student Accessibility Services, and the IRB.
Every Bellini student already belongs to tCAP, announced in September 2026 (Maready), which gives peer coaching a home.

==== Weather

Tampa Bay's weather is a direct risk to the pilot's timing.
USF closed all campuses for Hurricane Helene from 25 to 27 September 2024 ("USF Update on Hurricane Helene").
It closed them again for Hurricane Milton on 7 October 2024 and expected normal operations only on 21 October ("USF Update on Hurricane Milton").
So we adopt a storm rule for a live pilot in the same season.
If USF closes for a declared emergency, the expiring month's key stays valid and employer deadlines slip for the length of the closure, but never past the month-6 data cutoff.
Tokens already issued keep working, because Signal runs in a cloud region outside Florida and checking a code does not touch USF systems.
New sign-ins still depend on USF's login and Career Services staff.

=== Global, Economic, Environmental, Societal, and Other Relevant Contexts

==== Global

The template frames the global context through the United Nations' \#Envision2030 page, which notes that the Sustainable Development Goals rest on "leaving no one behind" (United Nations, "\#Envision2030").
Target 8.5 calls for "full and productive employment and decent work for all women and men, including for young people and persons with disabilities" (United Nations, "Goal 8").
Target 10.3 calls on countries to "ensure equal opportunity and reduce inequalities of outcome" (United Nations, "Goal 10").
The positive is a design that can travel with accessibility built in.
Signaling has already moved from economics to political science and medicine ("Signaling for Interviews"; "eJobs Job Market Signaling"; Alkhouri et al.), within the portability caution in Alternate Positions.
The negative is that identity-based systems exclude people without identity.
Just under 850 million people had no official proof of identity in 2021 (Clark et al.), and 2.2 billion remain offline (_Measuring Digital Development_).
So we anchor verification in institutions people already belong to, with non-biometric routes, and never require a signal for a normal application.

==== Economic

Signal's main economic benefit would be time.
A signal lets a recruiter find likely sincere applications without reading more of them, and it lets an applicant spend effort on fewer, better-chosen jobs, an expected benefit the pilot measures.
Search time is costly: the national median duration of unemployment rose to 11.5 weeks in September 2026 from 10.1 a year earlier (United States, Bureau of Labor Statistics, "Table A-12").
The negatives are cost shifting and drift.
Employers spend reporting time, and a project under budget pressure could sell extra signals, as LinkedIn does through Premium (Hutchinson).
The charter keeps Signal free to applicants, and any employer fee buys no visibility or data.

==== Environmental

Our verdict is that Signal's environmental effect is negligible and its direction uncertain.
Signal is a small web service with no model training, no blockchain, and no proof-of-work, so added servers, kept small by efficient hosting, are its main cost.
The possible saving is fewer AI-generated applications.
Google estimates that its median Gemini text prompt uses 0.24 watt-hours, a self-reported figure (Vahdat and Dean), and an outside estimate puts a typical ChatGPT query at roughly 0.3 watt-hours (You).
Suppose each of the pilot's roughly 750 signals replaced 10 AI-written applications at 0.3 watt-hours each.
The saving would be about 2.25 kilowatt-hours, too small to separate from Signal's own hosting energy.
So we claim no net environmental benefit.

==== Societal

For people entering work, the benefit is trust.
Only 26% of job candidates in a 2025 Gartner survey trusted AI to evaluate them fairly ("Gartner Survey Shows"), while a signal is information the applicant chooses to send.
Signal also never penalizes assistive writing tools.
That matters because the employment-population ratio, the share of a group with a job, was 22.8% for people with a disability in 2025 and 65.2% for people without one, 11-month averages not strictly comparable with other years (United States, Bureau of Labor Statistics, "People with a Disability").
The negatives are an advantage for insiders, a first-generation gap, signals coming to feel mandatory, and lost bargaining power.
Coaching, monthly expiry, the rule that no application is labeled unsignaled, and an onboarding warning reduce them, and table 3 measures them.

==== Other

Signal's security benefit is what it does not collect.
A competing product asks applicants for a selfie and a government ID ("Greenhouse and CLEAR"), while Signal holds neither and keeps no record linking students to jobs.
Its risk is that a verification layer is a target, so it is tested before launch, and a breach of personal information as Florida law defines it pauses issuance and triggers notice within 30 days (Fla. Stat. § 501.171(4)(a)).
Employers may also run AI tools on the signaled pool.
In a simulated audit, text embedding models used for resume screening favored White-associated names in 85.1% of cases (Wilson and Caliskan).
The only text a signal adds is a short code, the agreement bars filtering or scoring on it, and the unsignaled review rate checks compliance.

=== Relevant Ethical Codes

The Code of Ethics of the Association for Computing Machinery (ACM), the main professional society for computing, supports most of Signal's design and conflicts with parts of it.
Table 5 maps 14 principles from all three sections of the Code to Signal.

#figure(
  kind: table,
  caption: [ACM Code Principles Applied to Signal],
  table(
    columns: (1.0fr, 1.5fr, 1.4fr),
    table.header([Principle], [How Signal conforms], [How Signal could conflict]),
    [1\.1 Contribute to society and to human well-being], [Makes sincere interest visible again; first-generation outreach follows the Code's call to give the needs of "those less advantaged" increased priority ("ACM Code")], [Could widen gaps if people outside the pilot fall further behind],
    [1\.2 Avoid harm], [Less wasted effort for applicants and recruiters; refunds for jobs that close unreviewed], [Verification failures can lock real people out],
    [1\.3 Be honest and trustworthy], [The tag claims only checked enrollment; we state openly that transfers are possible], [Applicants may assume a signal guarantees review; a transferred signal misstates the sender],
    [1\.4 Be fair and take action not to discriminate], [The same three signals for every eligible person; a manual verification path], [Signals can favor insiders; any identity check can fail some groups more],
    [1\.6 Respect privacy], [No authorship checks, no biometrics, no record linking students to jobs], [Keyed hashes, graduate accounts, surveys, and outcome reports are still personal data],
    [2\.1 High quality in processes and products], [Built on studied mechanisms and published standards], [A launch with high verification failures would damage trust in a public gateway],
    [2\.3 Existing rules], [Table 4 and counsel review], [Unsettled law, such as the FCRA question, means we could be wrong],
    [2\.4 Professional review], [Penetration test, cryptography review, independent statistician, privacy and accessibility audits], [Reviews before launch can miss problems that appear in use],
    [2\.5 Evaluations and risks], [Error rates and impact ratios by group], [A small pilot can miss intersectional effects],
    [2\.6 Competence], [Counsel and faculty mentors cover the team's missing legal expertise], [Legal judgments between reviews are made by non-lawyers],
    [2\.9 Robustly and usably secure systems], [Keeps bots and reused tokens out with a login students already use], [Transfers remain possible; stricter checks would not be usably secure],
    [3\.1 Public good as the central concern], [Free for applicants by charter], [Pressure to sell extra signals],
    [3\.6 Care when modifying or retiring systems], [Account-bound mode built and consented in advance; retention schedule; handoff], [The switch would create new records about students],
    [3\.7 Care with systems that become infrastructure], [Published specification and audits; phase 2 widens access], [A flawed protocol that becomes a standard could lock in bias],
  ),
)
#table-note[_Note_: Principle labels are the Code's headings, some shortened.]

Five conflicts cannot be designed away, so each needs an argument for why it is necessary.
First, anonymous tokens make transfers possible, so a tag can misstate who sent a signal, which strains Principle 1.3.
We accept that because unlinkable tokens let Signal keep no record linking students to jobs.
That serves Principle 1.6's rule that "only the minimum amount of personal information necessary should be collected in a system" ("ACM Code").
Second, V1 excludes everyone without a USF account.
Principle 1.4 warns that "failure to design for inclusiveness and accessibility may constitute unfair discrimination," and Principle 3.7 asks for "policies for fair system access, including for those who may have been excluded" ("ACM Code").
A bounded, non-biometric pilot is what 10 graduates can build and test responsibly in six months, and the alternative that reaches everyone, an ID and selfie check, would exclude a different group.
So we keep the exclusion visible and widen access in phase 2.

Third, voluntary demographic surveys collect sensitive data that Principle 1.6 would have us avoid.
Without them, no one can tell whether verification or signals work worse for some groups, as Principles 1.4 and 2.5 require, so the surveys stay voluntary and separate from tokens.
Fourth, employer outcome reports collect hiring data, but without them nobody can tell whether employers ignore signals, so they carry codes, dates, and counts only.
Fifth, Principle 1.1 gives priority to the less advantaged, while Signal gives everyone the same three signals.
Weighting signals by background would require the sensitive data we avoid and would label students, so extra help comes through coaching.
Principle 2.9 adds that "in cases where misuse or harm are predictable or unavoidable, the best option may be to not implement the system" ("ACM Code").
We applied that to V2, which we did not build, and apply it to V1 through the triggers in table 6.

#figure(
  kind: table,
  caption: [Conflict Register: Reduce, Monitor, and Stop],
  table(
    columns: (1.0fr, 1.3fr, 1.1fr, 1.5fr),
    table.header([Risk (ACM principle)], [Reduce], [Monitor], [Stop or review trigger]),
    [Verification excludes eligible people (1.4)], [USF login for students; graduate accounts; manual path], [Failures at the issuer and in the manual-path log; groups from the voluntary survey], [Over 10% for any group of 30 or more, or a gap over 5 points, pauses that route until fixed; smaller groups go to the advisory board],
    [Signals cluster at a few employers (1.4)], [Show students where signals are clustering; coaching on where a signal carries weight], [Share of signals going to the 3 most-signaled employers], [Over 75% in a month: advisory board review and, if needed, a cap on signals each job can accept, shown to students before they spend one],
    [Identity data is kept longer or used for more than eligibility (1.6)], [Keyed hashes and counts; separate approved stores (table 2); USF's retention schedule], [Third-party privacy audit before launch and at the end], [Any identity-linked record outside its approved store or past its retention date pauses issuance (V2 only: any raw biometric data kept past 24 hours)],
    [Applicants avoid legitimate AI help out of fear (1.2)], [Onboarding says Signal does not check authorship and that employers set their own AI rules], [Onboarding and exit surveys], [Over 15% report avoiding assistive tools: onboarding is rewritten and retested],
    [Employers ignore signals (1.3)], [Publish review rates and response times; optional 10-day pledge; refunds for jobs that close unreviewed], [Share of signaled applications a person reviewed, from the biweekly reports], [An employer under 50% for two cycles in a row is paused; under 50% pilot-wide means redesign],
    [Employers reject, filter out, or skip applications without a signal (1.4)], [The agreement bans it; the portal never labels an application unsignaled; onboarding check of hiring-system rules], [Unsignaled review rate versus the employer's pre-pilot rate], [A drop of more than 5 points pauses that employer],
    [Signals are sold or given away (1.3)], [Terms ban transfers; single-use tokens and codes; monthly expiry], [Mismatch reports (a lower bound) and the anonymous exit survey], [Over 2% of redeemed signals in a month switches the pilot to account-bound signals],
    [First-generation students use fewer signals (1.4)], [Peer coaching that reaches first-generation students first; monthly expiry], [Self-reported signal use by first-generation status], [A gap over 15 points with 30 or more respondents adds a second coaching round; smaller groups go to the advisory board],
    [Breach of Signal's servers (2.9)], [Signal's own servers, with no identity vendor in V1; only keyed hashes, counts, and graduate sign-in data stored], [Penetration tests and security monitoring], [Any breach of personal information pauses issuance and triggers notice under the Florida Information Protection Act],
    [Pressure to sell extra signals (3.1)], [The charter bans charging applicants for signals], [Advisory board review of every revenue plan], [Any proposal to charge applicants for more signals is rejected],
  ),
)

The register follows the Responsible AI pillars from class (Chagal-Feferkorn, "Class 2").
Monitoring runs from launch through handoff (lifecycle).
The charter bans charging applicants, and an advisory board of a student, a disability services representative, an employer, a privacy expert, and a labor representative reviews any fee or design change (governance).
That board, outside counsel, and the IRB each review the design (cross-functional dialogue).
Alternate Positions states the strongest case against each choice (dialectics), and monthly gates can stop the pilot (progression, not perfection).
Each row also follows the course's advice on liability: think about who can be harmed, take measures to reduce the risk, and document them (Chagal-Feferkorn, "Class 8").
