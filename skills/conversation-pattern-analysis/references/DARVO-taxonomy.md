# DARVO Tactic Taxonomy

**D**eny · **A**ttack · **R**everse **V**ictim and **O**ffender

Reference for the `darvo-detector` skill. Each tactic entry includes: definition, linguistic fingerprints, severity rubric, and example spans.

---

## Table of Contents

1. [DENY cluster](#deny-cluster)
2. [ATTACK cluster](#attack-cluster)
3. [REVERSE VICTIM/OFFENDER cluster](#rvo-cluster)
4. [Ancillary manipulation tactics](#ancillary-tactics)
5. [Severity rubric](#severity-rubric)
6. [Coercive control indicators](#coercive-control-indicators)

---

## DENY cluster

### DENY — Flat denial
**Code:** `DENY`  
**Definition:** Direct, unqualified denial that a documented or witnessed event occurred.  
**Linguistic fingerprints:**
- "That never happened"
- "You're making that up"
- "I never said/did that"
- "There's no proof of that"
- Denial of verifiable facts (dates, communications, witnessed incidents)

**Severity:** High when denying documented events; Moderate when denying subjective experiences.

---

### DENY — Minimization
**Code:** `DENY-MIN`  
**Definition:** Acknowledges a version of events but dismisses severity, impact, or the target's response as disproportionate.  
**Linguistic fingerprints:**
- "You're overreacting / too sensitive / dramatic"
- "It was just a joke / just words"
- "You're blowing this out of proportion"
- "I barely even raised my voice"
- "Other people have real problems"
- Comparisons designed to invalidate ("at least I didn't…")

**Severity:** Moderate baseline; High when applied to documented physical incidents or safety threats.

---

### DENY — Reframe
**Code:** `DENY-REFRAME`  
**Definition:** Replaces the target's account with an alternative narrative that exonerates the speaker or shifts causation.  
**Linguistic fingerprints:**
- "What actually happened was…" (followed by divergent account)
- "You misunderstood / misremember"
- "You only saw part of it"
- "The real reason I did that was…" (benign motive substitution)
- "If you hadn't done X, I wouldn't have done Y" (causation inversion)

**Severity:** High when systematic; Moderate when isolated.

---

## ATTACK cluster

### ATTACK — Credibility
**Code:** `ATK-CRED`  
**Definition:** Undermines the target's reliability as a witness or reporter of their own experience.  
**Linguistic fingerprints:**
- "You have a history of lying"
- "No one believes you"
- "Your memory is terrible / you're confused"
- Mental health weaponization ("you're crazy / unstable / paranoid")
- Prior incident citations deployed to discredit, not explain
- "You've always been this way"

**Severity:** High — directly undermines legal standing and survivor self-trust.

---

### ATTACK — Motive
**Code:** `ATK-MOTIV`  
**Definition:** Attributes malicious, selfish, or disordered motivation to the target's disclosure or complaint.  
**Linguistic fingerprints:**
- "You're doing this for money / attention / revenge"
- "You just want to hurt me"
- "This is about [third party], not what you claim"
- "You're trying to turn the kids against me"
- "You planned this all along"

**Severity:** High in legal/custody contexts (directly attacks standing); Moderate in interpersonal contexts.

---

### ATTACK — Character
**Code:** `ATK-CHARAC`  
**Definition:** Broad-spectrum character assassination beyond the specific dispute; targets identity, history, relationships.  
**Linguistic fingerprints:**
- "You've always been a [negative trait]"
- History excavation ("remember when you…") to establish negative pattern
- Public reputation attacks ("everyone knows you…")
- Identity-based attacks (parenting, professional standing, mental health history)
- Third-party recruitment language ("I've told [others] what you're really like")

**Severity:** High when coordinated (involving third parties); Moderate when isolated.

---

## RVO cluster

### REVERSE — Victim/Offender Pivot
**Code:** `RVO-PIVOT`  
**Definition:** The speaker positions themselves as the true victim of the situation they caused.  
**Linguistic fingerprints:**
- "Look what you've done to me"
- "I'm the one suffering here"
- "You've destroyed my life / reputation / family"
- "I can't believe you're doing this to me"
- Injury language that centers the perpetrator's experience
- "After everything I've done for you"

**Severity:** High — core DARVO inversion; particularly harmful in legal contexts.

---

### REVERSE — Guilt induction
**Code:** `RVO-GUILT`  
**Definition:** Induces guilt in the target for disclosing, reporting, or seeking help; frames accountability as an attack.  
**Linguistic fingerprints:**
- "You're tearing this family apart"
- "Think about what this does to the kids / parents / community"
- "If you really loved me, you wouldn't do this"
- "I hope you're happy now"
- "You'll regret this"
- Appeals to shared history weaponized against disclosure

**Severity:** High in contexts involving children or family systems; Moderate otherwise.

---

### REVERSE — Isolation
**Code:** `RVO-ISOLATE`  
**Definition:** Undermines the target's support network as part of the reversal; frames supporters as manipulators or the target as manipulated.  
**Linguistic fingerprints:**
- "They've poisoned you against me"
- "Your [therapist / attorney / family member] is using you"
- "You only believe this because [third party] told you to"
- Discrediting professional helpers (attorneys, advocates, therapists)
- "It's us against them" framing

**Severity:** High — isolation is a primary coercive control mechanism.

---

## Ancillary tactics

These frequently co-occur with DARVO and should be flagged when present.

### Gaslighting
**Code:** `GASLIGHT`  
**Definition:** Systematic reality distortion designed to make the target doubt their own perceptions, memory, and sanity.  
**Note:** Gaslighting is the mechanism underlying DENY cluster tactics; flag separately when it appears as a sustained pattern across a document rather than incident-specific denial.  
**Linguistic fingerprints:**
- "That's not what I said / meant"
- "You're imagining things"
- "You've always had this problem with reality"
- Consistent substitution of speaker's account for target's documented experience

---

### Love-bombing
**Code:** `LOVEBOMB`  
**Definition:** Excessive affection, praise, or promises deployed to destabilize the target's resolve or reframe the relationship.  
**Linguistic fingerprints:**
- Disproportionate affection in a conflict document
- "You're the most important person in my life" adjacent to denial/attack content
- Gift or favor references ("after I did X for you")
- Nostalgia weaponization ("remember when we…")

---

### Future-faking
**Code:** `FUTURE-FAKE`  
**Definition:** Promises of change or future behavior used to forestall consequences, without credible action history.  
**Linguistic fingerprints:**
- "I promise I'll change / get help"
- "Just give me one more chance"
- "Things will be different this time"
- Specific future promises that contradict documented behavioral patterns

---

### Hoovering
**Code:** `HOOVER`  
**Definition:** Re-engagement attempts after separation or disclosure; named for the vacuum metaphor of sucking the target back in.  
**Linguistic fingerprints:**
- Sudden crisis or emergency claims post-separation
- "I need you / only you understand me"
- Appeals to children, pets, shared property
- "I've been thinking about everything and…" (often precedes love-bombing or future-faking)

---

## Severity rubric

| Level | Definition |
|-------|------------|
| **High** | Direct harm to legal standing, safety, or self-perception; systematic or repeated; involves third parties, children, or professional contexts |
| **Moderate** | Manipulative but isolated; interpersonal impact significant but not legally actionable without corroboration |
| **Low** | Ambiguous; could reflect conflict communication without manipulation intent; flag for context but do not assert tactic without additional evidence |

---

## Coercive control indicators

Flag these patterns when present — they indicate systemic control beyond individual incidents:

- **Surveillance language**: References to monitoring location, communications, finances, social contacts
- **Financial control**: References to controlling access to money, employment sabotage, debt manipulation
- **Isolation**: Systematic separation from family, friends, professional supports
- **Minimization of documented incidents**: Denying or minimizing events that appear in police reports, medical records, or other documentation
- **Escalation arc**: Evidence that tactics have intensified over time (requires multi-document context)
- **Post-separation escalation**: Increase in contact attempts, legal filings, or third-party recruitment after separation

These indicators map directly to legal definitions of coercive control under VAWA and domestic violence statutes in most U.S. states.