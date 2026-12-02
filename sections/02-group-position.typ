#import "../template.typ": *

== Group Position

The question we took from these facts is simple to ask and hard to answer: when applying costs almost nothing, how can an employer tell which applicants want the job, without anyone giving up fairness, access, or privacy to prove it?
We treat it mainly as a problem of information.
A nearly free application says little about interest, and screening more of them, by people or by software, does not put that information back.

Our position is that an applicant should be able to show an employer which jobs they want most, in a way the employer can believe.
They should not have to give up privacy, hand over biometrics, pay, or be judged on how they wrote the application to do it.
Employers still make every hiring decision.

"Signal" is our way to do that.
It is a free app that we propose to pilot at USF. We ask for \$100,000 and six months, with a team of 10 recent USF computing graduates to build and run it.
Each month a student or recent graduate of Bellini College, USF's computing college, signs in to the app, consents to USF confirming that they are eligible, and collects three signals, which are anonymous digital tokens.
Spending one on a job application tells that employer the job was one of at most three top choices that month.
USF confirms eligibility itself, through the university login for students and a check by its Career Services office for recent graduates, and the pilot runs at Bellini alone.

Signal addresses the interest problem and nothing else.
It is not a fraud screen; it does not stop stolen-identity schemes, and it tells employers nothing about ability.
Employers judge both with their own checks.
We chose to do one narrow thing and be clear about the rest.

=== Five Conflicts in the Design

The design forced us through five conflicts.
The first is information against privacy: employers want to know more about applicants, and applicants want to be known less. We handle it with anonymous tokens on the technical side and a consent screen on the legal side @cf-class-9.
The second is equality against expression, because giving everyone identical signals keeps a person from showing how much more they want one job than another.
The third is security against access. Our design relies on USF's own checks, and the main alternative we weighed would instead open Signal to anyone by matching a government ID against a selfie.
Stronger identity checks stop more invented and duplicate accounts, but they also shut out more real people.
The fourth is privacy against enforcement, since tokens that cannot be traced to a student also cannot be stopped from changing hands.
The fifth is accountability against adoption; every duty we put on employers makes them less willing to join.

=== How We Ranked the Ethical Theories

To settle those conflicts we tested the design against the three ethical theories taught in class @cf-class-3.
A utilitarian reading, which judges a choice by the total good it does, favors Signal because it helps recruiters find interested applicants sooner and lets applicants show where their interest lies.
A deontological reading, which judges it by rights and duties whatever the outcome, supports its equal treatment and consent: everyone eligible gets the same three signals, nobody surrenders a face scan, and Signal never decides where a signal goes.
Virtue ethics looks at character: it asks applicants to be honest about where they most want to work, and we owe the same honesty about what Signal cannot do.
We added two theories from outside the lecture, both about the people a design can leave out.
Rawls asks whether an arrangement works to the benefit of the least advantaged @rawls2001[pp. 42-43], and the capabilities approach asks, "What is each person able to do and to be?" @nussbaum2013[p. 18].

These five do not always agree, though.
On the second and third conflicts, the utilitarian and deontological readings give opposite answers, and a design can only be built one way.
On security against access, a utilitarian count favors the ID-and-selfie version over ours.
It reaches more people and makes invented and duplicate accounts harder across that wider group, though it would not stop stolen-identity schemes, and its privacy and exclusion costs fall on a minority.
On equality against expression, the same count favors letting applicants bid, putting more weight on the jobs they want most, since larger bids tell employers more.
The deontological answer is no to both: a face scan as the price of entry conflicts with privacy, and bidding conflicts with equal standing.

The easy way out would have been to say that we considered every theory and chose what fit our goals best... but that reasoning has a hole in it. It never says which theory wins when two of them collide, so each time we could have sided with whichever one backed the answer we already liked.
To close that hole we fixed a ranking once and held every later choice to it: rights, then fair access, then the most good.

Rights come first: consent, privacy, and equal treatment of everyone eligible, the deontological concerns, are limits that no utilitarian gain can override.
Fair access, the Rawlsian concern, comes second.
We treat it as a duty and not a limit, because every version we could build in six months leaves someone out; the duty shapes who gets help first and is the reason to reach past Bellini.
Inside those limits and under that duty we choose the design that does the most good, which is where the utilitarian count gets its say.

