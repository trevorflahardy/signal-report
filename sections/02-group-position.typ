#import "../template.typ": *

== Group Position

Our position is that a job application should be able to carry believable information about sincere interest.
It should do so without forcing the applicant to give up privacy, hand over biometrics, pay, or be judged on how they wrote.
Employers keep every hiring decision, and Signal, not the applicant, carries the burden of preventing abuse.
We read the facts above mainly as an information problem.
An application that costs almost nothing to send says little about interest, and screening more of them does not show which applicants most want the job.

Signal addresses one of the three problems above directly: it lets an applicant show interest in a way that costs something.
It does not stop stolen-identity schemes or restore information about ability, which employers judge with their own checks.
Signal is not a fraud screen.

Five conflicts shape the design.
Employers want useful information, and applicants want privacy, a trade-off that Signal answers with a technical mechanism, anonymous tokens, and a legal one, a consent screen (Chagal-Feferkorn, "Class 9").
Equal signals conflict with letting a person show how much they want one job.
Stronger identity checks stop more fraud but shut out more real people.
Anonymity means we cannot block transfers.
And every duty we put on employers makes them less willing to join.

We tested the design against the three ethical approaches taught in class (Chagal-Feferkorn, "Class 3").
A utilitarian reading favors Signal because it cuts wasted effort in hiring.
A deontological reading supports equal treatment and consent: everyone eligible gets the same three signals, nobody surrenders a face scan, and only the student decides where a signal goes.
Virtue ethics asks applicants to say honestly where they most want to work, and it asks the same candor of us about what Signal cannot do.
Rawls asks whether an arrangement benefits the least advantaged (Rawls).
The capabilities approach asks, "What is each person actually able to do and to be?"
(Nussbaum).

These frameworks do not always agree.
A utilitarian count favors V2, a government ID plus a selfie check, over our design, V1, which relies on the university login.
V2 reaches more people and stops more fraud, while its privacy and exclusion costs fall on a minority.
The same count favors letting applicants bid more on the jobs they want most, because larger bids carry more information.
Both conflict with equal standing and privacy, so we rank the frameworks.
Rights and fair access, the deontological and Rawlsian concerns, are limits that savings cannot override.
Within them, we choose the design that does the most good, and virtue and care shape how we run the pilot.

The Rawlsian test also applies to who gets the pilot.
Computing students in Bellini College at the University of South Florida (USF) are not the least advantaged job seekers in Tampa Bay.
We start with them because a university login, Career Services, and an Institutional Review Board (IRB), which approves research with people, sit in one place, so the mechanism can be tested safely.
Phase 2, which opens Signal beyond Bellini, is where the test applies in full, and inside the pilot, coaching reaches first-generation students first.
The capabilities test adds a limit: a check that blocks a real person shrinks what they can do, so verification failures trigger review.

Signal checks one thing: that a real, unique, eligible person received the signal.
It does not check who wrote the application or test skill.
In 2023 tests, seven widely used AI detectors flagged an average of 61.3% of 91 essays written for the TOEFL, an English test for non-native speakers, as AI-generated (Liang et al.).
Such detectors punish international students and applicants who use assistive tools, so "personhood, not authorship" is an accessibility decision.
The interface says that Signal does not check how an application was written and that each employer sets its own rules on AI use.

The same reasoning settles five hard questions.
A missing signal means nothing, and the portal never labels an application as unsignaled.
We inform students and make saving pointless, but we never spend a signal for anyone.
An AI agent counts if the person lets it spend a signal.
Only the student's login collects the month's three, so an agent can spend at most three, but Signal cannot tell who chose the job.
A biased face-matching vendor in a later version would make the bias ours, because buying a tool does not move the duty.
And Signal stays free for applicants.

The course asked whether complying with the law is enough (Chagal-Feferkorn, "Class 5").
For Signal it is not.
Signal could satisfy every law in table 4 and still disadvantage first-generation students or people outside the university, so it adds coaching, review triggers, and published audits that no law requires.
The course also taught that every line of code "encodes decisions about what users can and cannot do" (Chagal-Feferkorn, "Class 2").
So our safeguards are rules in code where code can reach: the portal never displays "unsignaled," and the issuer never issues a fourth signal.
Inside employers' hiring software, the agreement and a review-rate check do that work.
Nor is "a recruiter will review it" our safeguard, because a human in the loop shifts responsibility to the person who understands the system least (Chagal-Feferkorn, "Class 8").
