#import "../template.typ": *

= Proposed Solution

== Description

USF operates Signal.
The grant goes to USF with a Bellini College faculty member as principal investigator, and the 10 graduates build and run Signal as a USF project; we plan for Career Services to take it over after the grant, if it agrees (see Continuing Support).
Signal has three parts: an issuer that gives each eligible person three signals a month, a redemption service that turns a signal into a one-time code for one job, and an employer portal that checks codes.

=== How Signal Works

Signal adds exactly one piece of information to an application: an eligible Bellini College student or recent graduate chose this job as one of up to three top choices that month among participating employers.
In its normal mode nothing else about the applicant travels with it. Signal checks the eligibility and the limit; the choice of job is the applicant's own statement.

Each month the student signs in with USF single sign-on, the university login students already use.
With the student's consent, the login service tells the issuer whether the student is enrolled in Bellini College; recent graduates use a Signal account instead (see Pilot Scope).
The app then collects three signals, digital tokens that prove they are valid without saying who holds them.

When applying to a participating employer, the student turns one signal into a 10-character code that works once and only for that job.
Employers add an optional "Signal code" question, which hiring systems such as Greenhouse support as a custom question ("Add a Custom Application Question").
Employers without an applicant tracking system, the software that receives and sorts applications, get the code in the application email.
A recruiter uploads the code column to the employer portal, which shows "Top choice: eligible Bellini student or recent graduate (status checked by USF)" for each valid code, with the month it counts toward, and marks it used (see table 1 and figure 1).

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
)

A few rules hold the system together.
Unused signals expire at the end of the month.
Normal applications stay unlimited, and a signal works at any participating employer.
Students agree not to sell or give signals away.
Just as important is what Signal does not do.
It is not a fraud screen, and employers keep their own identity checks.
It does not detect AI writing, assess qualifications, rank applicants, or guarantee a review, and it never sends employers biometrics or ID images.

#mock-screens()

=== Why Scarce Signals Work and How Signal Differs

The idea is borrowed, and we think that is a strength.
In the economics PhD market, applications with a signal led to interviews 31.5% of the time, against 24.7% without one, though the authors say their design "cannot prove" the signal caused the difference (Coles et al., "Job Market" 197-98).
A theoretical model finds that signaling makes workers better off and raises the number of matches, with an unclear effect on employers, and that it "adds the most value for balanced markets" (Coles et al., "Preference Signaling" 99).
The American Political Science Association piloted signaling in 2024 and now allows up to three signals ("eJobs Job Market Signaling").

Medical residency shows the limits.
In the 2023 to 2024 orthopaedic surgery cycle, 96.7% of 1,492 applicants used all 30 of their signals.
Whether that cut volume is contested.
One review counts about 86 applications each, with a median interview rate of 24.4% at signaled programs and 0.92% at others (Alkhouri et al.).
NRMP researchers' slides show average orthopaedic applications falling from 86 in 2022 to 45 in 2025 (Byrd et al.).
Signals also pile up at some programs (Pletcher et al.), which is why we keep signals few and measure where they go.
And because signals in the interview auction were "most valuable for less desirable firms trying to hire high desirability applicants" (Laschever and Weinstein 5), we will recruit a mix of employers and not only the best-known names.

Why limit signals per person instead of making each application cost something?
That approach has been tried.
Charging senders a computing cost per message was proposed against junk mail (Dwork and Naor 139), but Laurie and Clayton concluded that this "proof-of-work" approach "will not be a solution to the problem of spam," because a cost high enough to stop spammers also blocks legitimate senders (1).
So Signal limits signals per person.
A per-person limit has its own requirement: it needs a central authority that vouches for each identity, or one person can pose as many (Douceur 251).
In the pilot the university plays that role.

We are not the first to let applicants flag interest, and we do not claim to be.
Greenhouse's Dream Job lets candidates mark one application a month for free ("Greenhouse Launches Dream Job").
By July 2026 its chief executive put Dream Job applications at "nearly half a million" and said those candidates were hired at roughly five times the rate of others (Royle).
That is a company claim that does not control for who chooses to flag.
Greenhouse also offers Real Talent, a suite that includes a CLEAR check comparing a selfie with a government ID ("Greenhouse and CLEAR"; "Release Notes").
LinkedIn lets paying Premium members mark openings as a top choice ("How to Get a Job Faster"), up to three a month at its 2023 launch (Hutchinson).

Signal differs from each of them in a specific way.
Unlike Dream Job, it works on any hiring system and gives three signals a month instead of one.
It is free, where Top Choice requires Premium.
It asks for no selfie or ID, which Real Talent's CLEAR check uses.
And it publishes employers' review rates and our own verification failure rates by group, which a vendor has little reason to do.

