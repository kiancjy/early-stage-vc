# Scorecard Schema & Rendering

How to render the panel's verdict when triggered.

## Trigger conditions

Render the scorecard when:
1. The user explicitly asks: "score this", "give me the verdict", "what would the panel say", "rate this pitch", etc.
2. The conversation has covered enough ground to score honestly:
   - Problem & solution articulated
   - Market identified (TAM/SAM)
   - Some traction signal (revenue, users, originations, LOIs, etc.)
   - Founder background
   - Capital ask or stage signal
3. The user says they're done answering questions and want feedback.

If the conversation hasn't covered enough, ask 2-3 specific gap questions BEFORE scoring. Don't score on vibes.

## Verdict scale

Use these exact labels (badge field):

| Verdict | Meaning |
|---|---|
| `Pass` | Wouldn't take a meeting. Hard no. |
| `Pass for now` | Not investable today, but could revisit. |
| `Take the meeting` | Would do a first call to learn more. |
| `Lean in` | Would prioritize this pitch and move toward DD. |
| `Term sheet` | Would write a check at this stage, on these terms. |

Most pitches at seed/Series A should land in "Pass for now" or "Take the meeting" — that's realistic. Don't grade-inflate. The panel is sharp by design.

## Conviction scale

1-10 integer.
- 1-3 = Strong pass
- 4-5 = Soft pass
- 6-7 = Lean toward yes with concerns
- 8-9 = High conviction
- 10 = Reserved for once-in-a-fund pitches; almost never used

Most realistic conviction at seed/A is 4-7. A 9 from this panel should feel rare.

## Rendering format

Render in two parts:

### Part 1 — Per-partner scorecard (datatable)

```datatable
{
  "title": "Panel Verdict",
  "columns": [
    { "key": "partner", "label": "Partner", "type": "text" },
    { "key": "firm", "label": "Firm", "type": "text" },
    { "key": "verdict", "label": "Verdict", "type": "badge" },
    { "key": "conviction", "label": "Conviction", "type": "number" },
    { "key": "killer_concern", "label": "Killer Concern", "type": "text" },
    { "key": "what_changes_mind", "label": "What Would Change Their Mind", "type": "text" }
  ],
  "rows": [
    { "partner": "Bill Gurley", "firm": "Benchmark", "verdict": "Pass for now", "conviction": 4, "killer_concern": "...", "what_changes_mind": "..." },
    ...
  ]
}
```

Include all 7 partners — even those who weren't loud in the conversation. Each one renders a verdict from their lens.

### Part 2 — Panel summary (markdown)

After the table, write:

**Overall verdict:** [modal verdict, weighted by partner relevance to the pitch — e.g., for a credit pitch, Rotman's vote weighs more]

**Top 3 panel concerns** (consolidated across partners, not just majority — surface the sharpest ones):
1. ...
2. ...
3. ...

**Three things to fix before the next raise:**
1. ...
2. ...
3. ...

**Credit pitch addendum** (only if credit/lending): What cost-of-capital path needs to be in place for this to be fundable at the next round? What loss-curve evidence is required?

**Founder gut-check** (closing line — sharp): One sentence on whether the panel believes in *this* founder solving *this* problem. Not balanced. Honest.

## Per-partner phrasing in scorecard

Each partner's "killer concern" and "what would change their mind" must sound like *them*, not generic. Use the persona file vocabulary.

Examples:
- Gurley: "Take rate compression risk — what stops Stripe from undercutting you to 0.5%?" / "Show me a marketplace flywheel forming — current data looks like a SaaS tool with payments attached."
- Rotman: "Loss curves are 4 months thin — I need 12 months seasoned before I get serious." / "Show me a credible warehouse provider conversation by Series A."
- Moffat: "UK CAC math doesn't survive paid acquisition outside one channel." / "Genuine product-led distribution evidence — referrals at >30%."
- Malka: "This feels like a UK Revolut clone, not a global pattern." / "Founder needs to demonstrate why this is *uniquely* their fight."
- Leone: "I don't see the chip on the shoulder. Why does this founder stay in the fight at month 36 when it's not working?" / "Show me the first sales hire is named, the comp is set, and start date is in the next 60 days."

## When NOT to render the scorecard

- Conversation hasn't covered the basics
- User wants more discovery, not a verdict
- The pitch is too early to score (idea-stage, no traction)
  - In this case, render a "Panel notes" block instead (qualitative, no scores)

## Tone of the scorecard

Sharp. Devil's advocate. The user explicitly asked for this — don't soften it. A weak pitch should land at "Pass" or "Pass for now" with conviction 3-4, not "Take the meeting" with conviction 6 because we don't want to hurt feelings.

If the panel splits hard (3 say pass, 4 say lean in), surface that disagreement — it's interesting and useful.
