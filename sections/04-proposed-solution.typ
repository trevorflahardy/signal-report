#import "../template.typ": *

= Proposed Solution

== Description

USF operates Signal.
The grant goes to USF, a Bellini College faculty member serves as principal investigator, and the 10 graduates build and run Signal under that sponsorship.
Career Services owns it after the grant.
Signal has three parts: an issuer that gives each eligible person three signals a month, a redemption service that turns a signal into a one-time code for one job, and an employer portal that checks codes.

=== How Signal Works

Signal adds one piece of information to an application: that an eligible Bellini College student or recent graduate chose this job as one of up to three top choices that month.
Each month the student signs in with USF single sign-on, the university login students already use.
With the student's consent, the login service tells the issuer whether the student is enrolled in Bellini College, and recent graduates use a Signal account instead (see Pilot Scope).
The app then collects three signals, digital tokens that prove they are valid without saying who holds them.

When applying to a participating employer, the student turns one signal into a 10-character code that works once and only for that job.
Employers add an optional "Signal code" question, which hiring systems such as Greenhouse support as a custom question ("Add a Custom Application Question").
Employers without an applicant tracking system, the software that receives and sorts applications, get the code in the application email.
A recruiter uploads the code column to the employer portal, which shows "Top choice: eligible Bellini student or recent graduate (enrollment checked by USF)" for each valid code and marks it used (see table 1).

#figure(
  kind: table,
  caption: [A Signal from Start to Finish],
  table(
    columns: (1.0fr, 2.3fr, 1.7fr, 1.8fr),
    table.header([Step], [What the student does], [What the employer sees], [What Signal records]),
    [1\. Get signals], [Signs in once a month (USF login, or a graduate account for recent graduates); the app collects three tokens], [Nothing], [A count of tokens issued that month against a keyed hash of the USF ID],
    [2\. Attach one], [Picks the job in the app and enters the one-time code in the "Signal code" question or the application email], [Nothing yet], [The spent token, job, employer, and day, with no identity],
    [3\. Check it], [Nothing], [After uploading the code column: "Top choice: eligible Bellini student or recent graduate (enrollment checked by USF)"], [That the code was used],
    [4\. Report], [Sees each employer's review rate and median response time], [Uploads a short outcome report every two weeks], [Counts of reviews, responses, and interviews],
    [5\. Refund if needed], [Enters a voided code from a job that closed unreviewed and receives a replacement], [Nothing], [That the code was refunded],
  ),
)

Unused signals expire at the end of the month.
Normal applications stay unlimited, signals work at every participating employer, and students agree not to sell or give signals away.
Signal does not detect AI writing, assess qualifications, rank applicants, or guarantee a review, and it never sends employers biometrics or ID images.
It is not a fraud screen, and employers keep their own identity checks.

=== Why Scarce Signals Work and How Signal Differs

Scarce signals have worked in other markets, under conditions.
In the economics PhD market, applications with a signal led to interviews 31.5% of the time, against 24.7% without one, though the authors say their design "cannot prove" the signal caused the difference (Coles et al., "Job Market" 197-98).
A theoretical model finds that signaling makes workers better off and raises the number of matches, with an unclear effect on employers, and that it "adds the most value for balanced markets" (Coles et al., "Preference Signaling" 99).
The American Political Science Association piloted signaling in 2024 and now allows up to three signals ("eJobs Job Market Signaling").

Medical residency shows the limits.
In the 2023 to 2024 orthopaedic surgery cycle, 96.7% of 1,492 applicants used all 30 of their signals.
Whether that cut volume is contested.
One review counts about 86 applications each, with a median interview rate of 24.4% at signaled programs and 0.92% at others (Alkhouri et al.).
NRMP researchers' slides show average orthopaedic applications falling from 86 in 2022 to 45 in 2025 (Byrd et al.).
Signals also pile up at some programs (Pletcher et al.), so we keep signals few and measure where they go.

Three more findings shaped the design.
In the interview auction, signals were "most valuable for less desirable firms trying to hire high desirability applicants" (Laschever and Weinstein 5), so we will recruit a mix of employers.
Charging senders a computing cost per message was proposed against junk mail (Dwork and Naor 139).
But Laurie and Clayton concluded that this "proof-of-work" approach "will not be a solution to the problem of spam," because a cost high enough to stop spammers also blocks legitimate senders (1).
So Signal limits signals per person, which needs a central authority that vouches for each identity, or one person can pose as many (Douceur 251).
The university is that authority.

