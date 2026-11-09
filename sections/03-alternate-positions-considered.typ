#import "../template.typ": *

== Alternate Positions Considered

We reached our position through two rounds of research and group discussion, without a split vote on any major decision, and several early positions changed as evidence came in.
The first round produced eight candidate projects.
We compared them on whether 10 graduates could build them in six months, the depth of their ethical and legal questions, their local impact, and whether anyone already offered them.
We then checked every claim in our AI research reports against its source.
Of 297 claims, 104 were only partly right and 29 were disputed (see table 9).

Some would say the answer is regulation, such as limits on auto-apply tools or ghost postings, not another tool.
Rules may come, but law lags behind technology (Chagal-Feferkorn, "Class 2").
A pilot can produce evidence in six months that a future rule could use.

Two other projects came close.
ShiftProof, a tool for gig nurses to record shift offers and compare pay anonymously, depended on screenshots inside apps that can block them and needed a worker organization as a partner.
Second Look, which would have measured human review of AI hiring decisions, depended on employers choosing to measure their own rubber-stamping.
We chose Signal because the problem reaches every entry-level applicant and the mechanism has precedent.
Its questions are also this course's: who benefits from scarcity, who identity checks leave out, and how much personal data a hiring tool should hold.

The first choice inside Signal was delivery.
An open standard alone would hold the least data, but nothing in six months would show anyone adopting it.
Our own hiring platform would compete with Greenhouse and LinkedIn and hold the most data.
Partnering with an incumbent would reach more employers, but it would test one vendor's design with outcomes the vendor controls.
So we chose a vendor-neutral USF pilot and will publish the specification afterward.

The second choice was verification.
V1 uses USF single sign-on for students and a Career Services check for recent graduates.
V2 reaches anyone, is harder to fake, and resembles what some employers already buy ("Greenhouse and CLEAR").
But 2019 tests by the National Institute of Standards and Technology (NIST) found that face-matching errors differ by demographic group.
False-positive rates, which decide how easily an impostor passes, "often vary by factors of 10 to beyond 100 times."
The false-negative differences that decide how often a real person is rejected were much smaller, and both depend on the algorithm (Grother et al. 2).
V2 also brings in biometric privacy law, shuts out people without a standard photo ID, and would not stop schemes built on real stolen identities.

The third choice was whether to detect AI writing, which the detector evidence above ruled out.
The fourth was how many signals to give and whether they could differ.
More is not clearly better (see the residency evidence below), and one a month, as in Greenhouse's Dream Job ("Greenhouse Launches Dream Job"), leaves little room across a search.
The strongest case against identical signals comes from an interview auction at one professional master's program.
Students of high desirability who won with bids one standard deviation above the mean were about 14 percentage points more likely to be hired than invitees of similar desirability, but only at less desirable firms (Laschever and Weinstein 20).
We gave up that information to keep signals equal and ruled out paid or weighted signals, which favor applicants with money.

The fifth choice was what employers owe applicants.
Our first draft required employers to answer every signaled application within 10 business days, which would have kept employers from joining, so it became an optional pledge.
The sixth choice was anonymity.
Account-bound signals, tied to the applicant's account so Signal knows where each one went, would block transfers.
We kept anonymous tokens because account-bound signals create a record linking students to jobs, and the account-bound version stays ready behind a switch.

Groups outside our team would object, each with a fair point.
Disability advocates and international students would argue that AI writing tools level the field for people whose skills do not show in polished corporate English, which is why Signal never checks authorship.
Labor advocates would say the burden belongs on employers, who created much of the problem with ghost jobs and thin recruiting staffs.
They would add that a signal spent on a posting with no intent to hire is lost.
We agree.
So employers list only open jobs, students see each employer's review rate, and a signal sent to a job that closes unreviewed is refunded.

Researchers who study inequality would warn that scarcity helps people already ahead, and we consider this the most serious objection.
The residency evidence is mixed.
Researchers at the National Resident Matching Program (NRMP), which runs the residency match, found the signaling effect stronger for graduates of MD programs than for osteopathic (DO) and international graduates in two specialties, but the reverse in internal medicine (Byrd et al.).
In general surgery, signals raised the odds of being ranked for every applicant type, more so for DO and international graduates (Pakdaman et al. 5).
So we measure it, coach first-generation students first, and treat a large gap in signal use as a review trigger.

Privacy advocates would argue that a registry of verified workers becomes surveillance infrastructure, and that "nothing to hide" ignores identity theft, profiling, and chilling effects (Chagal-Feferkorn, "Class 9").
So Signal keeps no record linking a student to where they signaled.
Disability-rights lawyers would add that a selfie check is a legal risk.
Under the Americans with Disabilities Act (ADA), criteria that "screen out or tend to screen out" people with disabilities can be unlawful (42 U.S.C. § 12112(b)(6)), which is part of why V2 stays out.
People outside the university would point out that a USF login excludes them, and phase 2 widens access.

Gaming skeptics would cite Goodhart's law, which Strathern states as "When a measure becomes a target, it ceases to be a good measure" (308).
Once signals matter, people will trade them, so we block bots and reuse, admit that a student can give a signal away, and measure what we can see.
Sociotechnical critics would warn of the portability trap, in which a solution built for one social context misleads or harms in another (Selbst et al.).
Abu-Elyounes makes the same point: "an algorithm that leads to fairer results in college admission cannot necessarily be used to solve problems in hiring" (54).
So the consent screen moves only an eligibility tag into hiring, and the pilot is evidence for a next step.

Job seekers in a weak market would say they need volume, not sincerity, which is fair, so normal applications stay unlimited.
Employers would say a third party should not tell them how to read applications or ask for their hiring data.
The agreement does both, so it asks only for codes, dates, and counts, and its only penalty is a pause.
Burned-out recruiters would want a filter, which we withhold because it turns a missing signal into a rejection.

These exchanges changed our design.
The response promise became an optional pledge, biometrics and AI-writing detection stayed out, and we kept anonymous tokens while admitting they allow transfers.
Two objections remain open: scarcity may favor applicants already ahead, and employers may ignore signals.
We built measurements around both.

#pagebreak(weak: true)
