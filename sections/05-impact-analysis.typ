#import "../template.typ": *

== Impact Analysis <sec-impact>

=== Local Impact

==== Demographics

Signal's first users live in a metro area of an estimated 3,418,895 people @census-tmapop.
In Hillsborough County, 19.7% of residents are foreign-born and 86,621 are veterans, in 2020 to 2024 survey estimates @census-quickfacts.
USF enrolled 49,875 students in fall 2025, 9.5% of them international @usf-factbook[pp. 5, 8].
It counted more than 4,300 first-generation students in 2023, an undercount because students report that status voluntarily @smith2023.
Bellini College graduates nearly 500 students a year @delamarter2025.

Bellini students and recent graduates are entry-level job seekers in a metro where unemployment ran above the national rate (see the #link(<sec-problem>)[Problem Description]).
A signal gives them a way to show local employers, who otherwise see only volume, which jobs they want most.
We expect that benefit and will measure it through review rates and response times.
The pilot leaves out veterans, workers without degrees, and USF students outside Bellini.
It also leaves out graduates of the area's other colleges, who apply to the same employers, and Societal below covers what a tag on someone else's application could cost them.
Phase 2 would bring in the rest of USF and then CareerSource Tampa Bay, which already runs veteran services @careersource-tb.

==== Industry, Government, and Academia

If the national vendor data in the #link(<sec-problem>)[Problem Description] hold in Tampa, local employers face the same high application volume and need a usable signal.
That is an assumption, and we have no Tampa employer's own figures yet.
The pre-pilot review rates collected in month 4 and the 24 recruiter interviews are the first local evidence, and we report them whether or not they match the national picture.
Professional and business services employ 284,800 people in the metro, and financial activities employ 142,200, in preliminary September 2026 figures @bls-tampa-eag.
An employer has three reasons to join: regulation, reputation, and revenue.
On regulation, Signal supplies notice language for jobs under state AI laws; on reputation, it gives the employer an accurate claim to make; on revenue, it may help recruiters reach interested applicants sooner, which we ask about in the recruiter interviews.
Because signals in an interview auction helped less desirable firms most @laschever2021[p. 5], mid-size employers may have the most to gain if that result carries over, and the Tampa Bay Partnership, whose UpSkill Tampa Bay pilot promoted skills-based hiring, is one channel to them @tbp-workforce.
Joining costs an employer some extra reading and reporting time, which we aim to keep under an hour a report.

On the government side, CareerSource Tampa Bay serves job seekers and employers in Hillsborough and Pinellas counties @careersource-tb.
It announced that its Brandon-area center would close on 28 August 2026, leaving six centers @dawson2026, which limits in-person capacity for phase 2.
Phase 2 does not rely on those centers at first: all USF students become eligible before the CareerSource route, which would need its own funding (see #link(<sec-support>)[Continuing Support]).
Because USF operates Signal, its employer-side records are likely public records (see @tbl-legal[table]), and employers are told so before they sign.

Inside the university, Signal depends on USF IT, the registrar, Career Services, Bellini College, and the IRB, and we would ask Student Accessibility Services to help with accessibility testing.
The approvals and letters of support we need from them are listed under Timeline.
Career Services carries the most of that work, during the pilot and after it, so the commitments table in the Development Plan puts a number of staff hours on what we ask of each office.
Every Bellini student already belongs to tCAP, announced in September 2026 @maready2026, and peer coaching can run through it.

==== Weather

The live pilot runs in hurricane season, and USF's recent history shows what that can mean.
USF closed all campuses for Hurricane Helene from 25 to 27 September 2024 @usf-helene.
It closed them again for Hurricane Milton on 7 October 2024 and expected normal operations only on 21 October @usf-milton.

A storm is the clearest example of a common-cause failure, one event that takes out several parts of a system at once.
Tokens already issued would keep working through a closure like these, and employers could still check codes, because Signal runs in a cloud region outside Florida and checking a code does not touch USF systems.
New sign-ins still depend on USF's login and Career Services staff, so a closure would put the pilot's timing at risk.
For that case we adopt a storm rule.
If USF closes for a declared emergency, the expiring month's key stays valid and employer deadlines slip for the length of the closure, but never past the month-6 data cutoff.

=== Global, Economic, Environmental, Societal, and Other Relevant Contexts

==== Global

The United Nations' \#Envision2030 page notes that the Sustainable Development Goals rest on "leaving no one behind" @un-envision2030.
Target 8.5 calls for "full and productive employment and decent work for all women and men, including for young people and persons with disabilities" @un-sdg8, and Target 10.3 asks countries to "ensure equal opportunity and reduce inequalities of outcome" @un-sdg10.
Signal's design is consistent with both targets.
Its users are students and recent graduates entering work, the young people that Target 8.5 names.
Every eligible person gets the same three free signals, in line with Target 10.3's call for equal opportunity.

Signaling has already moved from economics to political science and medicine @aea-signal @apsa-ejobs @alkhouri2025, and a design like Signal's could move again with these features intact, though the portability trap discussed in #link(<sec-alternates>)[Alternate Positions] applies to any such move.
The global risk is exclusion.
Systems built on identity checks shut out people who cannot prove who they are: just under 850 million people had no official proof of identity in 2021 @clark2022, and 2.2 billion remain offline @itu-facts-2025.
Signal therefore verifies people through institutions they already belong to, offers routes that use no biometrics, and never requires a signal for a normal application.

A second global risk is the issuer itself.
Scarce signals need one trusted body to say who is eligible, and in the pilot that body is a public university bound by FERPA and public records law.
Elsewhere the natural issuer could be a dominant job platform or a government agency, with its own reasons to charge for signals or to decide who counts as eligible.
A published specification cannot prevent that.
It can set out what we think an issuer owes, which is free signals, no biometrics, tokens it cannot trace, and published failure rates, so that anyone who adopts the design can be measured against that list.
International students are the global group inside our own pilot.
Signal treats them like every other Bellini student, and the tag says nothing about work authorization, which stays with the employer's own process.

==== Economic

Search time is costly.
The national median duration of unemployment was 11.9 weeks in October 2026, up from 11.5 weeks in September @bls-a12.
A signal lets a recruiter reach likely sincere applications sooner, and an applicant may spend more effort on fewer, better-chosen jobs, so Signal's main economic benefit would be timing.
Both effects are expectations; the recruiter interviews and the exit survey ask about them.

Part of the gain is only a transfer.
A recruiter's hours are fixed, so an earlier read for one application is a later read for another, and inside one employer's pile a signal moves attention without adding any.
A net gain has to come from better matches.
The model cited under #link(<sec-scarce>)[Why Scarce Signals Work] finds that signaling raises the number of matches @coles2013[p. 99], but that is theory, and a six-week pilot cannot confirm it.
The applicants most likely to pay for the transfer are the ones who cannot signal at all, and Societal takes them up.

Signal shifts some cost to employers, as extra reading and reporting time, which the pre-filled reports keep small.
A project under budget pressure could also start selling extra signals, as LinkedIn does through Premium @hutchinson2023.
Signal's charter keeps it free to applicants, and any employer fee buys no visibility or data.
A social cost-benefit analysis counts harms that money does not measure well, such as losing a job, and a student wrongly blocked by verification bears a cost of that kind.
That is why @tbl-metrics[table] counts those students directly instead of folding them into a dollar figure.

==== Environmental

Signal is a small web service that trains no models and uses neither a blockchain nor proof-of-work.
Its main environmental cost is added servers, kept small by efficient hosting.
The possible saving is fewer AI-generated applications, and we checked whether it amounts to anything.
Google estimates that its median Gemini text prompt uses 0.24 watt-hours, a self-reported figure @vahdat2025, and an outside estimate puts a typical ChatGPT query at roughly 0.3 watt-hours @you2025.
Suppose each of the pilot's roughly 750 signals replaced 10 AI-written applications at 0.3 watt-hours each.
The saving would be about 2.25 kilowatt-hours, too small to separate from Signal's own hosting energy.
Whether Signal saves or costs energy overall, the effect is negligible, and we claim no net environmental benefit.

==== Societal

Only 26% of job candidates in a 2025 Gartner survey trusted AI to evaluate them fairly @gartner-trust.
For people entering work, a signal is a different kind of thing from AI evaluation, because it is information the applicant chooses to send.
Signal also never penalizes assistive writing tools, which matters for people with a disability, whose employment-population ratio, the share of a group with a job, was 22.8% in 2025, against 65.2% for people without one, 11-month averages not strictly comparable with other years @bls-disability.

Signal carries societal risks as well. It could give insiders an advantage and leave first-generation students behind.
Coaching that starts with first-generation students and monthly expiry are meant to narrow that gap.
Signals could also come to feel mandatory, so the portal never labels an application unsignaled.
And a student who reveals a top choice could lose bargaining power at the offer stage, which onboarding warns about.
A warning is a thin protection, so coaching also covers negotiating after a signal, and if Signal continues, the first-year study asks students whether an offer came in lower than they expected.
@tbl-metrics tracks the first-generation gap in signal use and any drop in the review rate for unsignaled applications.

The people with the least say in the pilot are applicants who cannot get a signal, above all graduates of other colleges applying to the same Tampa Bay employers.
Next to a tagged application, theirs could read as less interested when the only difference is where they studied.
The tag is worded against that reading, since it says the applicant is an eligible Bellini student who chose this job, and employer onboarding says outright that a missing signal tells a recruiter nothing about interest.
The checks under #link(<sec-nofilter>)[Enforcing the No-Filter Promise] protect them as much as pilot students, and the unsignaled review rate, where harm to them would show, counts their applications too.
Scale limits the harm as well: about 60 signaled applications per employer over six weeks move few places in a pile.
What we cannot do is ask them.
We have no way to survey applicants outside USF, so this harm is measured only through employers' numbers.
The lasting fix is reach, because the published specification lets another college run its own issuer, and phase 2 widens ours.

==== Other

On security, Signal has less to lose than a competing product that asks applicants for a selfie and a government ID @greenhouse-clear, because Signal holds neither.
Any verification layer is still a target.
Signal is tested before launch, and a breach of personal information as Florida law defines it pauses issuance and triggers notice within 30 days @fla-stat-501-171[§ 501.171(4)(a)].

Employers may also run their own AI tools on the signaled pool, which Signal cannot see.
In a simulated audit, text embedding models used for resume screening favored White-associated names in 85.1% of cases @wilson2024.
A signal adds only a short code to the application, and the agreement bars filtering or scoring down an application for lacking one.
We check for filtering by tracking each employer's unsignaled review rate; we cannot see how an employer's own tool scores an application.

=== Relevant Ethical Codes

Most of Signal's design follows the Code of Ethics of the Association for Computing Machinery (ACM), the main professional society for computing, but parts of it conflict with the Code.
We checked Signal against 14 principles from all three sections of the Code (@tbl-acm[table]).

#figure(
  kind: table,
  caption: [ACM Code Principles Applied to Signal],
  table(
    columns: (1.0fr, 1.5fr, 1.4fr),
    table.header([Principle], [How Signal conforms], [How Signal could conflict]),
    [1\.1 Contribute to society and to human well-being], [Lets applicants show which jobs they want most; first-generation outreach follows the Code's call to give the needs of "those less advantaged" increased priority @acm-code], [Could widen gaps if people outside the pilot fall further behind],
    [1\.2 Avoid harm], [Earlier reads for interested applicants; refunds for jobs that close unreviewed], [Verification failures can lock real people out],
    [1\.3 Be honest and trustworthy], [The tag claims only that eligibility was checked and that the applicant, by their own statement, spent a limited signal on this job as a top choice; we disclose that transfers are possible], [Applicants may assume a signal guarantees review; a transferred signal misstates the sender],
    [1\.4 Be fair and take action not to discriminate], [The same three signals for every eligible person; a manual verification path], [Signals can favor insiders; any identity check can fail some groups more],
    [1\.6 Respect privacy], [No authorship checks, no biometrics, no record linking students to jobs in anonymous mode], [Keyed hashes, graduate accounts, surveys, and outcome reports are still personal data],
    [2\.1 High quality in processes and products], [Built on Privacy Pass and RFC 9474 and on signaling evidence from other job markets], [A launch with high verification failures would damage trust in a university service],
    [2\.3 Existing rules], [@tbl-legal and counsel review], [Unsettled law, such as the FCRA question, means we could be wrong],
    [2\.4 Professional review], [Penetration test, cryptography review, independent statistician, privacy and accessibility audits], [Reviews before launch can miss problems that appear in use],
    [2\.5 Evaluations and risks], [Verification failure rates and impact ratios by group], [A small pilot can miss intersectional effects],
    [2\.6 Competence], [Counsel and faculty mentors cover the team's missing legal expertise], [Legal judgments between reviews are made by non-lawyers],
    [2\.9 Robustly and usably secure systems], [Keeps bots and reused tokens out with a login students already use], [Transfers remain possible; stricter checks would not be usably secure],
    [3\.1 Public good as the central concern], [Free for applicants by charter], [Pressure to sell extra signals],
    [3\.6 Care when modifying or retiring systems], [Account-bound mode built and consented in advance; retention schedule; handoff], [The switch would create new records about students],
    [3\.7 Care with systems that become infrastructure], [Published specification and audits; phase 2 eligibility beyond Bellini], [A flawed protocol that becomes a standard could lock in bias],
  ),
) <tbl-acm>
#table-note[_Note_: Principle labels are the Code's headings, some shortened.]

Signal still conflicts with the Code in five places.
For each one we give the reason we accept it.

The first is honesty: anonymous tokens make transfers possible, which means a tag can misstate who sent a signal and strains Principle 1.3.
We accept that because in anonymous mode unlinkable tokens let Signal keep no record linking students to jobs, following Principle 1.6's rule that "only the minimum amount of personal information necessary should be collected in a system" @acm-code.

The second is inclusion, because the pilot is open only to Bellini students and recent graduates.
Principle 1.4 warns that "failure to design for inclusiveness and accessibility may constitute unfair discrimination," and Principle 3.7 asks for "policies for fair system access, including for those who may have been excluded" @acm-code.
A small, non-biometric pilot is what 10 graduates can build and test responsibly in six months, and the alternative that reaches more people, an ID and selfie check, would exclude a different group.
We name the groups the pilot leaves out and plan to extend eligibility in phase 2.

The third and fourth are about data. The voluntary demographic surveys collect sensitive data that Principle 1.6 would have us avoid.
We keep them, since without them no one can tell whether verification or signals work worse for some groups, as Principles 1.4 and 2.5 require, but they stay voluntary and separate from tokens.
Employer outcome reports collect hiring data too.
They are the only way to tell whether employers ignore signals, and they carry no applicant names.

The fifth is priority: Principle 1.1 puts the less advantaged first, while Signal gives everyone the same three signals.
Extra help comes through coaching instead, because weighting signals by background would require tying sensitive data to each student's signals and would label students. Coaches learn that a student is first-generation only if the student says so.

Principle 2.9 adds that "in cases where misuse or harm are predictable or unavoidable, the best option may be to not implement the system" @acm-code.
We applied it to the ID-and-selfie version, which we did not build, and we apply it to our own design through the triggers in @tbl-register[table].

#figure(
  kind: table,
  caption: [Conflict Register (Reduce, Monitor, and Stop)],
  table(
    columns: (1.0fr, 1.3fr, 1.1fr, 1.5fr),
    table.header([Risk (ACM principle)], [Reduce], [Monitor], [Stop or review trigger]),
    [Verification excludes eligible people (1.4)], [USF login for students; graduate accounts; manual path], [Failures at the issuer and in the manual-path log; groups from the voluntary survey], [Over 10% for any group of 30 or more, or a gap over 5 points: the route is fixed and retested, and until then people it fails are verified in person by Career Services; smaller groups go to the advisory board],
    [Signals cluster at a few employers (1.4)], [Show students where signals are clustering; coaching on where a signal carries weight], [Share of signals going to the 3 most-signaled employers], [Over 75% in a month: advisory board review and, if needed, a cap on signals each job can accept, shown to students before they spend one],
    [Identity data is kept longer or used for more than eligibility (1.6)], [Keyed hashes and counts; separate approved stores (@tbl-stores[table]); USF's retention schedule], [Weekly check of stores and retention dates by the security engineer; third-party privacy audit before launch and at the end], [Any identity-linked record outside its approved store or past its retention date pauses issuance],
    [Applicants avoid legitimate AI help out of fear (1.2)], [Onboarding says Signal does not check authorship and that employers set their own AI rules], [Onboarding and exit surveys], [Over 15% report avoiding assistive tools: onboarding is rewritten and retested],
    [Employers ignore signals (1.3)], [Publish review rates and response times; optional 10-day pledge; refunds for jobs that close unreviewed], [Share of signaled applications a person reviewed, from the outcome reports], [An employer under 50% for two reports in a row, as the participation agreement counts them, is paused; under 50% pilot-wide means redesign],
    [Employers reject, filter out, or skip applications without a signal (1.4)], [The agreement bans it; the portal never labels an application unsignaled; hiring-system rules checked at onboarding, at the midpoint, and after any pause], [Unsignaled review rate versus the employer's pre-pilot rate, which can show skipping; same-day rejections; students' reports of their own unsignaled applications; a rejection after a read stays invisible], [A drop past the @tbl-metrics[table] threshold pauses that employer],
    [Signals are sold or given away (1.3)], [Terms ban transfers; single-use tokens and codes; monthly expiry], [Mismatch reports (a lower bound), rejected reuse attempts, public sale listings, and a randomized-response question in the anonymous exit survey], [Mismatch reports past the @tbl-metrics[table] threshold switch the pilot to account-bound signals],
    [First-generation students use fewer signals (1.4)], [Peer coaching that reaches first-generation students first; monthly expiry], [Self-reported signal use by first-generation status, in a short anonymous poll at the end of August and in the exit survey], [A gap over 15 points with 30 or more respondents adds a second coaching round; smaller groups go to the advisory board],
    [Breach of Signal's servers (2.9)], [Signal's own cloud deployment, with no identity vendor; only the records in @tbl-stores[table] stored], [Penetration tests and security monitoring], [Any breach of personal information pauses issuance and triggers notice under the Florida Information Protection Act],
    [Pressure to sell extra signals (3.1)], [The charter bans charging applicants for signals], [Advisory board review of every revenue plan], [Any proposal to charge applicants for more signals is rejected],
  ),
) <tbl-register>

The register is also how we answer the ACM's CARE questions, which walk a project through four stages: consider, analyze, review, and evaluate.
We considered who is affected in the impact sections above, including the people the pilot leaves out.
We analyzed which rights and which parts of the Code are in play in @tbl-acm[table].
We reviewed the alternatives and their mitigations in #link(<sec-alternates>)[Alternate Positions], where the ID-and-selfie version and bidding lost.
The last stage asks how the chosen alternative will be monitored, and @tbl-register[table] is that answer: every row names what we watch, the point at which we act, and the action, which ranges from a second round of coaching to pausing Signal.

The register also follows five pillars of responsible AI.
For the lifecycle pillar, monitoring runs from launch through handoff.
Governance comes from the charter, which bans charging applicants, and from an advisory board of a student, a disability services representative, an employer, a privacy expert, and a labor representative, which reviews any fee or design change.
Cross-functional dialogue happens when that board, outside counsel, and the IRB each review the design.
#link(<sec-alternates>)[Alternate Positions] sets out the main objections to each of our choices, as the dialectics pillar asks, and because monthly gates can stop the pilot, the plan follows the last pillar, progression over perfection.
Each row also applies three steps that limit liability: think about who can be harmed, take measures to reduce the risk, and document them.