=== Technical Design, Privacy, and Security

Signal's privacy comes from blind signatures.
The student's app disguises each token, the issuer checks eligibility and signs it, and the app removes the disguise.
The signature still checks out, but the issuer never saw the token, so it cannot be traced to a student.
A rough comparison is a notary who stamps a sealed envelope: the stamp is real, and the notary never read what was inside.

None of this is our invention.
Signal follows Privacy Pass, an anonymous-token design from the Internet Engineering Task Force, which sets Internet standards (Davidson et al.; Pauly et al.; Celi et al.).
It uses blind RSA signatures, a standard public-key method, from Request for Comments (RFC) 9474 (Denis et al.).
The Privacy Pass working group lists open-source implementations in Go, Rust, and TypeScript, built against draft versions (IETF Privacy Pass Working Group).
With those implementations available, the month-4 cryptography review targets the parts we write ourselves: binding tokens to job codes, key rotation, and the spent-token list.

To fit six months, we cut scope on purpose.
The pilot includes no live integrations with hiring software, no biometric check, and no second credential format.
The three backend engineers build the issuer and redemption service in month 2, and that month's gate requires tokens to issue and redeem correctly in test (see table 8).

Cryptography protects students from employers and outsiders.
Protection from Signal's own operator is a different matter; it rests on design and policy, because USF runs both services.
The Privacy Pass architecture warns that in this setup, unlinkability requires that issuance and redemption "be separated over time" (Davidson et al., sec. 4.1).
To keep them apart, the app collects all three tokens at the month's first sign-in, they can be spent from the next day on, and the redemption service keeps no internet (IP) addresses and only day-level dates.
The two services also use separate databases and service accounts.
Each month's public key is published so every app can confirm it got the same key, and the third-party privacy audit checks all of this.
As a result, in its normal, anonymous mode Signal keeps no record linking a student to where they signaled.

The issuer keeps each USF ID only as a keyed hash, a one-way scramble whose key is stored apart from the database, and counts tokens against it across every sign-in route to hold each person to three a month.
The redemption service records each spent token until that month's key expires (or longer, if the retention schedule requires) and rejects reuse, which means one token yields one live code at a time.
Codes are single-use, bound to one job, checked only against the employer's own jobs, and limited in failed attempts.
When the app makes a code it also keeps a private receipt for refunds, and the redemption service stores only a hash of it.
Key rotation is how unused signals expire.

We should be exact about one word.
The keyed hash is de-identified, not anonymous: anyone with the key and a list of USF IDs could re-link records.
In class we distinguished removing an identifier from removing it irreversibly and discussed data leaks and court orders as ways stored data gets out (Chagal-Feferkorn, "Class 10").
The government generally obtains stored data with a warrant (Chagal-Feferkorn, "Class 15"), but the separations described above mean that in anonymous mode no stored record links students to jobs, so there is nothing of that kind to hand over.
In table 2 we answer the four exposure questions from class (who sees the information, what details, in what context, and for how long) (Chagal-Feferkorn, "Class 9") for each part of Signal.

