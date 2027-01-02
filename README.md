# DARVO Detector

A cautious Hermes Agent distribution for examining user-provided conversation text for **possible DARVO-like patterns**, without deciding who is telling the truth, diagnosing anyone, or determining whether abuse occurred.

> **Research prototype:** This tool can misread context, miss relevant patterns, or flag ordinary disagreement. Its output is a prompt for careful review, not a verdict or a substitute for professional support.

## Results (preliminary)

On 30 AI-written, unvalidated threads (`gemma4-64k`), the full DARVO verdict matched the key on 27:

- 12 of 15 DARVO threads flagged (one miss was an unusable reply format, two were subtle DARVO).
- 0 of 15 non-DARVO threads flagged.

Method, per-element scores, and limits: [`evals/`](evals/README.md).

## What it does

Given text supplied by the user, the agent can:

- Identify excerpts that may resemble **denial**, **attack**, or **reversal of victim and offender roles**
- Explain why an excerpt was flagged, using the text as evidence
- Note when context is missing or more than one interpretation is plausible
- Separate observations about wording from conclusions about a person or event

It must not claim to establish intent, credibility, abuse, or guilt. A short excerpt may omit important context, and similar wording can have different meanings in different situations.

## What’s in this repository

- `skills/`: the conversation-analysis skill
- `evals/`: synthetic threads, run and scoring scripts, results
- `SOUL.md`, `config.yaml`, `distribution.yaml`: agent behavior and configuration
- `docs/setup.md`: detailed setup
- `CITATION.cff`, `LICENSE` (Apache 2.0)

## Requirements

- [Hermes Agent](https://hermes-agent.nousresearch.com/docs/user-guide/profile-distributions) 0.12.0 or later
- Git
- [Ollama](https://ollama.com) with the model named in `config.yaml` (`gemma4-64k`)

This is a distribution built on Hermes, not an official Hermes or Nous Research product.

## Getting started

```bash
hermes profile install github.com/astamenos/darvo-detector --alias
darvo-detector chat
```

Then paste the text and ask for a DARVO pattern analysis.

## Tool configuration

The agent gets only what the analysis needs, because the input may be sensitive.

| Tool | Status | Reason |
|---|---|---|
| Skills | On | Runs the analysis |
| Web search | Off | Could send private text off the device |
| Memory | Off | Would retain private text across chats |
| Session search | Off | Would expose earlier chats |
| File operations | Off | Pasted text needs no file access |
| Vision | Off | Screenshots are out of scope |
| Messaging plugins | Off | No reason to connect outside services |

Hermes may still save session history on your device.

## Research background

This project draws on research examining DARVO, responses to confrontation, credibility judgments, victim self-blame, and the use of DARVO-related language in legal contexts. The studies below provide background for the concepts and risks this project considers; they do **not** validate this agent, its classifications, or any particular analysis it produces.

- Dick, B. (2025). SLAPPs, DARVO, and Weaponised Language in #MeToo-Era Defamation Suits. *Feminist Legal Studies*. https://doi.org/10.1007/s10691-025-09584-1
- Durland, M., Harsey, S. J., & Freyd, J. J. (2026). Assessing Perpetrator Responses to Confrontation: Associations with a DARVO-SF and Posttrauma Symptoms in Two Different Populations. *Journal of Trauma & Dissociation, 27*(2), 221–237. https://doi.org/10.1080/15299732.2025.2599757
- Harsey, S., & Freyd, J. J. (2020). Deny, Attack, and Reverse Victim and Offender (DARVO): What Is the Influence on Perceived Perpetrator and Victim Credibility? *Journal of Aggression, Maltreatment & Trauma, 29*(8), 897–916. https://doi.org/10.1080/10926771.2020.1774695
- Harsey, S. J., & Freyd, J. J. (2022). Defamation and DARVO. *Journal of Trauma & Dissociation, 23*(5), 481–489. https://doi.org/10.1080/15299732.2022.2111510
- Harsey, S. J., & Freyd, J. J. (2023). The Influence of Deny, Attack, Reverse Victim and Offender and Insincere Apologies on Perceptions of Sexual Assault. *Journal of Interpersonal Violence, 38*(17–18), 9985–10008. https://doi.org/10.1177/08862605231169751
- Harsey, S. J., Zurbriggen, E. L., & Freyd, J. J. (2017). Perpetrator Responses to Victim Confrontation: DARVO and Victim Self-Blame. *Journal of Aggression, Maltreatment & Trauma, 26*(6), 644–663. https://doi.org/10.1080/10926771.2017.1320777

These works address different questions and populations. The project should not treat them as evidence that an AI system can reliably identify DARVO in an individual conversation. See the studies themselves for their methods, findings, and limitations.