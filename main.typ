// Team 12 (LinkedIn Warriors), CIS 4250 final project written report.
// Build: typst compile main.typ signal-report.pdf
#import "template.typ": *

#show: report.with(
  title: "Signal: Scarce, Verified Top-Choice Signals for Entry-Level Hiring",
  short-title: [Group 12],
  authors: ("Trevor Flahardy", "Julia Brand", "Jadon Orr", "Westley Yarlott", "Walid Elwafi", "Jordan Duncan"),
)

#title-page(
  title: "Signal: Scarce, Verified Top-Choice Signals for Entry-Level Hiring",
  date: [4 December 2026],
  course: [CIS 4250-001, University of South Florida],
  instructor: [Dr. Karni Chagal-Feferkorn],
  problem: [AI tools let anyone send hundreds of tailored applications at almost no cost, so an application shows less about real interest and employers struggle to find sincere candidates.],
  solution: [Each eligible student or recent graduate, checked by the university, gets three free "top choice" signals a month to mark the jobs they want most, giving employers a credible sign of sincere interest.],
  members: [Trevor Flahardy, Julia Brand, Jadon Orr, Westley Yarlott, Walid Elwafi, and Jordan Duncan],
  group: [Group 12 (LinkedIn Warriors)],
)

#contents()

#include "sections/01-problem-description.typ"
#include "sections/02-group-position.typ"
#include "sections/03-alternate-positions-considered.typ"
#include "sections/04-proposed-solution.typ"
#include "sections/05-impact-analysis.typ"
#include "sections/06-development-plan.typ"
#include "sections/07-conclusion.typ"
#include "sections/08-appendix-generative-ai-use-disclosure.typ"
#include "sections/09-works-cited.typ"
