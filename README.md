# DARVO Detector

A cautious Hermes Agent distribution for examining user-provided conversation text for **possible DARVO-like patterns**—without deciding who is telling the truth, diagnosing anyone, or determining whether abuse occurred.

> **Research prototype:** This tool can misread context, miss relevant patterns, or flag ordinary disagreement. Its output is a prompt for careful review, not a verdict or a substitute for professional support.

## What it does

Given text supplied by the user, the agent can:

- Identify excerpts that may resemble **denial**, **attack**, or **reversal of victim and offender roles**
- Explain why an excerpt was flagged, using the text as evidence
- Note when context is missing or more than one interpretation is plausible
- Separate observations about wording from conclusions about a person or event

It must not claim to establish intent, credibility, abuse, or guilt. A short excerpt may omit important context, and similar wording can have different meanings in different situations.

## What’s in this repository

- `profiles/` — Hermes profile configuration for this distribution
- `skills/` — the conversation-analysis skill and its instructions
- `evals/` — evaluation examples, expected behaviors, and scoring guidance
- `CITATION.cff` — suggested citation information
- `LICENSE` — Apache License 2.0

> Adjust this list to match the repository’s actual file layout.

## Requirements

- A working Hermes Agent installation
- A model/provider configured for Hermes
- Git

Follow the official Hermes installation and profile documentation for your platform and version. This repository is a distribution built on Hermes; it is not an official Hermes or Nous Research product.

## Getting started

1. Install and configure Hermes using its official instructions.
2. Clone this repository:

   ```bash
   git clone <YOUR\_REPOSITORY\_URL>
   cd conversation-patterns

## Research background

This project draws on research examining DARVO, responses to confrontation, credibility judgments, victim self-blame, and the use of DARVO-related language in legal contexts. The studies below provide background for the concepts and risks this project considers; they do **not** validate this agent, its classifications, or any particular analysis it produces.

- Dick, B. (2025). SLAPPs, DARVO, and Weaponised Language in #MeToo-Era Defamation Suits. *Feminist Legal Studies*. https://doi.org/10.1007/s10691-025-09584-1
- Durland, M., Harsey, S. J., & Freyd, J. J. (2026). Assessing Perpetrator Responses to Confrontation: Associations with a DARVO-SF and Posttrauma Symptoms in Two Different Populations. *Journal of Trauma & Dissociation, 27*(2), 221–237. https://doi.org/10.1080/15299732.2025.2599757
- Harsey, S., & Freyd, J. J. (2020). Deny, Attack, and Reverse Victim and Offender (DARVO): What Is the Influence on Perceived Perpetrator and Victim Credibility? *Journal of Aggression, Maltreatment & Trauma, 29*(8), 897–916. https://doi.org/10.1080/10926771.2020.1774695
- Harsey, S. J., & Freyd, J. J. (2022). Defamation and DARVO. *Journal of Trauma & Dissociation, 23*(5), 481–489. https://doi.org/10.1080/15299732.2022.2111510
- Harsey, S. J., & Freyd, J. J. (2023). The Influence of Deny, Attack, Reverse Victim and Offender and Insincere Apologies on Perceptions of Sexual Assault. *Journal of Interpersonal Violence, 38*(17–18), 9985–10008. https://doi.org/10.1177/08862605231169751
- Harsey, S. J., Zurbriggen, E. L., & Freyd, J. J. (2017). Perpetrator Responses to Victim Confrontation: DARVO and Victim Self-Blame. *Journal of Aggression, Maltreatment & Trauma, 26*(6), 644–663. https://doi.org/10.1080/10926771.2017.1320777

These works address different questions and populations. The project should not treat them as evidence that an AI system can reliably identify DARVO in an individual conversation. See the studies themselves for their methods, findings, and limitations.
