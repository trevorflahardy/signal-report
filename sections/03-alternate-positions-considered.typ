#import "../template.typ": *

== Alternate Positions Considered

We reached our position through two rounds of research and our group's discussion of each one.
No major decision came down to a split vote.
That does not mean every choice was obvious; several of our early positions changed as the evidence came in, and this section records what we gave up each time.

=== How We Got to Signal

The first round, on 1 October, ended in a brief that ranked eight candidate projects and put Signal third.
We compared the eight on four things: whether 10 graduates could build it in six months, how deep its ethical and legal questions went, its local impact, and whether anyone already offered it.

We first had to ask whether a tool was the right answer at all.
Regulation, such as limits on auto-apply tools or ghost postings, might do more than another piece of software.
Rules may come, but law lags behind technology @cf-class-2, and a pilot can produce evidence in six months that a future rule could use.

The brief ranked ShiftProof first and Second Look second.
ShiftProof, a tool for gig nurses to record shift offers and compare pay anonymously, depended on screenshots inside apps that can block them, and it needed a worker organization as a partner before it could help anyone.
Second Look would have measured human review of AI hiring decisions, but only if employers chose to measure their own rubber-stamping.
We chose Signal over both.
Our planning notes named two large risks for it, that employers may ignore signals and that Greenhouse and LinkedIn already offer similar features, but neither product is both free to applicants and usable on any hiring system, so there is still something to test.
The problem reaches every entry-level applicant, including our own classmates, and other job markets already use scarce signals.
It also raises questions the course covers: who benefits from scarcity, who identity checks leave out, and how much personal data a hiring tool should hold.

The second round, on 7 and 8 October, produced eight research reports from Gemini Deep Research, an AI research tool, including comparisons of two verification designs and three ways of delivering Signal.
We did not trust them as written.
Before relying on anything in them, we had a second AI system, Claude, check every claim against its source.
Of 297 claims, 104 were only partly right and 29 were disputed (see table 9 in the appendix), which is why the body of this report cites none of those reports. It cites original sources where they could be opened, and a law-firm or news report where they could not (the note under table 4 lists the legal ones).

=== Choices Inside Signal

For delivery, we chose a vendor-neutral USF pilot and will publish the specification afterward.
An open standard alone would hold the least data, but nothing in six months would show anyone adopting it.
Our own hiring platform would compete with Greenhouse and LinkedIn and hold the most data.
Partnering with an incumbent would reach more employers, but it would test one vendor's design with outcomes the vendor controls.

Verification was the hardest of these choices.
Our design uses USF's login for students and a Career Services check for recent graduates.
We weighed the ID-and-selfie version seriously because the utilitarian count in Group Position favors it: it would reach people outside the university and make invented accounts harder there, and it resembles what some employers already buy @greenhouse-clear.
Against it, 2019 tests by the National Institute of Standards and Technology (NIST) found that face-matching errors differ by demographic group.
False-positive rates, which decide how easily an impostor passes, "often vary by factors of 10 to beyond 100 times."
The false-negative differences that decide how often a real person is rejected were much smaller, and both depend on the algorithm @grother2019[p. 2].
An ID-and-selfie check would also bring in biometric privacy law and shut out people without a standard photo ID.
And that extra protection would not extend to the schemes in the Problem Description, which are built on real stolen identities.

We decided against detecting AI writing because of the detector results in Group Position.
On the number of signals, we looked at what other markets allow.
Economics allows two in a hiring cycle and political science allows up to three, while orthopaedic surgery residency allowed 30 and nearly every applicant used them all (the evidence is under Why Scarce Signals Work in the Proposed Solution).
One a month, as in Dream Job, Greenhouse's feature for flagging a favorite application @greenhouse-dream-job, leaves little room across a whole search.
We chose three a month, which is close to the academic markets in number, though ours renews every month.
Three is a judgment and not a finding, so the pilot checks whether it is scarce enough to mean something.
Letting signals differ in strength got the same scrutiny, since the utilitarian count also favors bidding.
The strongest case against identical signals comes from an interview auction at one professional master's program, where students bid points for interview slots.
Students of high desirability who won with bids one standard deviation above the mean were about 14 percentage points more likely to be hired than invitees of similar desirability, but only at less desirable firms @laschever2021[p. 20].
That is real information, and we gave it up to keep signals equal.
We also ruled out paid or weighted signals, which favor applicants with money.

