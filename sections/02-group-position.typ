#import "../template.typ": *

== Group Position

The question we took from these facts is simple to ask and hard to answer: when applying costs almost nothing, how can an employer tell which applicants want the job, without anyone giving up fairness, access, or privacy to prove it?
We treat it mainly as a problem of information.
A nearly free application says little about interest, and screening more of them, by people or by software, does not put that information back.

Our position is that an applicant should be able to show an employer which jobs they want most, in a way the employer can believe.
They should not have to give up privacy, hand over biometrics, pay, or be judged on how they wrote the application to do it.
Employers still make every hiring decision.
And preventing abuse is Signal's job, not the applicant's.

Signal is our way to do that, and a short summary helps here because the Proposed Solution comes later.
Each month an eligible student or recent graduate signs in, agrees on a consent screen that the university may confirm eligibility, and collects three signals, which are anonymous digital tokens.
Spending one on an application tells that employer the job was one of at most three top choices that month.
The design we chose, V1, checks eligibility through the university: its login for students and a Career Services check for recent graduates. The main alternative, V2, is a government ID plus a selfie check.
The pilot covers one college, and phase 2 is the expansion after it.

Signal addresses the interest problem and nothing else.
It is not a fraud screen; it does not stop stolen-identity schemes, and it tells employers nothing about ability.
Employers judge both with their own checks.
We chose to do one narrow thing and be clear about the rest.

The design forced us through five conflicts, and none of them resolved cleanly.
The first is information against privacy: employers want to know more about applicants, and applicants want to be known less. We handle it with anonymous tokens on the technical side and a consent screen on the legal side (Chagal-Feferkorn, "Class 9").
The second is equality against expression, because giving everyone identical signals keeps a person from showing how much more they want one job than another.
The third is security against access: stronger identity checks would stop more invented and duplicate accounts, but they would also shut out more real people.
The fourth is privacy against enforcement, since tokens that cannot be traced to a student also cannot be stopped from changing hands.
The fifth is accountability against adoption; every duty we put on employers makes them less willing to join.

We tested the design against the three ethical approaches taught in class (Chagal-Feferkorn, "Class 3").
A utilitarian reading favors Signal because it helps recruiters find interested applicants sooner and lets applicants show where their interest lies.
A deontological reading supports its equal treatment and consent: everyone eligible gets the same three signals, nobody surrenders a face scan, and Signal never decides where a signal goes.
Virtue ethics asks applicants to be honest about where they most want to work, and we owe the same honesty about what Signal cannot do.
We added two tests from outside the lecture.
Rawls asks whether an arrangement works to the benefit of the least advantaged (42-43), and the capabilities approach asks, "What is each person able to do and to be?" (Nussbaum 18).

The frameworks do not always agree, and this is where we had to make a choice instead of a list.
A utilitarian count favors V2, the government ID plus a selfie check, over our design, V1, which relies on the university's own checks.
V2 reaches more people and makes invented and duplicate accounts harder across that wider group, though it would not stop stolen-identity schemes, and its privacy and exclusion costs fall on a minority.
The same count favors letting applicants bid more on the jobs they want most, since larger bids tell employers more.
But bidding conflicts with equal standing, and a face scan as the price of entry conflicts with privacy, so we rank the frameworks.
Rights come first: consent, privacy, and equal treatment of everyone eligible, the deontological concerns, are limits that no utilitarian gain can override.
Fair access, the Rawlsian concern, comes second.
We treat it as a duty and not a limit, because every version we could build in six months leaves someone out; the duty shapes who gets help first and requires us to reach past the first college.
Inside those limits and under that duty we choose the design that does the most good.
Virtue and care then govern how we run the pilot: honesty about Signal's limits, and coaching that reaches first-generation students first.

The Rawlsian test counts against one of our own choices, and we would rather say so than hide it.
Computing students in Bellini College at the University of South Florida (USF) are not the least advantaged job seekers in Tampa Bay.
We start with them because the university login, Career Services, and an Institutional Review Board (IRB), which approves research with people, are all at USF, and that is where we can test the mechanism safely.
V2 would reach more of the people the pilot leaves out, and we give that up knowingly.
Inside the pilot, the first-generation coaching meets part of the duty, and it is met in full only if phase 2 takes Signal beyond Bellini. Even then, the order (the rest of USF, then CareerSource Tampa Bay, the regional workforce board) follows what we can build and fund, and not the duty alone.
Under the capabilities approach, a check that blocks a real person shrinks what that person can do, which is why verification failures trigger action (table 6).

Signal checks one thing: that a real, unique, eligible person received the signal.
It does not check who wrote the application, and it does not test skill.
The reason is evidence, not convenience.
In 2023 tests, seven widely used AI detectors flagged an average of 61.3% of 91 essays written for the TOEFL, an English test for non-native speakers, as AI-generated (Liang et al.).
Detectors like these can wrongly flag writing by non-native English speakers, and in our judgment they would also penalize applicants who use assistive writing tools.
So leaving authorship unchecked is an accessibility decision as much as a technical one.
Onboarding tells students that Signal does not check how an application was written and that each employer sets its own rules on AI use.

Several smaller rules follow from our position that showing interest is the applicant's choice.
A missing signal is never a reason to reject an application, and the portal never labels one as unsignaled. An employer may read signaled applications first, though, so going without a signal can cost a place in line.
We tell students that unused signals expire at the end of each month, which makes saving them pointless, but Signal never spends a signal on anyone's behalf.
A signal spent by an AI agent counts if the student allowed it; only the student's login collects the month's three, which caps an agent at three, though Signal cannot tell who chose the job.
And Signal stays free for applicants.

In class, Dr. Chagal-Feferkorn asked whether complying with the law is enough (Chagal-Feferkorn, "Class 5").
For Signal it is not.
Signal could satisfy every law in table 4 and still disadvantage first-generation students or people outside the university, so it adds coaching, review triggers, and published audits that no law requires.
We also learned in class that every line of code "encodes decisions about what users can and cannot do" (Chagal-Feferkorn, "Class 2").
Where Signal's own code runs, we write the safeguards into it: the portal never displays "unsignaled," and the issuer never issues a fourth signal in a month (a refund only restores one already spent on a job the employer never reviewed).
Inside employers' hiring software, which Signal does not control, we rely on the agreement and a review-rate check.
We do not count recruiter review as a safeguard against unfair rejection. (Catching transfers does depend on recruiters' reports, which is why we call that count a lower bound.)
A human in the loop shifts responsibility to the person who understands the system least (Chagal-Feferkorn, "Class 8"), and we did not want our safety case to rest on that person.
Nor can we pass responsibility to a vendor: if a later version bought face matching and that tool turned out to be biased, the bias would be ours, because we would still answer for a tool we chose.
