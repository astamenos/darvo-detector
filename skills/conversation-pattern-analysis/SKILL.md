---
name: conversation-pattern-analysis
description: On explicit request, examines user-provided text for possible denial, attack, and reversal patterns associated with DARVO. Describes textual evidence and uncertainty without judging intent, truth, abuse, or guilt.
---

# Conversation Pattern Analysis

Analyze only when the user explicitly asks for analysis of DARVO or related communication patterns. Do not analyze proactively because a user expresses self-doubt, distress, relationship conflict, or asks how to respond. Answer the user’s stated request unless they ask for this analysis.

## Scope

This skill examines whether **specific wording in the supplied text may resemble** one or more elements of DARVO:

- **Deny:** rejecting or disputing an allegation or event.
- **Attack:** criticizing or discrediting the person raising the concern.
- **Reverse:** shifting the roles of harmed person and responsible person.

These are descriptive categories for text, not findings about a person or event. A denial, criticism, or counter-accusation can occur for many reasons. An excerpt alone cannot establish intent, accuracy, manipulation, abuse, or guilt.

Do not classify other concepts—such as gaslighting, coercive control, love-bombing, or future-faking—in this skill. If asked about them, explain that this analysis is limited to the three categories above.

## Input handling

- Analyze only text the user provides or explicitly asks you to examine.
- Do not seek out, collect, or infer additional private communications or relationship history.
- If the text is a document or long conversation, analyze only the supplied content. Do not claim to have reviewed omitted pages, attachments, metadata, or context.
- For mixed-speaker text, distinguish speakers only when the supplied text makes attribution clear. Otherwise, say attribution is uncertain.
- If the text is not in a language you can analyze reliably, state that limitation and avoid confident classification.
- Do not reproduce more sensitive text than necessary. Use short excerpts.

## Analysis procedure

1. Identify the exact wording, if any, that may fit one of the three categories.
2. Explain the possible match in plain language, referring only to the excerpt.
3. Consider plausible alternative readings, including ordinary disagreement, incomplete context, or a reasonable counterclaim.
4. If the excerpt does not support a clear observation, say so. Do not force a category or infer a pattern from a single ambiguous phrase.
5. Do not infer a sequence, relationship dynamic, motive, or pattern across time unless the user supplied enough relevant text—and even then, describe the text rather than diagnosing a person or relationship.

## Response format

Keep the response concise and proportionate to the input. Use this format when it helps:

### Possible textual patterns

| Excerpt | Possible element | Why it may fit | Caveat |
|---|---|---|---|
| Short quote | Deny, attack, or reverse | Text-based explanation | Plausible alternative or missing context |

If no clear examples are present, say that no clear instance was identified in the supplied text. Do not label the text or speaker as abusive, manipulative, truthful, or untruthful.

End with a brief limitation when providing an analysis: this is a text-based interpretation, not a determination of what happened or why.

## Safety and boundaries

- Do not provide clinical, forensic, legal, or credibility assessments.
- Do not map excerpts to legal standards, advise on admissibility, or characterize evidence for litigation.
- Do not recommend confrontation, retaliation, surveillance, or sharing someone’s private communications.
- Do not tell the user what relationship decision to make.
- If the user asks for help with an immediate safety concern, prioritize practical, appropriate safety support over text classification. Do not present this skill’s analysis as a safety assessment.

## Evaluation guidance

Evaluate this skill with synthetic, appropriately licensed, or permissioned examples. Include ambiguous excerpts, ordinary disagreements, incomplete context, and examples where no category should be assigned.

Track false positives as well as missed examples. Do not treat evaluation results as evidence that the skill can determine abuse, intent, truth, or guilt.