#figure(
  kind: table,
  caption: [What Each Part of Signal Keeps],
  table(
    columns: (1.0fr, 2.2fr, 1.7fr, 1.8fr),
    table.header([Part], [What it keeps], [Who sees it, in what context], [How long]),
    [Issuer], [A keyed hash of each USF ID and the count of tokens issued each month, with no times], [Signal operators inside USF, only to enforce three a month], [USF's records retention schedule, then deleted],
    [Signal account (recent graduates and manual checks)], [A keyed hash of the USF ID, the graduation date if there is one, and a phone number or personal email for one-time sign-in codes], [Career Services and the issuer, only to confirm eligibility], [Eligibility ends 12 months after graduation; records follow the retention schedule],
    [Redemption service], [Spent tokens for the month; job, employer, day, and code status; a hash of each code's receipt; no identity or IP address], [Signal operators; each employer sees only its own codes; likely public records (table 4)], [Spent tokens deleted when the month's key expires, if the retention schedule allows; the rest kept for the pilot report],
    [Verification logs], [Failed sign-ins and manual-path requests, with the reason; contact details only with consent], [Career Services and the evaluation researcher], [USF's records retention schedule],
    [Account-bound records (only after a switch)], [The student's account, application email, job, and day], [Signal operators and, for its own jobs, the employer, to catch transfers], [USF's records retention schedule],
    [Employer outcome reports], [Codes, dates, counts, and yes or no answers; no names], [Signal operators; the published rates are public and the rest likely is (table 4)], [Kept for the pilot report, as the retention schedule allows],
    [Employer portal tag], ["Top choice: eligible Bellini student or recent graduate (status checked by USF)," with its month], [The employer, for that one job], [Used only for that hire under the participation agreement],
    [Survey and incentive records], [Voluntary survey and poll answers, including demographics; names for incentive payments, kept apart from answers], [The evaluation researcher; never linked to tokens], [As the IRB protocol and the retention schedule set],
    [Consent records], [Each student's signed consent], [Career Services and the IRB], [USF's records retention schedule],
  ),
)

Signal collects no ID documents or biometrics.
Identity-linked records are kept only as long as USF's records retention schedule requires and then deleted, and counsel confirms that schedule, including whether it lets us delete spent tokens, by the month-2 gate.
The app and portal aim to meet the Web Content Accessibility Guidelines (WCAG) 2.2 at level AA, above the 2.1 level the ADA web rule requires of USF (see table 4).
Career Services offers a manual verification path for anyone who cannot complete the USF login; it ends in a Signal account tied to the same hashed USF ID, so the limit of three still holds.

What Signal stops and what it cannot stop are two separate lists, and we keep them separate.
It keeps bots and invented accounts from obtaining signals, because each signal starts with a USF login, a checked graduate account, or a manual check, and it blocks token and code reuse.
It cannot stop a real student from giving or selling a signal.
In anonymous mode a seller cannot be identified, which limits enforcement to voiding a code and switching modes.
An outsider using a signal produces a mismatch between tag and application, which the participation agreement requires the employer to flag in its outcome report.
A Bellini student who is not job hunting, though, can pass signals to another Bellini student with no mismatch at all.
That makes the mismatch rate a lower bound, and an anonymous exit survey asks about transfers.

If mismatch reports pass 2% of redeemed signals in a month, and number at least 10, the pilot switches to account-bound signals, which the student attaches by signing in and which are tied to the email on the application.
In that mode the portal shows the recruiter the email the signal is bound to, and a code on an application from a different email is marked and voided.
Signals are collected monthly, so a switch in August would take effect with September's signals, and one in September would only shape the next pilot.
Account-bound mode exposes most transfers, but it tells Signal where each student signaled, which is the record we designed the tokens to avoid.
The switch is built in month 3 and tested in month 4.
The consent form and IRB protocol describe both modes from the start, so a switch needs notice, not new consent, and results are reported by mode.
Students hear about a switch before it happens, it covers only signals collected after it, and anyone who does not want to be linked can stop using Signal and keep applying as usual.
That is how the switch stays inside the rights limit in Group Position: it links no one who did not agree to it.

=== Pilot Scope and Employer Participation Agreement

The pilot is open to enrolled Bellini College students, undergraduate and graduate, who are 18 or older, and to Bellini graduates from the past 12 months.
Phase 2, if the pilot earns it (see Continuing Support), extends Signal to all USF students and then to CareerSource Tampa Bay, the regional workforce board.
Recent graduates use a Signal account, because USF has closed alumni email accounts one year after a student's final semester since December 2023 ("Discontinuing Microsoft 365 Accounts") and USF does not publish whether alumni keep single sign-on.
The graduate account means the design does not depend on the answer.
Career Services confirms the degree in the registrar's record and sends a one-time sign-in code to the phone number or address on that record, the non-biometric pathway in NIST's identity-proofing guidelines (Temoshok et al., sec. 4.2.6).
We ask USF IT and the registrar to approve every sign-in route in month 1, and need their answers by the month-2 gate.

We will recruit 400 students and plan for 250 who send at least one signal, about 750 signals in all, through Career Services and the Tech Career Advancement Program (tCAP), which every Bellini student joins automatically (Maready).
The live window covers two monthly allotments, so those 250 students could send up to 1,500 signals, and we plan for half of that.
Even a student who spends all six can reach at most six of 12 employers, so there is still a choice to make.
On the employer side, we will recruit 12 Tampa Bay employers hiring for entry-level jobs and internships, on at least three hiring systems, including one with no applicant tracking system.
Our target partners are ReliaQuest and Raymond James.
Neither has been contacted, though both recruit at USF (Delamarter; "CSE Students Attended"), and we do not count either as committed.
The tCAP program, "developed with industry partners" (Maready), is our channel to mid-size employers.
With an April 2027 start, the live pilot runs from early August to mid-September 2027, after the Colorado and California rules take effect (see table 4).

Employers sign a one-page participation agreement.
It lets them review signaled applications first, but it bars them from rejecting, filtering out, scoring down, or skipping an application because it lacks a signal, and at onboarding they confirm that no hiring-system rule screens on the code.
They also agree to list only open jobs.

What a signal buys is an earlier read and a better chance of one, on top of the employer's usual reading.
It does not buy the recruiter a smaller pile.
About 750 signals across 12 employers is roughly 60 each, or 10 a week over six weeks, and an employer that reads fewer than half of them, or fewer of the rest than before, is paused under the rules below.
A missing signal is never a reason for rejection, but an application without one can lose its place in line, and we would rather say so than imply that signals cost no one anything.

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
We do not treat these counts as statistical tests; they are tripwires, and a pause ends when the employer fixes the problem.
Pausing is the only penalty.
If a job closes unreviewed, or its employer is paused with the code still unchecked, the code is voided and the student's app trades its receipt for one new code at another job.
No new token is issued and no identity link is needed, because only that app holds the receipt; the employer sees just the code.
The new code keeps the original signal's month, which the portal shows, so it still counts as one of that month's three. Signal does not record which old code a new one replaced.
Onboarding also warns students that revealing a top choice could weaken their bargaining position at the offer stage.

=== Hardest Problems and Backup Plans

Eleven problems could stop the pilot, and each has a backup.
The first six are approvals and sign-ups we do not control.
No live pilot starts without IRB approval.
If USF IT has not approved single sign-on and the data release, or the registrar the student-records (FERPA) route, or Career Services its part in the checks, or if counsel has not signed off on the FCRA position and employment-agency status (see Legal Compliance for all three), by month 2, we run the simulation plus, if the IRB allows it, a usability study instead, and the same fallback applies if fewer than eight employers on two hiring systems sign by month 3.
The next four are about behavior once the pilot is live.
We pause employers who ignore signals, and if fewer than half of signaled applications are reviewed pilot-wide, we redesign the employer side.
The manual path opens on the first day in case verification fails some group.
Students may hold back before fall classes, so outreach starts in month 4, we report students who collect signals, codes made, and an exit-survey estimate of active users against 250. If fewer than 125 students collect signals or fewer than 250 codes are made, we report the pilot as a usability study.
Transfers past the 2% trigger switch the pilot to account-bound signals.
The last problem is money: funding ends with the grant, and Continuing Support sets out the plan for after it.

Two points from the risk-analysis lecture shaped this list (Chagal-Feferkorn, "Class 21").
A risk estimate can go wrong by assuming perfect human behavior, so most backups are triggered by a missed approval or by a number we collect, and not by someone deciding to speak up; the manual path and outreach run from the start. Some of those numbers come from employers, so the report asks about every code, and a missed report is itself a trigger.
And failures that share a cause do not happen one at a time.
The login, the registrar, Career Services, and the IRB are all USF, so a single slow quarter at the university could delay all four.
That is why every approval request is filed in month 1 and why the simulation, the core of the fallback, needs none of them.

=== Measuring Progress: Benchmarks of Success and Failure

We judge the pilot on 11 measures, each with a target and a failure threshold (see table 3).

#figure(
  kind: table,
  caption: [Pilot Metrics, Targets, and Failure Thresholds],
  table(
    columns: (2.2fr, 1.0fr, 1.5fr),
    table.header([Metric], [Target], [Failure threshold]),
    [Signaled applications a person reviewed], [Over 75%], [Under 50%],
    [Review rate and median days to first response, signaled versus unsignaled applications at the same employers (descriptive)], [Reviewed at least 10 points more often, or answered at least 2 days sooner], [Under 5 points and no sooner: no evidence that signals changed employer behavior],
    [Median days to first response on signaled applications], [Under 7], [Over 14],
    [Eligible people who try and cannot get verified (issuer and manual-path logs; a lower bound)], [Under 5%], [Over 10% for any group of 30 or more, or a gap over 5 points (table 6 action)],
    [Transfer mismatch reports (a lower bound)], [Under 1% of redeemed signals], [Over 2% in a month, with at least 10 reports],
    [Signals going to the 3 most-signaled employers], [Under 50%], [Over 75% in a month],
    [Share of a student's applications to participating employers that carried a signal (exit-survey median)], [Under 50%], [Over 80%: signals are not scarce, so phase 2 lowers the cap],
    [Gap in signal use, first-generation versus other students (self-reported)], [Under 10 points], [Over 15 points with 30 or more respondents (second coaching round)],
    [Review rate for unsignaled applications versus the employer's pre-pilot rate], [No drop], [Drop of more than 5 points, counting at least 100 applications],
    [Employer outcome reports filed on time], [Over 90%], [Under 75%],
    [Simulation security tests: requests without a valid login, duplicate token requests, reused tokens and codes], [All rejected], [Any accepted],
  ),
)
#table-note[_Note_: Group comparisons apply only to groups with at least 30 survey respondents; smaller groups are reported as counts and reviewed by the advisory board, five members described under Relevant Ethical Codes. Signal use by group comes from the survey, because Signal does not link signals to people, and employer figures are self-reported but compared with the codes made for its jobs and the codes it checks in the portal. Nothing checks the unsignaled figures, which rest on the employer's word. The comparison of signaled with unsignaled applications uses only codes an employer checked, since codes that were never sent would bias it. Leaving out codes an employer ignored tilts it the other way, so the comparison counts in Signal's favor only if at least half of all codes made were also reviewed. The share of applications that carried a signal tests scarcity, since a share near 100% would mean a signal tells employers little about which jobs a student wants most; a student who finds only a few suitable jobs among 12 employers will score high for that reason alone, so we read it next to total applications. Recruiter time comes from the recruiter interviews and applications sent per student from the exit survey; both are reported without a threshold. Thresholds are tripwires for action, not statistical tests.]

Before real students use Signal, a month-4 simulation runs 10,000 virtual applicants and 100 virtual employers through it, with bot swarms, shared accounts, and reused and transferred codes.
With a test login in place of USF's, it tests Signal's own limits, single-use tokens and codes, load, and whether an insider with server logs could link sign-ins to signals.
It can show that anonymous mode accepts a transferred code and that account-bound mode exposes one, but it cannot test USF's login, real employer behavior, or how often students will transfer signals.

The number a funder most wants is interview lift, and six months cannot deliver it.
Interview lift is a hypothesis, not a six-month result.
About 750 signaled applications, at a baseline interview rate we assume to be 3% to 5%, cannot separate a modest lift from noise.
Hires, which take about two months in Greenhouse's vendor data (_Hire Standard_ 6), fall mostly after the pilot.
For those reasons we report interview rates descriptively at month 6 and test the hypothesis in the first full academic year, if Signal continues, with an analysis plan registered in advance.
Even then, students signal the jobs they fit best, so the comparison shows an association, like Greenhouse's five-times figure, unless employers begin seeing tags in a randomly assigned order.
What six months can show is whether employers act on signals at all.
If signaled applications are neither reviewed at least five points more often nor answered sooner than unsignaled ones at the same employers, we will report no evidence that signals changed employer behavior and will not recommend continuing.
If that test passes but fewer than half of all codes made were reviewed, the comparison does not count in Signal's favor, and we would recommend continuing only with a redesigned employer side. A larger gap would still be an association, for the same reason.

Because overall accuracy can hide gaps between groups (Chagal-Feferkorn, "Class 12"), we report verification in two directions: eligible people wrongly blocked, by group, and ineligible sign-ups wrongly admitted, as a test result without groups.
We count people wrongly blocked at the issuer and in the manual-path log, and with consent, Career Services contacts students who fail. A student who fails at USF's own login and never asks for help appears in neither, so the count is a lower bound.
We test wrongful admission in the simulation, with its test login, and Career Services rechecks graduate accounts at the end to catch processing mistakes.
An error in USF's own enrollment data would pass through the login unseen, and we cannot measure that.
Group breakdowns come from the voluntary survey, which Career Services also offers to people who fail, and results for groups under 30 are directional.
No single fairness measure fits every decision (Abu-Elyounes 2).
We look for equal failure rates in verification and measure the usage gap in signals, but we set no outcome quotas for employers.

Next to each gap we report the impact ratio from class, one group's rate divided by the highest group's, where under four-fifths is the usual warning sign (Chagal-Feferkorn, "Class 11"). For verification the ratio uses success rates.
Federal guidelines use that ratio as a rule of thumb (29 C.F.R. § 1607.4), though the Equal Employment Opportunity Commission (EEOC) listed them for rescission ("EEOC's Regulatory Agenda").
On 16 October 2026 the EEOC sent a final rule rescinding their interpretive portions for White House review, with an effective date expected in January 2027 (Kelly and Shivers).
The rule was still under review on 19 November 2026 (United States, Office of Information and Regulatory Affairs).
We keep the ratio either way; it is a useful warning sign whether or not a federal guideline says so.

=== Legal Compliance

Most hiring and privacy law regulates employers and decision tools.
Signal is neither, but several laws still reach it.
Table 4 assumes that USF operates Signal, with statuses current as of 19 November 2026.
It starts with the questions most likely to decide whether Signal can run, the FCRA and discrimination law (including employment-agency status), then the other rules that reach a USF pilot, and ends with laws that reach only some jobs, other designs, or no part of the pilot.
In class, Dr. Chagal-Feferkorn described five ways to limit technology's harms: market forces, voluntary standards, policy measures, rules set in advance (ex-ante legislation), and liability after harm (ex-post legal liability) (Chagal-Feferkorn, "Class 5").
Signal follows the rules set in advance, and its charter (the written rules that keep it free to applicants), published audits, and review triggers add voluntary standards on top of them.

#figure(
  kind: table,
  caption: [Legal Compliance Matrix],
  table(
    columns: (1.0fr, 2.3fr, 1.5fr, 1.6fr),
    table.header([Law or authority], [Why it may apply to Signal], [How Signal complies], [Open question or residual risk]),
    [Fair Credit Reporting Act (FCRA)], [Consumer report and reporting-agency definitions (15 U.S.C. § 1681a(d), (f)); discussed below], [Eligibility tag only; no outside data, score, or ranking], [Defensible but unsettled; tags pause if counsel finds Signal is a reporting agency],
    [Title VII of the Civil Rights Act, the Age Discrimination in Employment Act (ADEA), and the ADA], [Favoring signaled applicants could cause a disparate impact (42 U.S.C. § 2000e-2(k); 29 U.S.C. § 623(a)); the ADA reaches criteria that "screen out" and any "contractual or other arrangement" with that effect (42 U.S.C. § 12112(b)(2), (b)(6))], [Signal screens no one; filtering is banned; impact ratios by group for verification and signal use, though not for hiring outcomes; a manual path; employers handle hiring accommodations], [Each law's employer includes "any agent" (42 U.S.C. § 2000e(b); 29 U.S.C. § 630(b); 42 U.S.C. § 12111(5)(A)); federal enforcement was deprioritized (Exec. Order No. 14,281), but private suits remain (Brower et al.); age and agency status below],
    [_Mobley v. Workday_], [July 2024: an agent theory against a screening vendor proceeded ("California Federal Court Clears Path"); March 2026: applicants may bring ADEA disparate-impact claims (_Mobley_)], [Signal accepts, rejects, refers, and ranks no one], [Class certification sought in September 2026 ("Class Action Weekly Wire") and opposed by Workday in November ("Workday Fights Class Certification"); hearing set for 9 March 2027 (Johnson); no ruling on certification or the merits],
    [Family Educational Rights and Privacy Act (FERPA)], [Enrollment status and degrees are directory information (34 C.F.R. § 99.3), released only with notice and opt-outs honored (34 C.F.R. § 99.37)], [Signed, dated consent before USF releases enrollment data, naming record, purpose, and recipients (34 C.F.R. § 99.30)], [Registrar review filed in month 1, with an answer needed by month 2],
    [Florida public records law], [Records made or received for official business, including by private agents, are public (Fla. Stat. § 119.011) and may be destroyed only under approved retention schedules (Fla. Stat. § 257.36(6))], [Student education records stay "confidential and exempt" (Fla. Stat. § 1006.52(1)); employers are told before signing], [Redemption records, outcome reports, review rates, and the employer list are likely public],
    [Common Rule for human subjects research], [Research "designed to develop or contribute to generalizable knowledge" (45 C.F.R. § 46.102)], [IRB approval is the month-3 gate; participants are 18 or older], [The survey and interviews may be exempt (45 C.F.R. § 46.104(d)(2)); the IRB decides how to review the live pilot],
    [ADA Title II web rule], [USF's web content and apps must meet WCAG 2.1 Level A and AA by 26 April 2027 (28 C.F.R. pt. 35, subpart H)], [WCAG 2.2 AA audit before launch], [Low],
    [Sherman Act § 1 and the 2025 worker guidelines], [Bars restraints of trade (15 U.S.C. § 1); sharing employment information "through a third party's tool or product" may be illegal (United States, Dept. of Justice and Federal Trade Commission)], [No pay, offer, or job-terms data; the employer data shown are review rates, response times, response pledges, and where signals cluster, and counsel reviews that too; more may be obtainable as public records], [Not formally withdrawn as of January 2026 ("2026 Antitrust Year in Preview"), and we found no withdrawal through 19 November 2026],
    [Federal Trade Commission (FTC) Act § 5], [Bars "unfair or deceptive acts or practices" (15 U.S.C. § 45(a)(1)); the FTC ordered Workado to back up its AI detector's accuracy claims (United States, Federal Trade Commission)], [The tag claims only that USF confirmed eligibility and that the applicant, by their own statement, spent a limited signal on this job as a top choice; security claims match the design (Chagal-Feferkorn, "Class 15")], [Uncertain reach to a public university's free pilot; we meet its standard either way],
    [Florida privacy and AI law], [No AI-in-employment statute; the 2026 AI Bill of Rights, which did not address hiring, died in the regular session (Florida, Senate, _CS/SB 482_), and a version filed for an April 2026 special session also died (Florida, Senate, _SB 2-D_); the Digital Bill of Rights exempts universities (Fla. Stat. § 501.703(2))], [Breach notice within 30 days if covered personal information is involved (Fla. Stat. § 501.171(4)(a))], [Graduate sign-in data is the likeliest trigger],
    [Illinois HB 3773], [Since 1 January 2026, employers may not use AI in hiring "that has the effect of subjecting employees to discrimination" and must give notice (775 Ill. Comp. Stat. 5/2-102(L))], [No AI model in Signal; notice language for jobs located in, or open to applicants in, Illinois], [Proposed rules withdrawn in June 2026 ("Illinois Postpones")],
    [Colorado SB 26-189], [From 1 January 2027, notice before automated decision technology materially influences a consequential decision ("Inside Colorado's Senate Bill 26-189")], [A fixed eligibility rule makes no hiring decision; notice language for Colorado jobs], [Proposed rules revised on 6 October 2026 and heard on 26 October (Lazzarotti and Avelino); no final rules posted as of 19 November 2026 (Colorado, Office of the Attorney General)],
    [New York City Local Law 144], [Bias audit and notice before using an automated employment decision tool (New York City, Dept. of Consumer and Worker Protection)], [The tag comes from a fixed rule and a code check, not a model], [New York City jobs excluded unless the employer confirms its audit position],
    [California rules], [Automated decisionmaking rules from 1 January 2027 (California, Privacy Protection Agency) and civil rights rules on automated-decision systems (California, Civil Rights Dept.); the "No Robo Bosses Act" (Chagal-Feferkorn, "Class 12"), signed as SB 947 on 30 September 2026 and covering discipline and termination, not hiring, from 1 July 2027 (Ochs and Zagger)], [Design reference for notice and records], [Doubtful reach to a USF pilot; relevant to California jobs],
    [European Union (EU) AI Act], [AI "intended to be used for the recruitment or selection of natural persons" is high-risk (European Union, Regulation (EU) 2024/1689)], [Not binding in Florida; Signal evaluates no one], [High-risk duties now start 2 December 2027 (European Union, Regulation (EU) 2026/1744)],
    [Illinois Biometric Information Privacy Act (BIPA; V2 only)], [\$1,000 per negligent and \$5,000 per intentional or reckless violation, or actual damages if greater (740 Ill. Comp. Stat. 14/20)], [V1 collects no biometrics], [In April 2026 the Seventh Circuit applied a one-recovery-per-person limit retroactively ("Seventh Circuit Limits")],
    [North Korean IT-worker advisories], [Guidance recommends background and biometric checks (United States, Dept. of State et al.) and identity checks "throughout the employment of any remote worker" (United States, Federal Bureau of Investigation)], [Signal is not a fraud screen, the agreement says so, and employers keep their own identity checks], [No safe harbor],
  ),
)
#table-note[_Note_: We could not access the court dockets or California's legislative site, so the statuses of _Mobley_'s class-certification motion, _Kistler_, the Illinois rules, the antitrust guidelines, the Seventh Circuit BIPA ruling, and SB 947 rest on the law-firm and legal news reports cited. The July 2024 _Mobley_ ruling, Colorado SB 26-189, and the EEOC rescission are also cited at least partly to law-firm reports.]

The Fair Credit Reporting Act is our largest open question, so we lay it out in full.
A consumer report is information bearing on "character, general reputation, personal characteristics, or mode of living" that is used for employment (15 U.S.C. § 1681a(d)).
A consumer reporting agency furnishes such reports to third parties "for monetary fees, dues, or on a cooperative nonprofit basis" (15 U.S.C. § 1681a(f)).
Being free is no defense, since a university service shared by employers could be read as cooperative and nonprofit.
Our defense has two parts.
An eligibility tag arguably bears only weakly, if at all, on the listed traits.
And the Act excludes reports "solely as to transactions or experiences between the consumer and the person making the report" (15 U.S.C. § 1681a(d)(2)(A)(i)), an exclusion that fits the eligibility part because USF reports only its own records.
The other part, that the job is a top choice, is the applicant's own statement, and counsel will have to say whether the exclusion reaches it.

The question is live in court.
In _Kistler v. Eightfold AI_, applicants allege that an AI hiring vendor is an unregistered consumer reporting agency (Yona), and the court had not ruled on dismissal as of 20 October 2026 ("_Kistler v. Eightfold AI_ Lawsuit").
Federal guidance that called algorithmic worker scores often consumer reports (United States, Consumer Financial Protection Bureau, "Consumer Financial Protection Circular 2024-06") was withdrawn in May 2025 (United States, Consumer Financial Protection Bureau, "Withdrawn Guidance").
We think our position can be defended, but the law is not settled.
Counsel reviews it before the month-2 gate, and the design limits help, because Signal uses no outside data, score, or ranking.
If counsel finds that Signal is a reporting agency, employer-facing tags pause.

Employment-agency status and age each need their own answer.
Title VII treats as an employment agency anyone who regularly undertakes, with or without pay, "to procure for employees opportunities to work for an employer" (42 U.S.C. § 2000e(c)), and the ADEA is similar (29 U.S.C. § 630(c)).
Such an agency may not "classify or refer for employment" anyone on a protected basis (42 U.S.C. § 2000e-2(b)) or because of age (29 U.S.C. § 623(b)).
The _Mobley_ court dismissed this theory against a software vendor ("California Federal Court Clears Path"), but a career office that recruits employers and coaches students looks more like an employment agency than a software vendor does.
Signal refers, selects, and ranks no one, and every eligible student carries the same tag.
Both facts lower the risk, though some remains. Counsel decides this with the FCRA question, and if counsel finds that USF would be an employment agency, employer-facing tags pause in the same way.

Apart from the 18-or-older research minimum, which students confirm on the consent screen, eligibility rests on enrollment and graduation, not age, and the tag shows no graduation date.
But enrollment correlates with age, and an employer that favors tagged applicants could therefore favor younger people.
The agreement bars using tags as a proxy for age, and the CareerSource stage of phase 2 would bring in job seekers who are not students.
In the Eleventh Circuit, which covers Florida, applicants cannot bring age disparate-impact claims under the ADEA (_Villarreal_), though a California court allowed them in 2026 (_Mobley_).
Disparate-treatment claims remain everywhere.

We also tried to write the strongest case that Signal is unlawful, the way an opposing lawyer would.
It starts from the FCRA.
A tag saying a person is eligible bears on employability, and a university service shared by employers operates on a cooperative nonprofit basis, so Signal is a consumer reporting agency.
A credential employers rely on also makes USF an agent or employment agency in hiring, which could create a disparate impact for older or disabled applicants.
Our reply is the FCRA defense above: an eligibility tag says little, if anything, about the listed traits, and for eligibility USF reports only its own records.
Signal also does not perform the delegated screening that kept the agent theory alive in _Mobley_.
Attaching a signal changes what an employer knows about one application; Signal does not choose among applicants.
We think the reply is stronger for V1.
The case against Signal is much stronger for V2, whose biometric check would reject some real people more often than others, and that is one more reason we did not build it.

The liability framework from class applies to Signal in two directions.
Students accept terms of use and employers sign the participation agreement, each a contract formed by offer, acceptance, and consideration.
Our terms do not shift the risk of Signal's errors onto students, because courts may refuse one-sided limitation-of-liability clauses imposed on users with no bargaining power (Chagal-Feferkorn, "Class 6").
Applicants who never use Signal are third parties whose claims fall under tort.
Of negligence's four elements (duty, breach, damage, and causation), causation is their hard one, because the employer's own decision stands between Signal and any harm.
Their realistic claim is disparate impact against an employer that favors signals.
We accept a duty of care in verification accuracy and data security.

Two of the reasons AI liability is hard also came up in class: the black box and "more players" (Chagal-Feferkorn, "Class 6").
The black box does not apply, since Signal's rules are fixed code that anyone can read.
Signal reduces but does not remove the "more players" problem, so the terms and agreement say whether USF IT, Career Services, the cloud provider, or the employer answers for each part.
Rachum-Twaig argues that existing regimes fit AI-based systems poorly (1141).
He proposes a monitoring duty (1169), emergency brakes (1170), and ongoing support and patching duties (1171).
Signal's metrics and review triggers do the monitoring and braking, and the Continuing Support plan covers ongoing support and patching.

This is a class proposal's analysis, not legal advice.
Before launch, outside counsel reviews the FCRA position, employment-agency status, the FERPA route, the records retention schedule, whether advisory board meetings must be public, and the antitrust terms of the participation agreement.
