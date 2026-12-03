#import "../template.typ": *

= Proposed Solution <sec-solution>

== Description

USF operates Signal.
The grant goes to USF with a Bellini College faculty member as principal investigator, and the 10 graduates build and run Signal as a USF project; we plan for Career Services and Bellini College to take it over after the grant, if they agree (see #link(<sec-support>)[Continuing Support]).
Signal has three parts: an issuer that gives each eligible person three signals a month, a redemption service that turns a signal into a one-time code for one job, and an employer portal that checks codes.

=== How Signal Works

A signal tells the employer that an eligible Bellini College student or recent graduate chose this job as one of up to three top choices that month among participating employers.
In its normal mode nothing else about the applicant travels with it. Signal checks the eligibility and the limit; the choice of job is the applicant's own statement.

Each month the student signs in with USF single sign-on, the university login students already use.
With the student's consent, the login service tells the issuer whether the student is enrolled in Bellini College; recent graduates use a Signal account instead (see Pilot Scope).
The app then collects three signals, digital tokens that prove they are valid without saying who holds them.

When applying to a participating employer, the student turns one signal into a 10-character code that works once and only for that job.
Employers add an optional "Signal code" question, which hiring systems such as Greenhouse support as a custom question @greenhouse-custom-question.
Employers without an applicant tracking system, the software that receives and sorts applications, get the code in the application email.
A recruiter uploads the code column to the employer portal, which shows "Top choice: eligible Bellini student or recent graduate (status checked by USF)" for each valid code, with the month it counts toward, and marks it used (see @tbl-flow[table] and @fig-screens[figure]).

#figure(
  kind: table,
  caption: [A Signal from Start to Finish],
  table(
    columns: (1.0fr, 2.3fr, 1.7fr, 1.8fr),
    table.header([Step], [What the student does], [What the employer sees], [What Signal records]),
    [1\. Get signals], [Signs in once a month (USF login, or a Signal account for recent graduates and manual checks); the app collects three tokens], [Nothing], [A count of tokens issued that month against a keyed hash of the USF ID],
    [2\. Attach one], [Picks the job in the app and enters the one-time code in the "Signal code" question or the application email], [Nothing yet], [The spent token, job, employer, and day, with no identity],
    [3\. Check it], [Nothing], [After uploading the code column: "Top choice: eligible Bellini student or recent graduate (status checked by USF)," with its month], [That the code was used],
    [4\. Report], [Sees each employer's review rate and median response time], [Uploads a short outcome report every week], [Counts of reviews, mismatches, responses, and interviews],
    [5\. Refund if needed], [For a job that closed unreviewed, or a code still unchecked when its employer was paused, the app trades its receipt for one new code at another job], [Nothing], [That the code was voided and replaced],
  ),
) <tbl-flow>

Unused signals expire at the end of the month.
Normal applications stay unlimited, and a signal works at any participating employer.
Students agree not to sell or give signals away.
Signal does not screen for fraud, detect AI writing, assess qualifications, rank applicants, or guarantee a review, and it never sends employers biometrics or ID images.

#mock-screens() <fig-screens>

=== Why Scarce Signals Work and How Signal Differs <sec-scarce>

Scarce signals are a borrowed idea.
In the economics PhD market, applications with a signal led to interviews 31.5% of the time, against 24.7% without one, though the authors say their design "cannot prove" the signal caused the difference @coles2010[pp. 197-98].
A theoretical model finds that signaling makes workers better off and raises the number of matches, with an unclear effect on employers, and that it "adds the most value for balanced markets" @coles2013[p. 99].
The American Political Science Association piloted signaling in 2024 and now allows up to three signals @apsa-ejobs.

Medical residency shows the limits.
In the 2023 to 2024 orthopaedic surgery cycle, 96.7% of 1,492 applicants used all 30 of their signals.
Whether that cut volume is contested.
One review counts about 86 applications each, with a median interview rate of 24.4% at signaled programs and 0.92% at others @alkhouri2025.
NRMP researchers' slides show average orthopaedic applications falling from 86 in 2022 to 45 in 2025 @byrd2025.
Signals also pile up at some programs @pletcher2022, which is why we keep signals few and measure where they go.
And because signals in the interview auction were "most valuable for less desirable firms trying to hire high desirability applicants" @laschever2021[p. 5], we will recruit mid-size and lesser-known employers alongside the best-known names.

The other way to put a cost back is to charge for each application, and that approach has been tried.
Charging senders a computing cost per message was proposed against junk mail @dwork1993[p. 139], but Laurie and Clayton concluded that this "proof-of-work" approach "will not be a solution to the problem of spam," because a cost high enough to stop spammers also blocks legitimate senders @laurie2004[p. 1].
So Signal limits signals per person.
A per-person limit needs a central authority that vouches for each identity, or one person can pose as many @douceur2002[p. 251].
In the pilot the university plays that role.

We are not the first to let applicants flag interest.
Greenhouse's Dream Job lets candidates mark one application a month for free @greenhouse-dream-job.
By July 2026 its chief executive put Dream Job applications at "nearly half a million" and said those candidates were hired at roughly five times the rate of others @royle2026.
That is a company claim that does not control for who chooses to flag.
Greenhouse also offers Real Talent, a suite that includes a check by the identity company CLEAR comparing a selfie with a government ID @greenhouse-clear @greenhouse-release-notes.
LinkedIn lets paying Premium members mark openings as a top choice @linkedin-premium, up to three a month at its 2023 launch @hutchinson2023.

Unlike Dream Job, Signal works on any hiring system and gives three signals a month instead of one.
It is free, where LinkedIn's top-choice flag requires Premium.
It asks for no selfie or ID, which Real Talent's CLEAR check uses.
And it publishes employers' review rates and our own verification failure rates by group, which a vendor has little reason to do.

=== Technical Design, Privacy, and Security

==== Anonymous Tokens

Signal's privacy comes from blind signatures.
The student's app disguises each token, the issuer checks eligibility and signs it, and the app removes the disguise.
The signature still checks out, but the issuer never saw the token, so it cannot be traced to a student.
A rough comparison is a notary who stamps a sealed envelope: the stamp is real, and the notary never read what was inside.

Signal follows Privacy Pass, an anonymous-token design from the Internet Engineering Task Force, which sets Internet standards @rfc9576 @rfc9577 @rfc9578.
It uses blind RSA signatures, a standard public-key method, from Request for Comments (RFC) 9474 @rfc9474.
The Privacy Pass working group lists open-source implementations in Go, Rust, and TypeScript, built against draft versions @privacypass-drafts.
With those implementations available, the outside cryptography review in month 4 targets the parts we write ourselves: binding tokens to job codes, key rotation, and the spent-token list.

To fit six months, we cut scope.
The pilot includes no live integrations with hiring software, no biometric check, and no second credential format.
Each month of the plan ends in a go or no-go gate (see @tbl-timeline[table] under #link(<sec-timeline>)[Timeline]).
The team's three backend engineers build the issuer and redemption service in month 2, and that month's gate requires tokens to issue and redeem correctly in test.

==== Protection from Signal's Own Operator

Cryptography protects students from employers and outsiders.
Protection from Signal's own operator rests on design and policy, because USF runs both services.
The Privacy Pass architecture warns that in this setup, unlinkability requires that issuance and redemption "be separated over time" @rfc9576[sec. 4.1].
To keep them apart, the app collects all three tokens at the month's first sign-in, they can be spent from the next day on, and the redemption service keeps no internet (IP) addresses and only day-level dates.
The two services also use separate databases and service accounts.
Each month's public key is published so every app can confirm it got the same key, and the third-party privacy audit checks all of this.
As a result, in its normal, anonymous mode Signal keeps no record linking a student to where they signaled.

==== What Each Part Stores

The issuer keeps each USF ID only as a keyed hash, a one-way scramble whose key is stored apart from the database, and counts tokens against it across every sign-in route to hold each person to three a month.
The redemption service records each spent token until that month's key expires (or longer, if the retention schedule requires) and rejects reuse, which means one token yields one live code at a time.
Codes are single-use, bound to one job, checked only against the employer's own jobs, and limited in failed attempts.
When the app makes a code it also keeps a private receipt for refunds, and the redemption service stores only a hash of it.
Key rotation is how unused signals expire.

The keyed hash is de-identified, and anyone with the key and a list of USF IDs could re-link records.
Removing an identifier is different from removing it irreversibly, and stored data gets out through leaks and court orders.
The government generally obtains stored data with a warrant, but the separations described above mean that in anonymous mode no stored record links students to jobs, so there is nothing of that kind to hand over.
In @tbl-stores[table] we answer four questions about exposure (who sees the information, what details, in what context, and for how long) for each part of Signal.

#figure(
  kind: table,
  caption: [What Each Part of Signal Keeps],
  table(
    columns: (1.0fr, 2.2fr, 1.7fr, 1.8fr),
    table.header([Part], [What it keeps], [Who sees it, in what context], [How long]),
    [Issuer], [A keyed hash of each USF ID and the count of tokens issued each month, with no times], [Signal operators inside USF, only to enforce three a month], [USF's records retention schedule, then deleted],
    [Signal account (recent graduates and manual checks)], [A keyed hash of the USF ID, the graduation date if there is one, and a phone number or personal email for one-time sign-in codes], [Career Services and the issuer, only to confirm eligibility], [Eligibility ends 12 months after graduation; records follow the retention schedule],
    [Redemption service], [Spent tokens for the month; job, employer, day, and code status; a hash of each code's receipt; no identity or IP address], [Signal operators; each employer sees only its own codes; likely public records (@tbl-legal[table])], [Spent tokens deleted when the month's key expires, if the retention schedule allows; the rest kept for the pilot report],
    [Verification logs], [Failed sign-ins and manual-path requests, with the reason; contact details only with consent], [Career Services and the evaluation researcher], [USF's records retention schedule],
    [Account-bound records (only after a switch)], [The student's account, application email, job, and day], [Signal operators and, for its own jobs, the employer, to catch transfers], [USF's records retention schedule],
    [Employer outcome reports], [Codes, dates, counts, and yes or no answers; no names], [Signal operators; the published rates are public and the rest likely is (@tbl-legal[table])], [Kept for the pilot report, as the retention schedule allows],
    [Employer portal tag], ["Top choice: eligible Bellini student or recent graduate (status checked by USF)," with its month], [The employer, for that one job], [Used only for that hire under the participation agreement],
    [Survey and incentive records], [Voluntary survey and poll answers, including demographics; names for incentive payments, kept apart from answers], [The evaluation researcher; never linked to tokens], [As the IRB protocol and the retention schedule set],
    [Consent records], [Each student's signed consent], [Career Services and the IRB], [USF's records retention schedule],
  ),
) <tbl-stores>

Signal collects no ID documents or biometrics.
Identity-linked records are kept only as long as USF's records retention schedule requires and then deleted, and the outside counsel we budget for confirms that schedule, including whether it lets us delete spent tokens, by the month-2 gate.
The app and portal aim to meet the Web Content Accessibility Guidelines (WCAG) 2.2 at level AA, above the 2.1 level the ADA web rule requires of USF (see @tbl-legal[table]).
Career Services offers a manual verification path for anyone who cannot complete the USF login; it ends in a Signal account tied to the same hashed USF ID, so the limit of three still holds.

==== What Signal Cannot Stop

Signal keeps bots and invented accounts from obtaining signals, because each signal starts with a USF login, a checked graduate account, or a manual check, and it blocks token and code reuse.
It cannot stop a real student from giving or selling a signal.
In anonymous mode a seller cannot be identified, which limits enforcement to voiding a code and switching modes.
An outsider using a signal produces a mismatch between tag and application, which the participation agreement requires the employer to flag in its outcome report.
A Bellini student who is not job hunting can pass signals to another Bellini student with no mismatch at all.
That makes the mismatch rate a lower bound, and an anonymous exit survey asks about transfers.

==== Measuring Misuse Without Identifying Anyone <sec-misuse>

Anonymity and enforcement pull against each other here, so we measure misuse for the pilot as a whole and never for a single student.
Five measures do that, and none of them needs to know who holds a token.

The first is the mismatch report.
For each code the employer answers yes or no to whether the applicant fits the tag, so Signal learns that a code was misused without learning who received it or who used it.
The second is what the two services already count: tokens issued, codes made, codes checked, and the reuse attempts and wrong-code guesses the redemption service rejects.
A run of rejected reuse shows someone trying to spend a signal twice, and the count carries no identity.
The third is a weekly search for signals or codes offered for sale, done by the security engineer, who reads public posts only and joins no private groups.
The fourth is the month-4 simulation, which shows in advance what each mode can and cannot catch.

The fifth is for the transfer that leaves no mismatch, one Bellini student handing a signal to another.
Only the students know about it, and people under-report a banned act even in an anonymous survey.
So the exit survey asks about transfers by randomized response, a survey method built for questions people avoid answering @warner1965.
We use a forced-answer version.
A random draw on the respondent's own device, which the survey does not record, tells three respondents in four to answer truthfully and the fourth to answer yes whatever the truth is.
No single yes says anything about the person who gave it.
The share of yes answers across the pilot does: subtract one quarter and divide by three quarters, and the result estimates the share who gave or received a signal.
The method is coarse.
With about 250 respondents the estimate is good to within roughly eight points either way, enough to tell rare from common and no finer, so we report it with that range and set no threshold on it.

These measures can show that misuse is happening and roughly how much.
They cannot name anyone, and neither can we.
The issuer never saw the tokens it signed, so nothing collected in anonymous mode can be unmasked later, by us or under a court order.
The one measure that costs anonymity is the switch described next, and it reaches only signals collected after students are told.

If mismatch reports pass 2% of redeemed signals in a month, and number at least 10, the pilot switches to account-bound signals, which the student attaches by signing in and which are tied to the email on the application.
In that mode the portal shows the recruiter the email the signal is bound to, and a code on an application from a different email is marked and voided.
Signals are collected monthly, so a switch in August would take effect with September's signals, and one in September would only shape the next pilot.
Account-bound mode exposes most transfers, but it tells Signal where each student signaled, which is the record we designed the tokens to avoid.
The switch is built in month 3 and tested in month 4.
The consent form and IRB protocol describe both modes from the start, so students have already consented to either one and a switch needs only notice. Results are reported by mode.
Students hear about a switch before it happens, it covers only signals collected after it, and anyone who does not want to be linked can stop using Signal and keep applying as usual.
That is how the switch stays inside the rights limit in #link(<sec-position>)[Group Position]: it links no one who did not agree to it.

=== Pilot Scope and Employer Participation Agreement

==== Who Takes Part

The pilot is open to enrolled Bellini College students, undergraduate and graduate, who are 18 or older, and to Bellini graduates from the past 12 months.
Phase 2, if the pilot earns it (see #link(<sec-support>)[Continuing Support]), extends Signal to all USF students and then to CareerSource Tampa Bay.
Recent graduates use a Signal account, because USF has closed alumni email accounts one year after a student's final semester since December 2023 @usf-alumni-m365 and USF does not publish whether alumni keep single sign-on.
The graduate account means the design does not depend on the answer.
Career Services confirms the degree in the registrar's record and sends a one-time sign-in code to the phone number or address on that record, the non-biometric pathway in NIST's identity-proofing guidelines @nist-800-63a[sec. 4.2.6].
We ask USF IT and the registrar to approve every sign-in route in month 1, and need their answers by the month-2 gate.

We will recruit 400 students and plan for 250 who send at least one signal, about 750 signals in all, through Career Services and the Tech Career Advancement Program (tCAP), which every Bellini student joins automatically @maready2026.
The live window covers two monthly allotments, so those 250 students could send up to 1,500 signals, and we plan for half of that.
Even a student who spends all six can reach at most six of 12 employers, so there is still a choice to make.
On the employer side, we will recruit 12 Tampa Bay employers hiring for entry-level jobs and internships, on at least three hiring systems, including one with no applicant tracking system.
Our target partners are ReliaQuest and Raymond James.
Neither has been contacted, though both recruit at USF @delamarter2025 @usf-cse-raymond-james, and we do not count either as committed.
The tCAP program, "developed with industry partners" @maready2026, is our channel to mid-size employers.
With an April 2027 start, the live pilot runs from early August to mid-September 2027, after the Colorado and California rules take effect (see @tbl-legal[table]).

==== What Employers Agree To

Employers sign a one-page participation agreement.
It lets them review signaled applications first, but it bars them from rejecting, filtering out, scoring down, or skipping an application because it lacks a signal, and at onboarding they show us that no hiring-system rule screens on the code (see #link(<sec-nofilter>)[Enforcing the No-Filter Promise]).
They also agree to list only open jobs.

A signal buys the applicant an earlier read and a better chance of one, on top of the employer's usual reading.
The recruiter's pile stays the same size.
About 750 signals across 12 employers is roughly 60 each, or 10 a week over six weeks, and an employer that reads fewer than half of them, or fewer of the rest than before, is paused under the #link(<sec-pauses>)[rules below].
The cost falls on applications without a signal, which can lose their place in line.

==== Weekly Reports, Pauses, and Refunds <sec-pauses>

Every week of the live pilot each employer uploads a spreadsheet of codes, dates, counts, and yes or no answers, with no applicant names.
It lists every code made for that employer's jobs, and a code still unchecked after a week counts as unreviewed, so ignoring signals shows up as a low rate.
Some codes may be made and never sent, which lowers the rate, so the pause rule's bar of half should be read with that in mind.
For each code the spreadsheet shows whether a person reviewed the application, whether the applicant matches the tag, the first response date, and any interview, plus totals and median days to first response for unsignaled applications and a note of which jobs have closed.
At onboarding, before any student holds a signal, the employer supplies its review rate for similar jobs. One without records counts its applications and reviews during month 4 instead, and an employer with neither does not go live.
The portal pre-fills each report, and we aim to keep the work under an hour a report.
An optional pledge to answer signaled applications within 10 business days earns a badge students can see.

In return, Signal publishes each employer's review rate and median response time every week, so students can see which employers act on signals.
An employer is paused if it misses two reports in a row, if it reviews fewer than half of its signaled applications for two reports in a row (with at least 10 across the two), or if its unsignaled review rate falls more than five points below its pre-pilot rate (counting at least 100).
An application counts once it is a week old, so employers have time to read it.
Pausing is the only penalty, and a pause ends when the employer fixes the problem.
A refund (@tbl-flow[table], step 5) issues no new token and needs no identity link, because only the student's app holds the receipt; the employer sees just the code.
The new code keeps the original signal's month, which the portal shows, so it still counts as one of that month's three. Signal does not record which old code a new one replaced.
Onboarding also warns students that revealing a top choice could weaken their bargaining position at the offer stage.

==== Enforcing the No-Filter Promise <sec-nofilter>

The promise not to filter is the part of the agreement Signal can see least, because the reading happens inside the employer's own hiring software.
We enforce it in four layers, starting with what we can prevent and ending with what we can only detect.

First, Signal gives a filter as little as possible to work with.
The portal shows a tag only for a code the recruiter uploads, and it never lists a job's applicants or marks one as unsignaled.
The one field a hiring-system rule could key on is the optional "Signal code" question, which most applicants leave blank.

Second, we check the rules on that field.
At onboarding the employer's hiring-system administrator shows our integrations engineer the automatic rules on each pilot job, meaning its knockout questions and its auto-reject and auto-advance rules, by screen share or export, and we record that none refers to the code question.
We repeat the check at the midpoint of the live window and after any pause.
An employer with no applicant tracking system has no such rules, so its recruiters confirm in writing that they do not sort the inbox on the code.

Third, the weekly report carries two numbers that move if someone filters anyway.
One is the unsignaled review rate against the employer's pre-pilot rate, which already triggers a pause.
The other is the share of unsignaled applications rejected within one day of arriving, the usual mark of an automatic rule.
Employers supply it with the pre-pilot review rate, so there is a baseline, and a share more than five points above that baseline sends us back to recheck the employer's rules that week.

Fourth, we check the employer's word against the students'.
Pilot students also apply to participating employers without a signal, since six signals cannot cover 12 employers.
The end-of-August poll and the exit survey ask, for each participating employer, whether the student applied with or without a signal and how many days the first answer took.
That gives a student-reported wait for unsignaled applications at each employer, to set beside the median the employer reports.
A student-reported median more than five days longer than the employer's, with at least 30 reports, goes to the advisory board, and we recheck that employer's rules.
Smaller counts go to the board without a threshold.
The app also has an anonymous form for a student who is told that a signal was expected.
This layer covers pilot students only.
Applicants from other schools cannot be surveyed, and the first three layers are what protect them.

Pausing stays the only penalty, but a pause for filtering is visible.
The student app shows the employer as paused and gives the reason, and because USF operates Signal, the record is likely public (@tbl-legal[table]).
The pause ends only after the rules recheck passes and the employer files one clean report.
A second pause for the same reason lasts until the advisory board lifts it.
Students whose codes sat unchecked at a paused employer get the refund in @tbl-flow[table].

One kind of filtering stays out of reach.
A recruiter who opens an unsignaled application and rejects it for lacking a signal leaves no trace in any of these numbers.
We cannot see it, and onboarding tells students so.

=== Hardest Problems and Backup Plans

Eleven problems could stop the pilot, and each has a backup.
The first six are approvals and sign-ups we do not control.
No live pilot starts without IRB approval.
If USF IT has not approved single sign-on and the data release, or the registrar the student-records (FERPA) route, or Career Services its part in the checks, or if counsel has not signed off on our position under the Fair Credit Reporting Act (FCRA) and on employment-agency status (see #link(<sec-legal>)[Legal Compliance] for all three), by month 2, we fall back. The fallback is a simulation with virtual applicants and employers (described under Measuring Progress) plus, if the IRB allows it, a usability study. The same fallback applies if fewer than eight employers on two hiring systems sign by month 3.

The next four are about behavior once the pilot is live.
We pause employers who ignore signals, and if fewer than half of signaled applications are reviewed pilot-wide, we redesign the employer side.
The manual path opens on the first day in case verification fails some group.
Students may hold back before fall classes, so outreach starts in month 4. We report students who collect signals, codes made, and an exit-survey estimate of active users against the 250 we plan for. If fewer than 125 students collect signals or fewer than 250 codes are made, we report the pilot as a usability study.
Transfers past the 2% trigger switch the pilot to account-bound signals.

The last problem is that funding ends with the grant, and #link(<sec-support>)[Continuing Support] sets out the plan for after it.

Two principles of risk analysis shaped this list.
A risk estimate can go wrong by assuming perfect human behavior, so most backups fire on a missed approval or on a number we collect, without waiting for someone to speak up; the manual path and outreach run from the start. Some of those numbers come from employers, so the report asks about every code, and a missed report is itself a trigger.
And failures that share a cause do not happen one at a time.
The login, the registrar, Career Services, and the IRB are all USF, so a single slow quarter at the university could delay all four.
That is why every approval request is filed in month 1 and why the simulation, the core of the fallback, needs none of them.

=== Measuring Progress: Benchmarks of Success and Failure

We judge the pilot on 11 measures, each with a target and a failure threshold (see @tbl-metrics[table]).

#figure(
  kind: table,
  caption: [Pilot Metrics, Targets, and Failure Thresholds],
  table(
    columns: (2.2fr, 1.0fr, 1.5fr),
    table.header([Metric], [Target], [Failure threshold]),
    [Signaled applications a person reviewed], [Over 75%], [Under 50%],
    [Review rate and median days to first response, signaled versus unsignaled applications at the same employers (descriptive)], [Reviewed at least 10 points more often, or answered at least 2 days sooner], [Under 5 points and no sooner: no evidence that signals changed employer behavior],
    [Median days to first response on signaled applications], [Under 7], [Over 14],
    [Eligible people who try and cannot get verified (issuer and manual-path logs; a lower bound)], [Under 5%], [Over 10% for any group of 30 or more, or a gap over 5 points (@tbl-register[table] action)],
    [Transfer mismatch reports (a lower bound)], [Under 1% of redeemed signals], [Over 2% in a month, with at least 10 reports],
    [Signals going to the 3 most-signaled employers], [Under 50%], [Over 75% in a month],
    [Share of a student's applications to participating employers that carried a signal (exit-survey median)], [Under 50%], [Over 80%: signals are not scarce, so phase 2 lowers the cap],
    [Gap in signal use, first-generation versus other students (self-reported)], [Under 10 points], [Over 15 points with 30 or more respondents (second coaching round)],
    [Review rate for unsignaled applications versus the employer's pre-pilot rate], [No drop], [Drop of more than 5 points, counting at least 100 applications],
    [Employer outcome reports filed on time], [Over 90%], [Under 75%],
    [Simulation security tests: requests without a valid login, duplicate token requests, reused tokens and codes], [All rejected], [Any accepted],
  ),
) <tbl-metrics>
#table-note[_Note_: Group comparisons apply only to groups with at least 30 survey respondents; smaller groups are reported as counts and reviewed by the advisory board, five members described under Relevant Ethical Codes. Signal use by group comes from the survey, because Signal does not link signals to people, and employer figures are self-reported but compared with the codes made for its jobs and the codes it checks in the portal. The unsignaled figures rest on the employer's word, and the only check on them is what pilot students report about their own unsignaled applications (see Enforcing the No-Filter Promise). The comparison of signaled with unsignaled applications uses only codes an employer checked, since codes that were never sent would bias it. Leaving out codes an employer ignored tilts it the other way, so the comparison counts in Signal's favor only if at least half of all codes made were also reviewed. The share of applications that carried a signal tests scarcity, since a share near 100% would mean a signal tells employers little about which jobs a student wants most; a student who finds only a few suitable jobs among 12 employers will score high for that reason alone, so we read it next to total applications. Recruiter time comes from the recruiter interviews and applications sent per student from the exit survey; both are reported without a threshold. Thresholds are tripwires for action, and we make no statistical claim from them.]

Before real students use Signal, a month-4 simulation runs 10,000 virtual applicants and 100 virtual employers through it, with bot swarms, shared accounts, and reused and transferred codes.
With a test login in place of USF's, it tests Signal's own limits, single-use tokens and codes, load, and whether an insider with server logs could link sign-ins to signals.
It can show that anonymous mode accepts a transferred code and that account-bound mode exposes one, but it cannot test USF's login, real employer behavior, or how often students will transfer signals.

The number a funder most wants is interview lift, meaning how many more interviews a signaled application earns, and six months cannot deliver it.
We treat it as a hypothesis.
About 750 signaled applications, at a baseline interview rate we assume to be 3% to 5%, cannot separate a modest lift from noise.
Hires, which take about two months in Greenhouse's vendor data @hire-standard[p. 6], fall mostly after the pilot.
For those reasons we report interview rates descriptively at month 6 and test the hypothesis in the first full academic year, if Signal continues, with an analysis plan registered in advance.
Even then, students signal the jobs they fit best, so the comparison shows an association, like Greenhouse's five-times figure, unless employers begin seeing tags in a randomly assigned order.
Six months can show whether employers act on signals at all.
If signaled applications are neither reviewed at least five points more often nor answered sooner than unsignaled ones at the same employers, we will report no evidence that signals changed employer behavior and will not recommend continuing.
If that test passes but fewer than half of all codes made were reviewed, the comparison does not count in Signal's favor, and we would recommend continuing only with a redesigned employer side. A larger gap would still be an association, for the same reason.

Because overall accuracy can hide gaps between groups, we report verification in two directions: eligible people wrongly blocked, by group, and ineligible sign-ups wrongly admitted, as a test result without groups.
We count people wrongly blocked at the issuer and in the manual-path log, and with consent, Career Services contacts students who fail. A student who fails at USF's own login and never asks for help appears in neither, so the count is a lower bound.
We test wrongful admission in the simulation, with its test login, and Career Services rechecks graduate accounts at the end to catch processing mistakes.
An error in USF's own enrollment data would pass through the login unseen, and we cannot measure that.
Group breakdowns come from the voluntary survey, which Career Services also offers to people who fail, and results for groups under 30 are directional.
No single fairness measure fits every decision @abuelyounes2020[p. 2].
We look for equal failure rates in verification and measure the usage gap in signals, but we set no outcome quotas for employers.

Next to each gap we report the impact ratio, one group's rate divided by the highest group's, where under four-fifths is the usual warning sign. For verification the ratio uses success rates.
Federal guidelines use that ratio as a rule of thumb @cfr-29-1607-4, though the Equal Employment Opportunity Commission (EEOC) listed them for rescission @ogletree-eeoc-agenda.
On 16 October 2026 the EEOC sent a final rule rescinding their interpretive portions for White House review, with an effective date expected in January 2027 @kelly2026.
The rule was still under review on 19 November 2026 @oira-ugesp.
We keep the ratio as a warning sign whether or not a federal guideline endorses it.

=== Legal Compliance <sec-legal>

Most hiring and privacy law regulates employers and decision tools.
Signal is neither, but several laws still reach it.
@tbl-legal assumes that USF operates Signal, with statuses current as of 19 November 2026.
It starts with the questions most likely to decide whether Signal can run, the FCRA and discrimination law (including employment-agency status), then the other rules that reach a USF pilot, and ends with laws that reach only some jobs, other designs, or no part of the pilot.
Technology's harms can be limited in five ways: market forces, voluntary standards, policy measures, rules set in advance (ex-ante legislation), and liability after harm (ex-post legal liability).
Signal follows the rules set in advance, and its charter (the written rules that keep it free to applicants), coaching, published audits, and review triggers add voluntary standards on top of them.

We wrote this analysis as non-lawyers, and nothing in it is legal advice.
Before launch, outside counsel reviews the FCRA position, employment-agency status, the FERPA route, the records retention schedule, whether advisory board meetings must be public, and the antitrust terms of the participation agreement.

#figure(
  kind: table,
  caption: [Legal Compliance Matrix],
  table(
    columns: (1.0fr, 2.3fr, 1.5fr, 1.6fr),
    table.header([Law or authority], [Why it may apply to Signal], [How Signal complies], [Open question or residual risk]),
    [Fair Credit Reporting Act (FCRA)], [Consumer report and reporting-agency definitions @usc-15-1681a[§ 1681a(d), (f)]; #link(<sec-fcra>)[discussed below]], [Eligibility tag only; no outside data, score, or ranking], [Defensible but unsettled; tags pause if counsel finds Signal is a reporting agency],
    [Title VII of the Civil Rights Act, the Age Discrimination in Employment Act (ADEA), and the ADA], [Favoring signaled applicants could cause a disparate impact @usc-42-2000e-2[§ 2000e-2(k)] @usc-29-623[§ 623(a)]; the ADA reaches criteria that "screen out" and any "contractual or other arrangement" with that effect @usc-42-12112[§ 12112(b)(2), (b)(6)]], [Signal screens no one; filtering is banned; impact ratios by group for verification and signal use, though not for hiring outcomes; a manual path; employers handle hiring accommodations], [Each law's employer includes "any agent" @usc-42-2000e[§ 2000e(b)] @usc-29-630[§ 630(b)] @usc-42-12111[§ 12111(5)(A)]; federal enforcement was deprioritized @eo-14281, but private suits remain @brower2026; age and agency status below],
    [_Mobley v. Workday_], [July 2024: an agent theory against a screening vendor proceeded @cooley-mobley; March 2026: applicants may bring ADEA disparate-impact claims @mobley-v-workday], [Signal accepts, rejects, refers, and ranks no one], [Class certification sought in September 2026 @duanemorris-mobley and opposed by Workday in November @mlex-workday; hearing set for 9 March 2027 @johnson2026; no ruling on certification or the merits],
    [Family Educational Rights and Privacy Act (FERPA)], [Enrollment status and degrees are directory information @cfr-34-99-3, released only with notice and opt-outs honored @cfr-34-99-37], [Signed, dated consent before USF releases enrollment data, naming record, purpose, and recipients @cfr-34-99-30], [Registrar review filed in month 1, with an answer needed by month 2],
    [Florida public records law], [Records made or received for official business, including by private agents, are public @fla-stat-119-011 and may be destroyed only under approved retention schedules @fla-stat-257-36[§ 257.36(6)]], [Student education records stay "confidential and exempt" @fla-stat-1006-52[§ 1006.52(1)]; employers are told before signing], [Redemption records, outcome reports, review rates, and the employer list are likely public],
    [Common Rule for human subjects research], [Research "designed to develop or contribute to generalizable knowledge" @cfr-45-46-102], [IRB approval is the month-3 gate; participants are 18 or older], [The survey and interviews may be exempt @cfr-45-46-104[§ 46.104(d)(2)]; the IRB decides how to review the live pilot],
    [ADA Title II web rule], [USF's web content and apps must meet WCAG 2.1 Level A and AA by 26 April 2027 @cfr-28-35h], [WCAG 2.2 AA audit before launch], [Low],
    [Sherman Act § 1 and the 2025 worker guidelines], [Bars restraints of trade @usc-15-1; sharing employment information "through a third party's tool or product" may be illegal @doj-ftc-antitrust], [No pay, offer, or job-terms data; the employer data shown are review rates, response times, response pledges, and where signals cluster, and counsel reviews that too; more may be obtainable as public records], [Not formally withdrawn as of January 2026 @wsgr-antitrust, and we found no withdrawal through 19 November 2026],
    [Federal Trade Commission (FTC) Act § 5], [Bars "unfair or deceptive acts or practices" @usc-15-45[§ 45(a)(1)]; the FTC ordered Workado to back up its AI detector's accuracy claims @ftc-workado], [The tag claims only that USF confirmed eligibility and that the applicant, by their own statement, spent a limited signal on this job as a top choice; security claims match the design], [Uncertain reach to a public university's free pilot; we meet its standard either way],
    [Florida privacy and AI law], [No AI-in-employment statute; the 2026 AI Bill of Rights, which did not address hiring, died in the regular session @fl-sb482, and a version filed for an April 2026 special session also died @fl-sb2d; the Digital Bill of Rights exempts universities @fla-stat-501-703[§ 501.703(2)]], [Breach notice within 30 days if covered personal information is involved @fla-stat-501-171[§ 501.171(4)(a)]], [Graduate sign-in data is the likeliest trigger],
    [Illinois HB 3773], [Since 1 January 2026, employers may not use AI in hiring "that has the effect of subjecting employees to discrimination" and must give notice @ilcs-775-5-2-102], [No AI model in Signal; notice language for jobs located in, or open to applicants in, Illinois], [Proposed rules withdrawn in June 2026 @ogletree-illinois],
    [Colorado SB 26-189], [From 1 January 2027, notice before automated decision technology materially influences a consequential decision @ebg-colorado], [A fixed eligibility rule makes no hiring decision; notice language for Colorado jobs], [Proposed rules revised on 6 October 2026 and heard on 26 October @lazzarotti2026; no final rules posted as of 19 November 2026 @coag-ai],
    [New York City Local Law 144], [Bias audit and notice before using an automated employment decision tool @nyc-aedt], [The tag comes from a fixed rule and a code check; no model is involved], [New York City jobs excluded unless the employer confirms its audit position],
    [California rules], [Automated decisionmaking rules from 1 January 2027 @cppa-regs and civil rights rules on automated-decision systems @ca-crd-regs; the "No Robo Bosses Act", signed as SB 947 on 30 September 2026 and covering only discipline and termination, from 1 July 2027 @ochs2026], [Design reference for notice and records], [Doubtful reach to a USF pilot; relevant to California jobs],
    [European Union (EU) AI Act], [AI "intended to be used for the recruitment or selection of natural persons" is high-risk @eu-ai-act], [Not binding in Florida; Signal evaluates no one], [High-risk duties now start 2 December 2027 @eu-digital-omnibus],
    [Illinois Biometric Information Privacy Act (BIPA; ID-and-selfie version only)], [\$1,000 per negligent and \$5,000 per intentional or reckless violation, or actual damages if greater @ilcs-740-14-20], [Signal collects no biometrics], [In April 2026 the Seventh Circuit applied a one-recovery-per-person limit retroactively @sidley-bipa],
    [North Korean IT-worker advisories], [Guidance recommends background and biometric checks @state-dprk-guidance and identity checks "throughout the employment of any remote worker" @fbi-dprk-psa], [Signal is not a fraud screen, the agreement says so, and employers keep their own identity checks], [No safe harbor],
  ),
) <tbl-legal>
#table-note[_Note_: We could not access the court dockets or California's legislative site, so the statuses of _Mobley_'s class-certification motion, _Kistler_ (discussed below the table), the Illinois rules, the antitrust guidelines, the Seventh Circuit BIPA ruling, and SB 947 rest on the law-firm and legal news reports cited. The July 2024 _Mobley_ ruling, Colorado SB 26-189, and the EEOC rescission are also cited at least partly to law-firm reports.]

==== The Fair Credit Reporting Act <sec-fcra>

The Fair Credit Reporting Act is our largest open question.
A consumer report is information bearing on "character, general reputation, personal characteristics, or mode of living" that is used for employment @usc-15-1681a[§ 1681a(d)].
A consumer reporting agency furnishes such reports to third parties "for monetary fees, dues, or on a cooperative nonprofit basis" @usc-15-1681a[§ 1681a(f)].
Being free is no defense, since a university service shared by employers could be read as cooperative and nonprofit.
Our defense has two parts.
An eligibility tag arguably bears only weakly, if at all, on the listed traits.
And the Act excludes reports "solely as to transactions or experiences between the consumer and the person making the report" @usc-15-1681a[§ 1681a(d)(2)(A)(i)], an exclusion that fits the eligibility part because USF reports only its own records.
The other part, that the job is a top choice, is the applicant's own statement, and counsel will have to say whether the exclusion reaches it.

The question is live in court.
In _Kistler v. Eightfold AI_, applicants allege that an AI hiring vendor is an unregistered consumer reporting agency @yona2026, and the court had not ruled on dismissal as of 20 October 2026, the date of the case summary we cite @azadian-kistler.
Federal guidance that called algorithmic worker scores often consumer reports @cfpb-circular was withdrawn in May 2025 @cfpb-withdrawn.
We think our position can be defended, but the law is not settled.
Counsel reviews it before the month-2 gate, and the design limits help, because Signal uses no outside data, score, or ranking.
If counsel finds that Signal is a reporting agency, employer-facing tags pause.

==== Employment-Agency Status and Age

Employment-agency status and age each need their own answer.
Title VII treats as an employment agency anyone who regularly undertakes, with or without pay, "to procure for employees opportunities to work for an employer" @usc-42-2000e[§ 2000e(c)], and the ADEA is similar @usc-29-630[§ 630(c)].
Such an agency may not "classify or refer for employment" anyone on a protected basis @usc-42-2000e-2[§ 2000e-2(b)] or because of age @usc-29-623[§ 623(b)].
The _Mobley_ court dismissed this theory against a software vendor @cooley-mobley, but a career office that recruits employers and coaches students looks more like an employment agency than a software vendor does.
Signal refers, selects, and ranks no one, and every eligible student carries the same tag.
Both facts lower the risk, though some remains. Counsel decides this with the FCRA question, and if counsel finds that USF would be an employment agency, employer-facing tags pause in the same way.

Apart from the 18-or-older research minimum, which students confirm on the consent screen, eligibility rests on enrollment and graduation alone, and the tag shows no graduation date.
But enrollment correlates with age, and an employer that favors tagged applicants could therefore favor younger people.
The agreement bars using tags as a proxy for age, and the CareerSource stage of phase 2 would bring in job seekers who are not students.
In the Eleventh Circuit, which covers Florida, applicants cannot bring age disparate-impact claims under the ADEA @villarreal-v-rjr, though a California court allowed them in 2026 @mobley-v-workday.
Disparate-treatment claims remain available in every circuit.

==== The Strongest Case Against Signal

We also tried to write the strongest case that Signal is unlawful, the way an opposing lawyer would.
It starts from the FCRA.
A tag saying a person is eligible bears on employability, and a university service shared by employers operates on a cooperative nonprofit basis, so Signal is a consumer reporting agency.
A credential employers rely on also makes USF an agent or employment agency in hiring, which could create a disparate impact for older or disabled applicants.
Our reply is the #link(<sec-fcra>)[FCRA defense above].
Signal also does not perform the delegated screening that kept the agent theory alive in _Mobley_.
Attaching a signal changes what an employer knows about one application, and the employer still chooses among applicants.
We think the reply holds for the design we propose.
The case would be much stronger against an ID-and-selfie version, whose biometric check would reject some real people more often than others, and that is one more reason we did not build it.

==== Liability

Contract and tort law apply to Signal in two directions.
Students accept terms of use and employers sign the participation agreement, each a contract formed by offer, acceptance, and consideration.
Our terms do not shift the risk of Signal's errors onto students, because courts may refuse one-sided limitation-of-liability clauses imposed on users with no bargaining power.
Applicants who never use Signal are third parties whose claims fall under tort.
Of negligence's four elements (duty, breach, damage, and causation), causation is their hard one, because the employer's own decision stands between Signal and any harm.
Their realistic claim is disparate impact against an employer that favors signals.
We accept a duty of care in verification accuracy and data security.

AI liability is hard for two reasons that bear on Signal: the black box, and the number of parties who share responsibility for one system.
The black box does not apply, since Signal's rules are fixed code that anyone can read.
Signal reduces but does not remove the many-parties problem, so the terms and agreement say whether USF IT, Career Services, the cloud provider, or the employer answers for each part.
Rachum-Twaig argues that existing regimes fit AI-based systems poorly @rachumtwaig2020[p. 1141].
He proposes a monitoring duty @rachumtwaig2020[p. 1169], emergency brakes @rachumtwaig2020[p. 1170], and ongoing support and patching duties @rachumtwaig2020[p. 1171].
Signal's metrics and review triggers do the monitoring and braking, and the #link(<sec-support>)[Continuing Support] plan covers ongoing support and patching.