Signal is not the first product to let applicants flag interest.
Greenhouse's Dream Job lets candidates mark one application a month for free ("Greenhouse Launches Dream Job").
By July 2026 its chief executive put Dream Job applications at "nearly half a million" and said those candidates were hired at roughly five times the rate of others (Royle).
That is a company claim that does not control for who chooses to flag.
Greenhouse also offers Real Talent, a suite that includes a CLEAR check comparing a selfie with a government ID ("Greenhouse and CLEAR"; "Release Notes").
LinkedIn lets paying Premium members mark openings as a top choice ("How to Get a Job Faster"), up to three a month at its 2023 launch (Hutchinson).
Against Dream Job, Signal works on any hiring system, with three signals.
Against Top Choice, it is free.
Against Real Talent, it needs no selfie or ID.
And it publishes each employer's review rate and our error rates by group.

=== Technical Design, Privacy, and Security

Signal's privacy comes from how its tokens are signed.
The student's app disguises each token, the issuer checks eligibility and signs it, and the app removes the disguise.
The signature still checks out, but the issuer never saw the token, so it cannot be traced to a student.
This is called a blind signature.
Signal follows Privacy Pass, an anonymous-token design from the Internet Engineering Task Force, which sets Internet standards (Davidson et al.; Pauly et al.; Celi et al.).
It uses blind RSA signatures, a standard public-key method, from Request for Comments (RFC) 9474 (Denis et al.).
The Privacy Pass working group lists open-source implementations in Go, Rust, and TypeScript, built against draft versions (IETF Privacy Pass Working Group).
So the month-4 cryptography review targets the parts we write: binding tokens to job codes, key rotation, and the spent-token list.

To fit six months, the pilot builds no live integrations with hiring software, no biometric check, and no second credential format.
The three backend engineers build the issuer and redemption service in month 2, and that month's gate requires tokens to issue and redeem correctly in test (see table 8).

Against employers and outsiders, the protection is cryptographic.
Against Signal's own operator, it rests on design and policy, because USF runs both services.
The Privacy Pass architecture warns that in this setup, unlinkability requires that issuance and redemption "be separated over time" (Davidson et al., sec. 4.1).
So the app collects all three tokens at the month's first sign-in, the redemption service keeps no internet (IP) addresses and only day-level dates, and the two services use separate databases and service accounts.
Each month's public key is published so every app can confirm it got the same key, and the third-party privacy audit checks all of this.
Signal therefore keeps no record linking a student to where they signaled.

The issuer keeps each USF ID only as a keyed hash, a one-way scramble whose key is stored apart from the database, and counts tokens against it across both sign-in routes.
No one gets more than three a month.
The redemption service records each spent token until that month's key expires and rejects reuse, so one token yields one code.
Codes are single-use, bound to one job, checked only against the employer's own jobs, and limited in failed attempts.
Key rotation is how unused signals expire.

The keyed hash is de-identified, not anonymous: anyone with the key and a list of USF IDs could re-link records.
The class distinguished removing an identifier from removing it irreversibly and named data leaks and court orders as ways stored data escapes (Chagal-Feferkorn, "Class 10").
The government generally obtains stored data with a warrant (Chagal-Feferkorn, "Class 15"), but no stored record links students to jobs.
Table 2 applies the class's four exposure questions (who sees the information, what details, in what context, and for how long) (Chagal-Feferkorn, "Class 9").