That ranking settles both disagreements above.
On identity checks, privacy outranks reach, so Signal uses USF's own checks instead of an ID and a selfie, and it reaches fewer people.
On bidding, equal treatment outranks information, so every signal is worth the same, and employers learn less.
In both cases the utilitarian gain was real, and we gave it up.

The two remaining theories govern how we would run the pilot, not what we build.
Virtue ethics asks for honesty and care.
Honesty means saying plainly what Signal cannot do.
Care means watching for the students who could get the least out of it. A student who is the first in the family to attend college may have fewer people to ask where a signal is best spent, so the pilot would include peer coaching on using signals, offered to first-generation students first.
The capabilities approach asks what a person is actually able to do, and it bears most on the eligibility check.
A student wrongly blocked at sign-in loses the ability to signal at all, so we would count failed checks and act when they pass a set rate (see table 6 in Impact Analysis).

Fair access, second in that ranking, is the duty our own design meets least well.
By the Rawlsian test, Bellini's computing students are not the least advantaged job seekers in Tampa Bay.
We start with them because the university login, Career Services, and an Institutional Review Board (IRB), which approves research with people, are all at USF, and that is where we can test the mechanism safely.
The ID-and-selfie version would reach more of the people the pilot leaves out, and losing that is a real cost.
Inside the pilot, the first-generation coaching meets part of the duty, and it is met in full only if phase 2, the expansion we plan if the pilot succeeds, takes Signal beyond Bellini. Even then, the order (the rest of USF, then CareerSource Tampa Bay, the regional workforce board) does not put the least advantaged first, which limits how well we meet it.

=== Rules That Follow from Our Position

Our position says no one should be judged on how they wrote an application, so Signal checks one thing: that a real, unique, eligible person received the signal.
It does not check who wrote the application, and it does not test skill.
The reason is evidence, not convenience.
In 2023 tests, seven widely used AI detectors flagged an average of 61.3% of 91 essays written for the TOEFL, an English test for non-native speakers, as AI-generated @liang2023.
Detectors like these can wrongly flag writing by non-native English speakers, and in our judgment they would also penalize applicants who use assistive writing tools.
So leaving authorship unchecked is an accessibility decision as much as a technical one.
Onboarding tells students that Signal does not check how an application was written and that each employer sets its own rules on AI use.

Several smaller rules follow from the same position, because showing interest is the applicant's choice.
A missing signal is never a reason to reject an application, and the employer portal, where recruiters check signals, never labels one as unsignaled. An employer may read signaled applications first, though, so going without a signal can cost a place in line.
We tell students that unused signals expire at the end of each month, which makes saving them pointless, but Signal never spends a signal on anyone's behalf.
A signal spent by an AI agent counts if the student allowed it; only the student's login collects the month's three, which caps an agent at three, though Signal cannot tell who chose the job.
And Signal stays free for applicants.

=== Beyond Compliance

In class, Dr. Chagal-Feferkorn asked whether complying with the law is enough @cf-class-5.
For Signal it is not.
Signal could satisfy every law we review under Legal Compliance (table 4) and still disadvantage first-generation students or people outside the university, so it adds three things no law requires: coaching, published audits, and set thresholds that force a review.

We also learned in class that every line of code "encodes decisions about what users can and cannot do" @cf-class-2.
Where Signal's own code runs, we write the safeguards into it: the portal never displays "unsignaled," and the service that issues signals never gives anyone a fourth in a month (a refund only restores one already spent on a job the employer never reviewed).
Inside employers' hiring software, which Signal does not control, we rely on the participation agreement each employer signs and on checking what share of signaled applications each employer reviews.

That leaves the question of who answers when something goes wrong.
We do not count recruiter review as a safeguard against unfair rejection. (Catching signals that changed hands does depend partly on recruiters' reports.)
A human in the loop shifts responsibility to the person who understands the system least @cf-class-8, and we did not want our safety case to rest on that person.
Nor can we pass responsibility to a vendor: if a later version bought face matching and that tool turned out to be biased, the bias would be ours, because we would still answer for a tool we chose.