On what employers owe applicants, we changed our minds.
Our first draft required employers to answer every signaled application within 10 business days.
That duty would have kept employers from joining, so it became an optional pledge.
We kept anonymous tokens because account-bound signals, tied to the applicant's account so Signal knows where each one went, would create a record linking students to jobs.
Account-bound signals would expose most transfers, though, so that version stays ready behind a switch.

=== Objections from Outside the Group

This part does for Signal what the last step of the RESOLVEDD strategy from class asks for: each group the decision affects makes its strongest argument against it, and we either show how we considered the argument or change the design @cf-class-23.

Job seekers in a weak market would say that volume matters more to them than a way to show interest.
They have a point, and normal applications stay unlimited.
Disability advocates and international students would point out that AI writing tools level the field for people whose skills do not show in polished corporate English.
We agree, and it is one more reason Signal never checks authorship.

Labor advocates would say the burden belongs on employers, who created much of the problem with ghost jobs and thin recruiting staffs, and that a signal spent on a posting with no intent to hire is lost.
We agree on both counts.
Employers list only open jobs, students see each employer's review rate, and a signal sent to a job that closes unreviewed is refunded.
Employers themselves would object from the other side: a third party should not tell them how to read applications or ask for their hiring data.
The participation agreement does both, and we kept it small for that reason. The data it asks for is limited to codes, dates, counts, and yes or no answers, and its only penalty is a pause.
Burned-out recruiters would want a filter.
We will not offer one, because a filter turns a missing signal into a rejection.

Researchers who study inequality raise the objection we consider most serious: scarcity helps people who are already ahead.
Medical residency programs also use signals, and the evidence from them points both ways.
Researchers at the National Resident Matching Program (NRMP), which runs the residency match, found the signaling effect stronger for graduates of MD programs than for osteopathic (DO) and international graduates in two specialties, but the reverse in internal medicine @byrd2025.
In general surgery, signals raised the odds of being ranked for every applicant type, more so for DO and international graduates @pakdaman2025[p. 5].
We cannot predict which pattern Signal will follow.
So the pilot measures the gap in signal use between first-generation and other students, coaching starts with first-generation students, and a large gap is a review trigger (table 6).

Privacy advocates would argue that a registry of verified workers becomes surveillance infrastructure, and that "nothing to hide" ignores identity theft, profiling, and chilling effects @cf-class-9.
The anonymous tokens described above are our answer.
Disability-rights lawyers would treat a selfie check as a legal risk and not only an ethical one.
Under the Americans with Disabilities Act (ADA), criteria that "screen out or tend to screen out" people with disabilities can be unlawful @usc-42-12112[§ 12112(b)(6)], which is part of why the selfie check stays out.
People outside the university would point out that a USF login leaves them out.
They are right.
Phase 2 is the first step toward them, opening Signal to all USF students and then to CareerSource Tampa Bay.

Two objections are about what happens to any measure once people care about it.
Goodhart's law, which Strathern states as "When a measure becomes a target, it ceases to be a good measure" @strathern1997[p. 308], suggests that people will trade signals once signals matter.
Signal blocks bots and reuse, but it cannot stop a student from giving a signal away, and we measure the transfers we can detect.
The other risk is the portability trap, in which a solution built for one social context misleads or harms in another @selbst2019.
Abu-Elyounes makes the same point: "an algorithm that leads to fairer results in college admission cannot necessarily be used to solve problems in hiring" @abuelyounes2020[p. 54].
Our answer is that the only thing Signal carries from the university to employers is one fact, that the student is eligible, and we treat the pilot as evidence for a next step, not as proof that the design travels.

=== What We Could Not Resolve

We could not resolve two of these objections.
Scarce signals may still do the most for applicants who are already ahead, and some employers may not act on signals at all.
We did not argue either one away. We measure the first only in part, through the first-generation gap described above, which shows who uses signals and not who benefits from them. We measure the second through the share of signaled applications a person reviewed (table 3), and each has a threshold at which we act.
All six of us have read this section and agree that it treats these views fairly.

#pagebreak(weak: true)