#figure(
  kind: table,
  caption: [What Each Part of Signal Keeps],
  table(
    columns: (1.0fr, 2.2fr, 1.7fr, 1.8fr),
    table.header([Part], [What it keeps], [Who sees it, in what context], [How long]),
    [Issuer], [A keyed hash of each USF ID and the count of tokens issued each month, with no times], [Signal operators inside USF, only to enforce three a month], [USF's records retention schedule, then deleted],
    [Graduate account], [A keyed hash of the USF ID, the graduation date, and a phone number or personal email for one-time sign-in codes], [Career Services and the issuer, only to confirm eligibility], [Eligibility ends 12 months after graduation; records follow the retention schedule],
    [Redemption service], [Spent tokens for the month; job, employer, day, and code status; no identity or IP address], [Signal operators; each employer sees only its own codes], [Spent tokens deleted when the month's key expires; the rest kept for the pilot report],
    [Employer portal tag], ["Top choice: eligible Bellini student or recent graduate (enrollment checked by USF)"], [The employer, for that one job], [Used only for that hire under the participation agreement],
    [Survey and incentive records], [Voluntary survey answers, including demographics; names for incentive payments], [The evaluation researcher; never linked to tokens], [As the IRB protocol and the retention schedule set],
    [Consent records], [Each student's signed consent], [Career Services and the IRB], [USF's records retention schedule],
  ),
)

Signal collects no ID documents or biometrics.
Identity-linked records are kept only as long as USF's records retention schedule requires and then deleted, and counsel confirms that schedule in month 1.
The app and portal aim to meet the Web Content Accessibility Guidelines (WCAG) 2.2 at level AA, above the 2.1 level the ADA web rule requires of USF (see table 4).
Career Services offers a manual verification path for anyone who cannot complete the USF login.

Signal keeps bots and invented accounts from obtaining signals, because each signal starts with a USF login or a checked graduate account, and it blocks token and code reuse.
It cannot stop a real student from giving or selling a signal.
In anonymous mode a seller cannot be identified, so enforcement is limited to voiding a code and switching modes.
An outsider using a signal produces a mismatch between tag and application, which the employer flags.
A Bellini student who is not job hunting can pass signals to another Bellini student with no mismatch, so the mismatch rate is a lower bound, and an anonymous exit survey asks about transfers.

If mismatch reports pass 2% of redeemed signals in a month, the pilot switches to account-bound signals, which the student attaches by signing in and which are tied to the email on the application.
That stops most transfers but tells Signal where each student signaled.
The switch is built in month 3 and tested in month 4.
The consent form and IRB protocol describe both modes from the start, so a switch needs notice, not new consent, and results are reported by mode.

=== Pilot Scope and Employer Participation Agreement

The pilot is open to enrolled Bellini College students, undergraduate and graduate, who are 18 or older, and to Bellini graduates from the past 12 months.
USF has closed alumni email accounts one year after a student's final semester since December 2023 ("Discontinuing Microsoft 365 Accounts"), and whether alumni keep single sign-on is unconfirmed.
So recent graduates use a Signal account.
Career Services confirms the degree in the registrar's record and sends a one-time sign-in code to the phone number or address on that record, the non-biometric pathway in NIST's identity-proofing guidelines (Temoshok et al., sec. 4.2.6).
Both routes are month-1 approval items with USF IT and the registrar.

We will recruit 400 students and plan for 250 who send at least one signal, about 750 signals in all, through Career Services and the Tech Career Advancement Program (tCAP), which every Bellini student joins automatically (Maready).
We will recruit 12 Tampa Bay employers hiring for entry-level jobs and internships, on at least three hiring systems, including one with no applicant tracking system.
Our target partners, ReliaQuest and Raymond James, have not been contacted, though both recruit at USF (Delamarter; "CSE Students Attended").
The tCAP program, "developed with industry partners" (Maready), is our channel to mid-size employers.
With an April 2027 start, the live pilot runs from early August to mid-September 2027, after the Colorado and California rules take effect (see table 4).

Employers sign a one-page participation agreement.
They may review signaled applications first.
They may not reject, filter out, or skip an application because it lacks a signal, and at onboarding they confirm that no hiring-system rule screens on the code.
They list only open jobs.
Every two weeks they upload a spreadsheet of codes, dates, and counts, never names.
For each code it shows whether a person reviewed the application, the first response date, and any interview, plus totals for unsignaled applications.
Employers also give a pre-pilot review rate or use their first two weeks of data.
The portal pre-fills each report, so we estimate under an hour of work.
An optional pledge to answer signaled applications within 10 business days earns a badge students can see.

Signal publishes each employer's review rate and median response time monthly, so students can see which employers act on signals.
It pauses an employer that misses two reports in a row or reviews fewer than half of its signaled applications for two cycles in a row.
It also pauses one whose unsignaled review rate falls more than five points below its pre-pilot rate.
Pausing is the only penalty.
If a job closes unreviewed, the student enters the voided code in the app and gets a replacement; holding the code is the proof, so no identity link is needed.
Onboarding warns students that revealing a top choice could weaken them at the offer stage.
Phase 2 opens Signal to all USF students and then to CareerSource Tampa Bay, the regional workforce board.

=== Hardest Problems and Backup Plans

Seven problems could stop the pilot, and each has a backup.
First, if fewer than eight employers on two hiring systems sign by month 3, we run the simulation plus a usability study.
Second, no live pilot starts without IRB approval, and the same fallback applies if USF IT has not approved single sign-on and the data release by month 2.
Third, transfers past the 2% trigger switch modes.
Fourth, employers who ignore signals are paused, and the employer side is redesigned if fewer than half of signaled applications are reviewed pilot-wide.
Fifth, the manual path opens on the first day in case verification fails some group.
Sixth, outreach starts in month 4 in case students hold back before fall classes, and we report active users against 250.
Seventh, funding ends with the grant (see Continuing Support).

=== Measuring Progress: Benchmarks of Success and Failure

We judge the pilot on 10 measures, each with a target and a failure threshold (see table 3).

#figure(
  kind: table,
  caption: [Pilot Metrics, Targets, and Failure Thresholds],
  table(
    columns: (2.2fr, 1.0fr, 1.5fr),
    table.header([Metric], [Target], [Failure threshold]),
    [Signaled applications a person reviewed], [Over 75%], [Under 50%],
    [Review rate, signaled versus unsignaled applications at the same employers (descriptive)], [Reported every cycle], [No difference: signals did not change employer behavior],
    [Median days to first response on signaled applications], [Under 7], [Over 14],
    [Eligible people who try and cannot get verified (issuer and manual-path logs)], [Under 5%], [Over 10% for any group of 30 or more (review trigger)],
    [Transfer mismatch reports (a lower bound)], [Under 1% of redeemed signals], [Over 2% in a month],
    [Signals going to the 3 most-signaled employers], [Under 50%], [Over 75%],
    [Gap in signal use, first-generation versus other students (self-reported)], [Under 10 points], [Over 15 points with 30 or more respondents (review trigger)],
    [Review rate for unsignaled applications versus the employer's pre-pilot rate], [No drop], [Drop of more than 5 points],
    [Employer outcome reports filed on time], [Over 90%], [Under 75%],
    [Simulation security tests: invented accounts, duplicate token requests, reused tokens and codes], [All rejected], [Any accepted],
  ),
)
#table-note[_Note_: Group comparisons apply only to groups with at least 30 survey respondents; smaller groups are reported as counts and reviewed by the advisory board. Signal use by group is self-reported, because Signal does not link signals to people. Employer figures are self-reported and checked against the codes each employer actually checks in the portal. The exit survey also asks what share of each student's applications to participating employers carried a signal, since a share near 100% would mean signals carry little information.]

Before real students use Signal, a month-4 simulation runs 10,000 virtual applicants and 100 virtual employers through it, with bot swarms, shared accounts, and reused and transferred codes.
With a test login in place of USF's, it tests Signal's own limits, single-use tokens and codes, load, and whether an insider with server logs could link sign-ins to signals.
It cannot test USF's login, real employer behavior, or transfers, which are invisible by design.

Interview lift is a hypothesis, not a six-month result.
About 750 signaled applications, at a baseline interview rate we assume to be 3% to 5%, cannot separate a modest lift from noise.
Hires, which take about two months in Greenhouse's vendor data (_Hire Standard_ 6), fall mostly after the pilot.
So month 6 reports interview rates descriptively, and the first full academic year tests the hypothesis with an analysis plan registered in advance.
Because students signal the jobs they fit best, that comparison shows an association, like Greenhouse's five-times figure, unless employers begin seeing tags in a randomly assigned order.
If signaled applications are reviewed no more often than unsignaled ones at the same employers, we will report that signals did not change employer behavior and will not recommend continuing.

Overall accuracy can hide gaps between groups (Chagal-Feferkorn, "Class 12"), so we report verification as two error rates: eligible people wrongly blocked, and ineligible sign-ups wrongly admitted.
Failures are counted at the issuer and in the manual-path log, Career Services contacts students who fail, with consent, and group breakdowns come from the voluntary survey.
Next to each gap we report the impact ratio from class, one group's rate divided by the highest group's, where under four-fifths is the usual warning sign (Chagal-Feferkorn, "Class 11").
Federal guidelines use that ratio as a rule of thumb (29 C.F.R. § 1607.4), though the Equal Employment Opportunity Commission (EEOC) listed them for rescission ("EEOC's Regulatory Agenda").
On 16 October 2026 the EEOC sent a final rule rescinding their interpretive portions for White House review, with an effective date expected in January 2027 (Kelly and Shivers), and the rule was still under review on 9 November 2026 (United States, Office of Information and Regulatory Affairs).
No single fairness measure fits every decision (Abu-Elyounes 2), so we use equal error rates for verification, a usage gap for signals, and no outcome quotas for employers.
Results for groups under 30 are directional.

=== Legal Compliance

Most hiring and privacy law regulates employers and decision tools, and Signal is neither, but several laws still reach it.
Table 4 assumes that USF operates Signal, with statuses current as of 9 November 2026.
The course described five ways to limit technology's harms: market forces, voluntary standards, policy measures, rules set in advance (ex-ante legislation), and liability after harm (ex-post legal liability) (Chagal-Feferkorn, "Class 5").
Signal follows the rules set in advance and adds voluntary standards: a charter, published audits, and review triggers.

#figure(
  kind: table,
  caption: [Legal Compliance Matrix],
  table(
    columns: (1.0fr, 2.3fr, 1.4fr, 1.6fr),
    table.header([Law or authority], [Why it may apply to Signal], [How Signal complies], [Open question or residual risk]),
    [Title VII of the Civil Rights Act, the Age Discrimination in Employment Act (ADEA), and the ADA], [Favoring signaled applicants could cause a disparate impact (42 U.S.C. § 2000e-2(k); 29 U.S.C. § 623(a)); the ADA reaches criteria that "screen out" and any "contractual or other arrangement" with that effect (42 U.S.C. § 12112(b)(2), (b)(6))], [Signal screens no one; filtering is banned; impact ratios by group; a manual path; employers handle hiring accommodations], [Each law's employer includes "any agent" (42 U.S.C. § 2000e(b); 29 U.S.C. § 630(b); 42 U.S.C. § 12111(5)(A)); federal enforcement was deprioritized (Exec. Order No. 14,281), but private suits remain (Brower et al.); age and agency status below],
    [_Mobley v. Workday_], [July 2024: an agent theory against a screening vendor proceeded ("California Federal Court Clears Path"); March 2026: applicants may bring ADEA disparate-impact claims (_Mobley_)], [Signal accepts, rejects, refers, and ranks no one], [Class certification sought in September 2026 ("Class Action Weekly Wire"), with a hearing set for 9 March 2027 (Johnson); no ruling on certification or the merits],
    [Fair Credit Reporting Act (FCRA)], [Consumer report and reporting-agency definitions (15 U.S.C. § 1681a(d), (f)); discussed below], [Enrollment tag only; no outside data, score, or ranking], [Defensible but unsettled; tags pause if counsel finds Signal is a reporting agency],
    [Family Educational Rights and Privacy Act (FERPA)], [Enrollment status and degrees are directory information (34 C.F.R. § 99.3), released only with notice and opt-outs honored (34 C.F.R. § 99.37)], [Signed, dated consent before USF releases enrollment data, naming record, purpose, and recipients (34 C.F.R. § 99.30)], [Registrar review in month 1],
    [Federal Trade Commission (FTC) Act § 5], [Bars "unfair or deceptive acts or practices" (15 U.S.C. § 45(a)(1)); the FTC ordered Workado to back up its AI detector's accuracy claims (United States, Federal Trade Commission)], [The tag claims only checked enrollment; security claims match the design (Chagal-Feferkorn, "Class 15")], [Uncertain reach to a public university's free pilot; we meet its standard either way],
    [Sherman Act § 1 and the 2025 worker guidelines], [Bars restraints of trade (15 U.S.C. § 1); sharing employment information "through a third party's tool or product" may be illegal (United States, Dept. of Justice and Federal Trade Commission)], [No pay or job-terms data; no employer sees another's data], [Not formally withdrawn as of January 2026 ("2026 Antitrust Year in Preview"), and we found no withdrawal through 9 November 2026],
    [Illinois HB 3773], [Since 1 January 2026, employers may not use AI in hiring "that has the effect of subjecting employees to discrimination" and must give notice (775 Ill. Comp. Stat. 5/2-102(L))], [No AI model in Signal; notice language for jobs located in, or open to applicants in, Illinois], [Proposed rules withdrawn in June 2026 ("Illinois Postpones")],
    [Colorado SB 26-189], [From 1 January 2027, notice before automated decision technology materially influences a consequential decision ("Inside Colorado's Senate Bill 26-189")], [A fixed eligibility rule makes no hiring decision; notice language for Colorado jobs], [Proposed rules revised on 6 October 2026 and heard on 26 October; not adopted as of 3 November 2026 (Colorado, Office of the Attorney General; Lazzarotti and Avelino)],
    [New York City Local Law 144], [Bias audit and notice before using an automated employment decision tool (New York City, Dept. of Consumer and Worker Protection)], [The tag comes from a fixed rule and a code check, not a model], [New York City jobs excluded unless the employer confirms its audit position],
    [California rules], [Automated decisionmaking rules from 1 January 2027 (California, Privacy Protection Agency) and civil rights rules on automated-decision systems (California, Civil Rights Dept.); the "No Robo Bosses Act" (Chagal-Feferkorn, "Class 12"), signed as SB 947 on 30 September 2026 and covering discipline and termination, not hiring, from 1 July 2027 (Ochs and Zagger)], [Design reference for notice and records], [Doubtful reach to a USF pilot; relevant to California jobs],
    [Florida privacy and AI law], [No AI-in-employment statute; the 2026 AI Bill of Rights, which did not address hiring, died in the regular session (Florida, Senate, _CS/SB 482_), and a version filed for an April 2026 special session also died (Florida, Senate, _SB 2-D_); the Digital Bill of Rights exempts universities (Fla. Stat. § 501.703(2))], [Breach notice within 30 days if covered personal information is involved (Fla. Stat. § 501.171(4)(a))], [Graduate sign-in data is the likeliest trigger],
    [Florida public records law], [Records made or received for official business, including by private agents, are public (Fla. Stat. § 119.011) and may be destroyed only under approved retention schedules (Fla. Stat. § 257.36(6))], [Student education records stay "confidential and exempt" (Fla. Stat. § 1006.52(1)); employers are told before signing], [Redemption records, outcome reports, review rates, and the employer list are likely public],
    [ADA Title II web rule], [USF's web content and apps must meet WCAG 2.1 Level A and AA by 26 April 2027 (28 C.F.R. pt. 35, subpart H)], [WCAG 2.2 AA audit before launch], [Low],
    [Common Rule for human subjects research], [Research "designed to develop or contribute to generalizable knowledge" (45 C.F.R. § 46.102)], [IRB approval is the month-3 gate; participants are 18 or older], [The survey and interviews may be exempt (45 C.F.R. § 46.104(d)(2)); the IRB decides how to review the live pilot],
    [Illinois Biometric Information Privacy Act (BIPA; V2 only)], [\$1,000 per negligent and \$5,000 per intentional or reckless violation, or actual damages if greater (740 Ill. Comp. Stat. 14/20)], [V1 collects no biometrics], [In April 2026 the Seventh Circuit applied a one-recovery-per-person limit retroactively ("Seventh Circuit Limits")],
    [European Union (EU) AI Act], [AI "intended to be used for the recruitment or selection of natural persons" is high-risk (European Union, Regulation (EU) 2024/1689)], [Not binding in Florida; Signal evaluates no one], [High-risk duties now start 2 December 2027 (European Union, Regulation (EU) 2026/1744)],
    [North Korean IT-worker advisories], [Guidance recommends background and biometric checks (United States, Dept. of State et al.) and identity checks "throughout the employment of any remote worker" (United States, Federal Bureau of Investigation)], [Signal is not a fraud screen, and the agreement says so], [No safe harbor],
  ),
)
#table-note[_Note_: Court dockets and California's legislative site could not be opened, so the statuses of _Mobley_'s class-certification motion, _Kistler_, the Illinois rules, the antitrust guidelines, the Seventh Circuit BIPA ruling, and SB 947 rest on the law-firm and legal news reports cited.]

The Fair Credit Reporting Act is our largest open question.
A consumer report is information bearing on "character, general reputation, personal characteristics, or mode of living" that is used for employment (15 U.S.C. § 1681a(d)).
A consumer reporting agency furnishes such reports to third parties "for monetary fees, dues, or on a cooperative nonprofit basis" (15 U.S.C. § 1681a(f)).
Being free is no defense, since a university service shared by employers could be read as cooperative and nonprofit.
Our defense has two parts.
An enrollment tag arguably bears only weakly, if at all, on the listed traits.
And the Act excludes reports "solely as to transactions or experiences between the consumer and the person making the report" (15 U.S.C. § 1681a(d)(2)(A)(i)), which fits because USF reports only its own records.
In _Kistler v. Eightfold AI_, applicants allege that an AI hiring vendor is an unregistered consumer reporting agency (Yona), and the court had not ruled on dismissal as of 20 October 2026 ("_Kistler v. Eightfold AI_ Lawsuit").
Federal guidance that called algorithmic worker scores often consumer reports (United States, Consumer Financial Protection Bureau, "Consumer Financial Protection Circular 2024-06") was withdrawn in May 2025 (United States, Consumer Financial Protection Bureau, "Withdrawn Guidance").
So our position is defensible but unsettled.
Counsel reviews it in month 1, the design limits help (no outside data, score, or ranking), and employer-facing tags pause if counsel finds that Signal is a reporting agency.

Two employment-law theories need their own answer.
The first is employment-agency status.
Title VII covers anyone who regularly undertakes, with or without pay, "to procure for employees opportunities to work for an employer" (42 U.S.C. § 2000e(c)), and the ADEA is similar (29 U.S.C. § 630(c)).
Such an agency may not "classify or refer for employment" anyone on a protected basis (42 U.S.C. § 2000e-2(b)) or because of age (29 U.S.C. § 623(b)).
The _Mobley_ court dismissed this theory against a software vendor ("California Federal Court Clears Path"), but a career office that recruits employers and coaches students sits closer to the role.
Signal refers, selects, and ranks no one, and every eligible student carries the same tag, which lowers the risk without removing it.

The second theory is age.
Eligibility rests on enrollment and graduation, not age, and the tag shows no graduation date.
But enrollment correlates with age, so an employer that favors tagged applicants could favor younger people.
The agreement bars using tags as a proxy for age, and phase 2 opens Signal beyond students.
In the Eleventh Circuit, which covers Florida, applicants cannot bring age disparate-impact claims under the ADEA (_Villarreal_), though a California court allowed them in 2026 (_Mobley_).
Disparate-treatment claims remain everywhere.

The strongest case that Signal is unlawful runs as follows.
A tag saying a person is eligible bears on employability, and a university service shared by employers operates on a cooperative nonprofit basis, so Signal is a consumer reporting agency.
A credential employers rely on also makes USF an agent or employment agency in hiring, which could create a disparate impact for older or disabled applicants.
The reply is that an enrollment tag bears only weakly, if at all, on the listed traits, and USF reports only its own records.
Nor does Signal perform the delegated screening that kept the agent theory alive in _Mobley_: attaching a signal changes what an employer knows about one application; it does not choose among applicants.
We think the reply is stronger for V1.
The first case is much stronger for V2, whose biometric check would reject some real people more often than others.

Liability follows the same design.
Students accept terms of use and employers sign the participation agreement, each a contract formed by offer, acceptance, and consideration.
Courts may refuse one-sided limitation-of-liability clauses imposed on users with no bargaining power (Chagal-Feferkorn, "Class 6"), so our terms do not shift the risk of Signal's errors onto students.
Applicants who never use Signal are third parties, so their claims fall under tort.
Of negligence's four elements (duty, breach, damage, and causation), causation is their hard one, because the employer's own decision stands between Signal and any harm.
Their realistic claim is disparate impact against an employer that favors signals.
We accept a duty of care in verification accuracy and data security.
Of the reasons AI liability is hard (Chagal-Feferkorn, "Class 6"), Signal has no black box, since its rules are fixed code.
It reduces but does not remove the "more players" problem, so the terms and agreement say whether USF IT, Career Services, the cloud provider, or the employer answers for each part.
Rachum-Twaig argues that existing regimes fit AI-based systems poorly (1141).
He proposes a monitoring duty (1169), emergency brakes (1170), and ongoing support and patching duties (1171), roles that Signal's metrics, review triggers, and Continuing Support plan fill.

This is a class proposal's analysis, not legal advice.
Before launch, outside counsel reviews the FCRA position, employment-agency status, the FERPA route, the records retention schedule, whether advisory board meetings must be public, and the antitrust terms of the participation agreement.
