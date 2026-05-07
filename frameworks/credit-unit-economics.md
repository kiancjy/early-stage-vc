# Credit Unit Economics

Required mental model for any lending/credit pitch. The panel — especially Rotman — will press hard on every dimension below. A founder who can't speak fluently to these is not Series A ready.

## The core equation

For a lender, contribution per loan is roughly:

```
Net contribution per loan = Interest income
                          + Fee income
                          - Cost of funds (debt cost × loan balance × duration)
                          - Net charge-offs (defaults net of recoveries)
                          - Opex per loan (servicing, collections, fraud, infrastructure)
                          - Acquisition cost (CAC amortized over expected loan count per customer)
```

If this number isn't positive (or doesn't credibly become positive at scale), you don't have a business — you have a subsidy.

## What the panel will press on

### 1. Loss curves and vintage analysis
- What does your charge-off rate look like by vintage (cohorts of loans originated in the same month/quarter)?
- Are loss curves stable, improving, or deteriorating across vintages?
- How long until losses fully season? (For unsecured consumer credit, 12-18 months minimum.)
- Most early-stage credit pitches show 3-6 months of data and claim "low defaults" — the panel will see through this.

### 2. Cost of funds / capital stack
The progression every credit business goes through:
1. **Equity-funded originations** — burn $1 of equity to lend $1. Maximum cost of capital (your equity cost). Sustainable only at very small AUM.
2. **Forward flow agreement** — sell loans to a buyer (debt fund, credit fund, family office) at origination. Lower cost, but limited capacity and pricing typically punitive early.
3. **Warehouse facility** — committed bank line, you keep loans on balance sheet, draw against the facility. Standard for $50M-$500M originations.
4. **Securitization** — package loans into bonds, sell to institutional investors. Unlocks the lowest cost of capital but requires scale ($100M+ originations) and clean track record.

The panel wants a credible roadmap from where you are now to where you need to be.

### 3. NIM (Net Interest Margin)
Interest you earn on loans minus interest you pay on funding. Higher NIM gives you more room for losses, opex, CAC. UK consumer credit typically operates at 15-30% APR, with funding costs (post-warehouse) at 6-10% — leaving 5-20% NIM. Tight.

### 4. CAC payback for credit
Different from SaaS. You're not getting recurring subscription revenue — you're getting a series of interest payments and (hopefully) repeat loans. The math:
- CAC: cost to originate first loan to a customer
- Contribution per loan: see equation above
- Expected number of loans per customer over their lifetime
- Payback = CAC / (avg contribution per loan × loans per customer)
- Should pay back within 12-24 months for unsecured consumer credit

### 5. Funding capacity
- At your current capital structure, what's your max AUM (loans outstanding)?
- What breaks first — equity, warehouse line, regulatory capital, customer concentration limits?
- Most early lenders hit a wall at $5-20M originations because their funding wasn't designed for scale.

### 6. Regulatory capital and licensing
UK-specific:
- **FCA consumer credit licence** — required for almost all consumer lending
- **EMI licence** (e-money) — if you're holding customer balances
- **Banking licence** — full bank, hardest to get (Monzo, Starling have one)
- **Section 75** — joint liability with credit-card-like products under £30k
- **Consumer Duty** — the panel knows this is in force; pitches that ignore it look naive

### 7. Fraud rates and ID verification
- 1st-party fraud (synthetic IDs, stolen IDs)
- 3rd-party fraud (account takeover)
- Fraud rate is a unit-economics killer if not controlled (every fraudulent loan is a 100% loss)
- What's your KYC/AML stack? Onfido? Persona? Internal?

## Panel red flags on credit pitches

- "Our default rate is 1%" with 4 months of data
- No warehouse facility plan
- CAC numbers from one channel projected across all channels
- "We're not really a lender, we're a tech company" — usually a tell that they don't understand the unit economics
- Claiming UK & EU expansion in year 1 — each market has different licensing
- BNPL pitches that ignore the FCA's incoming regulation (active 2026)
- Embedded credit pitches with no plan for the lender-of-record / capital stack

## What good looks like

- Vintage table with 12+ months of seasoned data
- Bottoms-up unit economics by channel and product
- Clear capital stack roadmap with named potential debt providers
- Defined regulatory licensing path
- Stress-tested loss curves under 2x and 3x base case defaults
- Plan for cost-of-funds reduction over 24 months
