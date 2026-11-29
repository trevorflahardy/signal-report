#import "../template.typ": *

== Group Position

The question we took from these facts is how an employer can tell which applicants want the job when applying costs almost nothing, without giving up fairness, access, or privacy.
We treat it mainly as a question of information: a nearly free application says little about interest, and screening more of them does not reveal it.
Our position is that an applicant should be able to show an employer which jobs they want most, in a way the employer can believe, without having to give up privacy, hand over biometrics, pay, or be judged on how they wrote.
Employers make every hiring decision, and preventing abuse is Signal's job, not the applicant's.

Signal addresses only the interest problem directly, by letting an applicant show interest in a way that costs something.
It is not a fraud screen and does not stop stolen-identity schemes, and it tells employers nothing about ability.
Employers judge both with their own checks.

We had to work through five conflicts in the design.
Employers want useful information and applicants want privacy, a trade-off we handle with anonymous tokens on the technical side and a consent screen on the legal side (Chagal-Feferkorn, "Class 9").
Equal signals keep a person from showing how much more they want one job.
Stronger identity checks would stop more fraud but shut out more real people.
Because the tokens are anonymous, we cannot block transfers, and every duty we put on employers makes them less willing to join.

We tested the design against the three ethical approaches taught in class (Chagal-Feferkorn, "Class 3").
A utilitarian reading favors Signal because it cuts wasted effort in hiring.
A deontological reading supports its equal treatment and consent, since everyone eligible gets the same three signals, nobody surrenders a face scan, and only the student decides where a signal goes.
Virtue ethics asks applicants to be honest about where they most want to work, and we owe the same honesty about what Signal cannot do.
Two further tests, applied below, come from Rawls, who asks whether an arrangement benefits the least advantaged (Rawls), and from the capabilities approach, which asks, "What is each person actually able to do and to be?"
(Nussbaum).

The frameworks do not always agree.
A utilitarian count favors V2, a government ID plus a selfie check, over our design, V1, which relies on the university login, because V2 reaches more people and stops more fraud while its privacy and exclusion costs fall on a minority.
The same count favors letting applicants bid more on the jobs they want most, since larger bids tell employers more.
We rank the frameworks because both options conflict with equal standing and privacy.
Rights and fair access, the deontological and Rawlsian concerns, are limits that no utilitarian gain can override, and within them we choose the design that does the most good.
Virtue and care then govern how we run the pilot, through that honesty about Signal's limits and through coaching that reaches first-generation students first.

The Rawlsian test applies to who gets the pilot, and it counts against our choice, because computing students in Bellini College at the University of South Florida (USF) are not the least advantaged job seekers in Tampa Bay.
We start with them because the university login, Career Services, and an Institutional Review Board (IRB), which approves research with people, are all at USF, where we can test the mechanism safely.
The test applies in full only once phase 2 takes Signal beyond Bellini; inside the pilot, the first-generation coaching is our partial answer.
Under the capabilities approach, a check that blocks a real person shrinks what that person can do, which is why verification failures trigger review.

Signal checks only that a real, unique, eligible person received the signal.
It does not check who wrote the application or test skill.
In 2023 tests, seven widely used AI detectors flagged an average of 61.3% of 91 essays written for the TOEFL, an English test for non-native speakers, as AI-generated (Liang et al.).
Detectors like these can wrongly flag writing by non-native English speakers, and in our judgment they would also penalize applicants who use assistive writing tools.
That makes leaving authorship unchecked an accessibility decision too.
Onboarding tells students that Signal does not check how an application was written and that each employer sets its own rules on AI use.

By the same reasoning, a missing signal is not a negative mark, and the portal never labels an application as unsignaled.
We tell students that unused signals expire at the end of each month, which makes saving them pointless, but Signal never spends a signal on anyone's behalf.
A signal spent by an AI agent counts if the student allowed it.
Only the student's login collects the month's three, which caps an agent at three, though Signal cannot tell who chose the job.
If a later version bought biased face matching from a vendor, the bias would be ours, because we would still answer for a tool we chose.
Signal also stays free for applicants.

In class, Dr. Chagal-Feferkorn asked whether complying with the law is enough (Chagal-Feferkorn, "Class 5").
For Signal it is not, because Signal could satisfy every law in table 4 and still disadvantage first-generation students or people outside the university.
It therefore adds coaching, review triggers, and published audits that no law requires.
We also learned in class that every line of code "encodes decisions about what users can and cannot do" (Chagal-Feferkorn, "Class 2").
Where Signal's own code runs, we write the safeguards into it: the portal never displays "unsignaled," and the issuer never issues a fourth signal.
Inside employers' hiring software, which Signal does not control, we rely on the agreement and a review-rate check.
We do not count recruiter review as a safeguard, because a human in the loop shifts responsibility to the person who understands the system least (Chagal-Feferkorn, "Class 8").
