#import "../template.typ": *

== Alternate Positions Considered

We reached our position through two rounds of research and our group's discussion of them.
No major decision came down to a split vote, but several early positions changed as evidence came in.
The first round, on 1 October, ended in a brief that ranked eight candidate projects and put Signal third.
We compared the eight on whether 10 graduates could build them in six months, the depth of their ethical and legal questions, their local impact, and whether anyone already offered them.

One question was whether regulation, such as limits on auto-apply tools or ghost postings, would do more than another tool.
Rules may come, but law lags behind technology (Chagal-Feferkorn, "Class 2"), and a pilot can produce evidence in six months that a future rule could use.

Of the other projects, ShiftProof and Second Look came close.
ShiftProof, a tool for gig nurses to record shift offers and compare pay anonymously, depended on screenshots inside apps that can block them and needed a worker organization as a partner.
Second Look would have measured human review of AI hiring decisions, but only if employers chose to measure their own rubber-stamping.
Although the brief ranked Signal third, we chose it because the problem reaches every entry-level applicant and other job markets already use scarce signals.
It also raises questions the course covers: who benefits from scarcity, who identity checks leave out, and how much personal data a hiring tool should hold.

The second round, on 7 and 8 October, produced eight research reports from Gemini Deep Research, including comparisons of two verification designs and three ways of delivering Signal.
Before relying on them, we had Claude agents check every claim against its source.
Of 297 claims, 104 were only partly right and 29 were disputed (see table 9), which is why this report cites only original sources.

For delivery, we chose a vendor-neutral USF pilot and will publish the specification afterward.
An open standard alone would hold the least data, but nothing in six months would show anyone adopting it.
Our own hiring platform would compete with Greenhouse and LinkedIn and hold the most data.
Partnering with an incumbent would reach more employers, but it would test one vendor's design with outcomes the vendor controls.

V1, our verification design, uses USF single sign-on for students and a Career Services check for recent graduates.
We weighed V2 seriously because the utilitarian count in Group Position favors it: it would reach anyone and be harder to fake, and it resembles what some employers already buy ("Greenhouse and CLEAR").
Against it, 2019 tests by the National Institute of Standards and Technology (NIST) found that face-matching errors differ by demographic group.
False-positive rates, which decide how easily an impostor passes, "often vary by factors of 10 to beyond 100 times."
The false-negative differences that decide how often a real person is rejected were much smaller, and both depend on the algorithm (Grother et al. 2).
V2 would also bring in biometric privacy law and shut out people without a standard photo ID, and it would not stop schemes built on real stolen identities.

We decided against detecting AI writing because of the detector results in Group Position.
On the number of signals, more is not clearly better (see the residency evidence below), and one a month, as in Greenhouse's Dream Job ("Greenhouse Launches Dream Job"), leaves little room across a search.
Letting signals differ got the same scrutiny, since the utilitarian count also favors bidding.
The strongest case against identical signals comes from an interview auction at one professional master's program.
Students of high desirability who won with bids one standard deviation above the mean were about 14 percentage points more likely to be hired than invitees of similar desirability, but only at less desirable firms (Laschever and Weinstein 20).
We gave up that information to keep signals equal, and we ruled out paid or weighted signals, which favor applicants with money.

On what employers owe applicants, we changed our minds.
Our first draft required employers to answer every signaled application within 10 business days, but that would have kept them from joining, and it became an optional pledge.
We kept anonymous tokens because account-bound signals, tied to the applicant's account so Signal knows where each one went, would create a record linking students to jobs.
Account-bound signals would block transfers, though, so that version stays ready behind a switch.

Job seekers in a weak market would say that volume matters more to them than a way to show interest.
They have a point, and normal applications stay unlimited.
Disability advocates and international students would point out that AI writing tools level the field for people whose skills do not show in polished corporate English, one more reason Signal never checks authorship.

Labor advocates would say the burden belongs on employers, who created much of the problem with ghost jobs and thin recruiting staffs, and that a signal spent on a posting with no intent to hire is lost.
We agree on both counts.
Employers list only open jobs, students see each employer's review rate, and a signal sent to a job that closes unreviewed is refunded.
Employers themselves would object that a third party should not tell them how to read applications or ask for their hiring data.
The agreement does both, and we kept it small for that reason: it asks only for codes, dates, and counts, and its only penalty is a pause.
Burned-out recruiters would want a filter.
We will not offer one, because a filter turns a missing signal into a rejection.

Researchers who study inequality raise the objection we consider most serious, that scarcity helps people who are already ahead.
The residency evidence points both ways.
Researchers at the National Resident Matching Program (NRMP), which runs the residency match, found the signaling effect stronger for graduates of MD programs than for osteopathic (DO) and international graduates in two specialties, but the reverse in internal medicine (Byrd et al.).
In general surgery, signals raised the odds of being ranked for every applicant type, more so for DO and international graduates (Pakdaman et al. 5).
Because we cannot predict which pattern Signal will follow, the pilot measures the gap in signal use between first-generation and other students, coaching starts with first-generation students, and a large gap is a review trigger (table 6).

Privacy advocates would argue that a registry of verified workers becomes surveillance infrastructure, and that "nothing to hide" ignores identity theft, profiling, and chilling effects (Chagal-Feferkorn, "Class 9").
The anonymous tokens described above address this.
Disability-rights lawyers would treat a selfie check as a legal risk.
Under the Americans with Disabilities Act (ADA), criteria that "screen out or tend to screen out" people with disabilities can be unlawful (42 U.S.C. § 12112(b)(6)), which is part of why V2 stays out.
People outside the university would point out that a USF login leaves them out.
Phase 2 is the first step toward them, opening Signal to all USF students and then to CareerSource Tampa Bay.

Goodhart's law, which Strathern states as "When a measure becomes a target, it ceases to be a good measure" (308), suggests that people will trade signals once signals matter.
Signal blocks bots and reuse, but it cannot stop a student from giving a signal away, and we measure the transfers we can detect.
A different risk is the portability trap, in which a solution built for one social context misleads or harms in another (Selbst et al.).
Abu-Elyounes makes the same point: "an algorithm that leads to fairer results in college admission cannot necessarily be used to solve problems in hiring" (54).
Our answer is that the consent screen passes only an eligibility tag from the university to employers, and we treat the pilot as evidence for a next step.

We could not resolve two of these objections.
Scarce signals may still do the most for applicants who are already ahead, and some employers may not act on signals at all.
We measure the first through the first-generation gap described above and the second through the share of signaled applications a person reviewed (table 3).
Before submission, all six members review this section and confirm that it treats these views fairly.

#pagebreak(weak: true)
