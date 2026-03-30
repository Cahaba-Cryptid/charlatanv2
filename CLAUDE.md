# CLAUDE.md — The Charlatan

## What This Is
A 2D dice/card roguelite RPG in Godot 4.6 / GDScript. Target platform: Steam Deck (must perform well as baseline). Dark Gothic Americana, 1893 setting.
Protagonist: Silas Fogg, a disgraced rock farmer turned traveling charlatan bound to a symbiote demon named Enfeld.

**Read gdd.md before making any design-related decisions.**

---

## Project Structure
```
charlatan/
├── CLAUDE.md
├── gdd.md                  ← full design document
├── project.godot
├── scenes/
│   ├── encounter/          ← reading cart, NPC encounters
│   ├── map/                ← travel and town selection
│   ├── ui/                 ← menus, HUD, card hand
│   └── opening/            ← conjurer scene, crafting minigame
├── scripts/
│   ├── resources/          ← CardData, BoonData, DivisionSetData, etc.
│   ├── systems/            ← EncounterSystem, EnfeldSystem, DoomTimer
│   └── autoloads/          ← GameState, RunData
├── assets/
│   ├── sprites/
│   ├── audio/
│   └── fonts/
└── docs/
    └── design-references/  ← The Tie, The Black-Haired Boy, etc.
```

---

## GDScript Conventions
- Always use static typing — `var x: int`, never bare `var x`
- Use `class_name` Resources for all game data — never raw Dictionaries
- Signals for decoupling — nodes never reach up the tree
- Autoloads only for truly global state: `GameState`, `RunData`, `AudioManager`
- `%UniqueName` syntax for in-scene node access
- Snake_case for variables and functions, PascalCase for class names

---

## Key Systems (read gdd.md for full design)

**Encounter loop:** Roll divination set → draw cards equal to result → play cards → resolve against NPC Skepticism meter.

**Enfeld:** Always-present companion system. Bond accumulates passively. Tracks doom timer. Injects tithe cards into deck. Never an item or equippable.

**Deck:** Base cards always present. Boon cards acquired during run, each paired with a fixed number of tithe cards. Removing a boon removes its tithes.

**Divination Sets:** Equipable before encounters. Produce a roll result that determines card draw count. Bond with sets through use. Each has personality, variance, and bond-level consequences.

**Doom Timer:** Fills when tithes go unpaid. Run ends if full — Enfeld consumes Silas.

**Blind Faith:** Harvested from genuine NPC belief. Stored in objects. Boosts all workings.

**The Gun:** 5 bullets remaining after Act 1. Special card — bypasses encounter entirely. Finite. No reload.

---

## Design Principles
- Objects tell stories. Every item has history. Bond levels reveal it.
- Belief matching vs. transgression — meeting a community's beliefs is safe and cheap. Going against them is risky and lucrative.
- The player always pulls the trigger. Nothing morally significant happens in a cutscene.
- Prestidigitation sometimes pays better than the truth.
- Enfeld is not evil toward Silas. He is indifferent. There will always be Enfeld.

---

## Obsidian Vault
Design notes and scene seeds live in the Obsidian vault connected via MCP.
Reference notes of particular value:
- `The Tie` — prestidigitation scene seed
- `The Black-Haired Boy` — soothsaying encounter seed
- `The Christian Community` — encounter design example
- `The Worn Bible` — belief-matched item with full bond levels
- `Enfeld` — full character and system spec

---

## Architecture Notes (Pre-Implementation)

These are known pitfalls to address before or during implementation. Resolve before writing code that touches these areas.

### Card Data vs Card Instance
Spell degradation ("each casting is weaker than the last") means cards carry mutable state. Split into `CardData` (immutable template Resource) and `CardInstance` (runtime copy with mutable state like degradation level). Same pattern handles buffs/debuffs later.

### Bond System — Compose, Don't Duplicate
Bond appears on Enfeld, Divination Sets, and Relics. Design a shared `BondData` Resource (level, thresholds, boon unlocks, consequence triggers) and compose it into each parent system. Don't build three separate bond systems.

### Enfeld Decomposition
Enfeld is a companion, doom timer, deck modifier (tithe injection), visual indicator, and boon granter simultaneously. These should be separate nodes/resources communicating via signals — not one monolithic `EnfeldSystem` script. Prevent the god object.

### Deck Mutation Must Be Atomic
Boon cards and tithe cards are permanently paired. Removing a boon removes its tithes. Never expose raw add/remove on the deck. All mutations go through `add_boon()` / `remove_boon()` which handle pairing atomically. Internal card list stays private.

### Divination Set Roll Strategies
Sets are too mechanically diverse for a single Resource (d4 roll vs. poker hand evaluation vs. tarot archetype modification). Use composition: a base `DivisionSetData` for shared properties and a separate `RollStrategy` Resource that each set implements differently. Design for Tarot/Gambler complexity, not the d4.

### Encounter Type Abstraction
One-on-one (persistent Skepticism across turns) and Crowd (per-roll, self-contained) need different state machines. Design `EncounterSystem` with a type abstraction from the start. The Gun should be an encounter resolution path (`BYPASSED` exit state), not a card — it skips the entire encounter flow.

### Save/Persistence Strategy
Roguelite with run state, meta-progression (skip unlock after first clear), and narrative flags. Decide whether `RunData` is a serializable Resource tree or dictionary-based save file. Every game-state Resource must be designed with serialization in mind from day one.

### Doom Economy — Needs Design Pass
Doom should be an open system that many things can interact with, not a one-way Enfeld punishment ratchet. Known recovery sources to design:
- **Cards** — a playable card that reduces doom during encounters
- **Items** — rare purchasable items that reduce doom (costly)
- **Blind Faith payment** — spend a large amount between encounters to push doom back
- **Gun bullet slot** — sacrifice a max bullet to reduce doom (permanent, irreversible)
- **Boon sacrifice, bond regression** — other potential costs for doom recovery

Doom can also be *increased* by systems beyond tithe failure: pacts with entities, destroying artifacts, narrative events, etc.

Implementation needs:
- Source tracking on `DoomData.advance()` / `reduce()` — so UI can display *why* doom changed
- Between-encounter doom interaction flow (no scene/phase exists for this yet)
- Balance pass: how much total doom recovery is available per run

### Open GDD Questions That Block Implementation
These GDD open questions must be resolved before building the systems they affect:
- **Map structure** (linear/branching/open) — blocks scene management architecture
- **Card type catalog** — blocks Resource hierarchy design
- **Skepticism meter scaling** — blocks encounter balancing
- **Runes/Sigils mechanics** — blocks crafting minigame and spell prep

---

## What To Always Do
- Read `gdd.md` before designing any new system or scene
- Ask before inventing mechanics not described in `gdd.md`
- Keep Resources in `scripts/resources/`
- Keep scene logic in the scene's script, not in autoloads
- Flag anything that contradicts the GDD rather than silently working around it
