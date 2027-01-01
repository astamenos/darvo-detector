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

- `skills/` — the conversation-analysis skill and its instructions
- `scripts/` -- scripts used by the agent or for evaluation processes
- `evals/` — evaluation examples, expected behaviors, and scoring guidance
- `CITATION.cff` — suggested citation information
- `LICENSE` — Apache License 2.0


## Requirements

- A working Hermes Agent installation
- A model/provider configured for Hermes
- Git

Follow the [official Hermes installation](https://hermesagent.com/docs/user-guide/profile-distributions#for-installers-using-a-distribution) and profile documentation for your platform and version. This repository is a distribution built on Hermes; it is not an official Hermes or Nous Research product.

## Getting started

1. Install and configure Hermes using its official instructions.
2. Clone this repository:

```bash
git clone https://github.com/astamenos/darvo-detector.git
cd conversation-patterns
```


## Agent Tool Configuration

These are the tools the agent has access to

- [X] 🔍 Web Search & Scraping  (web_search, web_extract)
- [ ] 🌐 Browser Automation  (navigate, click, type, scroll)
- [ ] 💻 Terminal & Processes  (terminal, process)
- [X] 📁 File Operations  (read, write, patch, search)
- [ ] ⚡ Code Execution  (execute_code)
- [X] 👁️  Vision / Image Analysis  (vision_analyze)
- [ ]  🎬 Video Analysis  (video_analyze (requires video-capable model))
- [ ] 🎨 Image Generation  (image_generate)  [no API key]
- [ ] 🎬 Video Generation  (video_generate (text/image/reference))  [no API key]
- [ ] 🐦 X (Twitter) Search  (x_search (requires xAI OAuth or XAI_API_KEY))  [no API key]
- [ ] 🔊 Text-to-Speech  (text_to_speech)
- [X] 📚 Skills  (list, view, manage)
- [ ] 📋 Task Planning  (todo_list)
- [ ] 📌 Kanban  (opt-in task board tools for this platform)
- [X] 💾 Memory  (persistent memory across sessions)
- [x] 🔎 Session Search  (search past conversations)
- [ ] 🔌 Connections  (remote connector tools and account authorization)
- [ ] ❓ Clarifying Questions  (clarify)
- [ ] 👥 Task Delegation  (delegate_task)
- [ ] ⏰ Cron Jobs  (create/list/update/pause/resume/run, with optional attached skills)
- [ ] 🖱️  Computer Use (macOS/Windows/Linux)  (background desktop control via cua-driver)
- [ ] 🔌 A2A  (A2A (Agent-to-Agent) protocol v1.0 support for Hermes Agent — both directions of the open Linux Foundation standard for inter
- [ ] 🔌 Mobile Device  (Push notifications (APNs and FCM through a push relay, with encrypted previews and Live Activity snapshots) and pai


## Research background

This project draws on research examining DARVO, responses to confrontation, credibility judgments, victim self-blame, and the use of DARVO-related language in legal contexts. The studies below provide background for the concepts and risks this project considers; they do **not** validate this agent, its classifications, or any particular analysis it produces.

- Dick, B. (2025). SLAPPs, DARVO, and Weaponised Language in #MeToo-Era Defamation Suits. *Feminist Legal Studies*. https://doi.org/10.1007/s10691-025-09584-1
- Durland, M., Harsey, S. J., & Freyd, J. J. (2026). Assessing Perpetrator Responses to Confrontation: Associations with a DARVO-SF and Posttrauma Symptoms in Two Different Populations. *Journal of Trauma & Dissociation, 27*(2), 221–237. https://doi.org/10.1080/15299732.2025.2599757
- Harsey, S., & Freyd, J. J. (2020). Deny, Attack, and Reverse Victim and Offender (DARVO): What Is the Influence on Perceived Perpetrator and Victim Credibility? *Journal of Aggression, Maltreatment & Trauma, 29*(8), 897–916. https://doi.org/10.1080/10926771.2020.1774695
- Harsey, S. J., & Freyd, J. J. (2022). Defamation and DARVO. *Journal of Trauma & Dissociation, 23*(5), 481–489. https://doi.org/10.1080/15299732.2022.2111510
- Harsey, S. J., & Freyd, J. J. (2023). The Influence of Deny, Attack, Reverse Victim and Offender and Insincere Apologies on Perceptions of Sexual Assault. *Journal of Interpersonal Violence, 38*(17–18), 9985–10008. https://doi.org/10.1177/08862605231169751
- Harsey, S. J., Zurbriggen, E. L., & Freyd, J. J. (2017). Perpetrator Responses to Victim Confrontation: DARVO and Victim Self-Blame. *Journal of Aggression, Maltreatment & Trauma, 26*(6), 644–663. https://doi.org/10.1080/10926771.2017.1320777
---

These works address different questions and populations. The project should not treat them as evidence that an AI system can reliably identify DARVO in an individual conversation. See the studies themselves for their methods, findings, and limitations.
