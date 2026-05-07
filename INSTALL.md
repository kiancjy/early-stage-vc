# Install — Early Stage VC

A 5-second install. Works in Craft Agent and Claude Code.

## One-liner (recommended)

```bash
curl -fsSL https://raw.githubusercontent.com/kiancjy/early-stage-vc/main/install.sh | bash
```

That's it. Open Craft Agent (or Claude Code) and type `/early-stage-vc`.

## What the one-liner does

Downloads the skill into `~/.agents/skills/early-stage-vc/` — the global skills directory picked up by Craft Agent and Claude Code automatically.

## Manual install (alternative)

```bash
mkdir -p ~/.agents/skills/early-stage-vc && \
curl -fsSL https://github.com/kiancjy/early-stage-vc/archive/main.tar.gz | \
tar xz -C ~/.agents/skills/early-stage-vc --strip-components=1
```

## From a downloaded zip

```bash
mkdir -p ~/.agents/skills
unzip early-stage-vc.zip -d ~/.agents/skills/
```

## Updating

Re-run the one-liner. It overwrites with the latest from `main`.

## Using it

```
/early-stage-vc
```

The skill opens with a welcome and asks you to describe your company. 2-3 relevant partners will start cross-examining in voice. When you're ready for a verdict, ask: "score this" or "give me the panel verdict".

## Recommended mode

**Execute mode** — back-and-forth chat is smoother without permission prompts. The skill only reads its own files; it doesn't touch anything else.

## Customizing

Each persona lives in `personas/{name}.md`. Want a different VC? Copy the file structure (Thesis / Investment Patterns / Signature Questions / Pitch Killers / Voice / Frameworks / Sources), drop it into `personas/`, and update `SKILL.md` to reference the new file.

## Folder layout

```
early-stage-vc/
├── SKILL.md              # Main skill behavior
├── README.md             # Concept overview
├── INSTALL.md            # This file
├── install.sh            # Install script
├── icon.svg              # Skill icon
├── personas/
│   ├── gurley.md         # Bill Gurley (Benchmark)
│   ├── strange.md        # Angela Strange (a16z)
│   ├── leone.md          # Doug Leone (Sequoia)
│   ├── moffat.md         # Rob Moffat (Balderton)
│   ├── taneja.md         # Hemant Taneja (General Catalyst)
│   ├── malka.md          # Micky Malka (Ribbit)
│   └── rotman.md         # Frank Rotman (QED)
├── frameworks/
│   ├── sequoia-pitch-template.md
│   ├── credit-unit-economics.md
│   ├── uk-fintech-context.md
│   └── why-now.md
└── scorecard.md          # Scorecard schema
```

No external dependencies. Pure markdown + LLM.
