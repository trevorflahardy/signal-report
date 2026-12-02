# Vendored Fonts

This directory holds the OFL-licensed fonts used by the report. They're vendored so every team member's build renders identically. Typst's CLI bundles only Libertinus Serif, NCM, and DejaVu Sans Mono.

## Build configuration

Run `typst compile --font-path fonts main.typ signal-report.pdf` from the repo root so these fonts are discovered.

## Fonts

### Crimson Pro

Designed by Jacques Le Bailly explicitly for college textbooks. Used as the body font.

- Source: <https://github.com/Fonthausen/CrimsonPro>
- License: SIL Open Font License 1.1 (`CrimsonPro/OFL.txt`)
- Vendored weights: Regular, Italic, Medium, MediumItalic, SemiBold, SemiBoldItalic, Bold, BoldItalic.

### Source Sans 3

Adobe's open-source sans companion to Source Serif. Used for headings.

- Source: <https://github.com/adobe-fonts/source-sans>
- License: SIL Open Font License 1.1 (`SourceSans3/LICENSE.md`)
- Vendored weights: Regular, Italic, Semibold, SemiboldItalic, Bold, BoldItalic.

## OFL §6 attribution requirement

The OFL requires that the original license text travel with the font binaries. The license files in each subdirectory satisfy this. Do not delete them.
