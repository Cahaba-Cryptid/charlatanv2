# GDD — *The Charlatan* (Working Title)
**Draft v0.1 | Hayden Frank**

---

## Table of Contents
1. [Overview](#overview)
2. [Story & Narrative](#story--narrative)
3. [Themes & Tone](#themes--tone)
4. [Characters](#characters)
5. [Core Gameplay Loop](#core-gameplay-loop)
6. [Resource Systems](#resource-systems)
7. [Stats](#stats)
8. [Items & Equipment](#items--equipment)
9. [World & Towns](#world--towns)
10. [Services (The Shop)](#services-the-shop)
11. [Endings](#endings)
12. [Inspiration & References](#inspiration--references)
13. [Open Questions](#open-questions)

---

## Overview

| Field | Value |
|---|---|
| **Working Title** | The Charlatan |
| **Genre** | Dice / Card RPG, Roguelite |
| **Setting** | American Midwest & East, 1893 — months before the Chicago World's Fair |
| **Platform** | TBD |
| **Engine** | Godot 4.x |
| **Perspective** | TBD |
| **Tone** | Dark Gothic Americana — grim, sardonic, morally ambiguous |

---

## Story & Narrative

### Act 1 — The Rock Farm

Just months before the Chicago World's Fair opens in October 1893, **Silas Fogg** works a failing rock farm. He is numb. Nothing satisfies him. Every day is identical and he is exhausted down to his bones.

Word reaches Silas of a traveling conjurer — an enchanter claiming to bring fortune and influence to anyone willing to pay the price. Desperate, Silas visits the man.

When Silas arrives, something is immediately wrong. He can hear something coming from an object on the conjurer's person — a focus of some kind. A voice. **Enfeld.**

The conjurer cannot hear it. He notices Silas acting strangely — distracted, listening to something — and grows uneasy. He mentally calls out to Enfeld for guidance, the way he always has. Enfeld is silent. The conjurer begins to panic. He starts talking faster, trying to close the deal, trying to get Silas's money and get him moving before something goes wrong.

Silas has a choice: ignore the voice, take whatever the conjurer is selling, and leave. Or listen.

If Silas listens, Enfeld tells him what he is, what the conjurer is, and what the arrangement could be. The conjurer reads the shift in Silas's face. He begins to beg — tells Silas to ignore the voice, that it's an evil spirit trying to lead him astray. He is not entirely wrong. He is also terrified, and his terror is the terror of a man who knows exactly what is happening and cannot stop it.

Silas has no money. He never had a real choice about the land. But he has his father's old **Colt single-action revolver** and six bullets. He is left with:

- **$9.09**
- His father's old **Colt single-action revolver** — 6 bullets
- A backpack: a few changes of clothes, a journal, a small **book of poetry**, a canteen, roughly a week's rations

---

### The Decision

Silas arrives at the conjurer. Immediately something is wrong — a voice is coming from somewhere on the conjurer's person. **Enfeld.** The conjurer cannot hear it. He notices Silas listening to something and grows uneasy. He mentally calls out to Enfeld for guidance, the way he always has. Enfeld is silent. The conjurer begins to panic.

Enfeld tells Silas what he is, what the conjurer is, and what the arrangement could be. The conjurer reads the shift in Silas's face. He begs — tells Silas to ignore the voice, it's an evil spirit trying to lead him astray. He is not entirely wrong. He is also a frightened man who knows exactly what is happening and cannot stop it.

This is the first real player choice — not a menu option, not a dialogue tree. The player either raises the gun or they don't. If they don't, the game ends. There is no other path.

**The player pulls the trigger.**

This is not a cutscene. It is not implied. The input — controller trigger, mouse click, whatever the platform — is deliberate. The game does not do this for you.

In that moment, the gun becomes something else. It is no longer his father's old service revolver. It is the thing Silas used to change his life — in every sense of that phrase. From here forward the gun is a costly and irreplaceable tool: a massive *fuck that* aimed directly at fate. It solves immediate problems. It demands sacrifice every time. Five bullets remain.

Silas uses one bullet. He builds the windchime with his own hands.

**The Crafting Sequence:** The player does not skip this. A mini-game walks through each step of constructing Enfeld's focus:

- **Whittle the bones** — shaping the conjurer's remains into the chime's hanging pieces. Introduces the idea of objects having crafted properties.
- **Cut and shape the tongue** — the paddle that will catch the wind. It is larger than it should be. The player has to work with that.
- **Carve the runes** — oxblood-colored sigils etched into each bone. Introduces the rune/sigil system before the first real encounter.
- **Assemble the windchime** — the final act. It is done. It makes a sound.

The tone is not a puzzle. It is not a fun crafting screen. It is something the player does because they have to. The game does not hurry them. It does not look away.

By the time the windchime is finished, the player has spent real time making it. They know what it is. They know what they used.

**Skip behavior:** On the first playthrough, there is no skip option. No button prompt. No indication one could exist. The sequence simply begins and the player does it. On all subsequent runs, a skip becomes available — but only then. The option to skip only exists once the player has proven they already know what it costs.

**Recap cutscene:** On subsequent runs, instead of the full crafting sequence, the player is shown a short atmospheric recap — thirty seconds or so. Voiceover, sparse imagery or simple animation. The rock farm. The conjurer's camp. The voice in the focus. The begging. The shot. The sound of the windchime coming together. Skippable at any point.

Tone reference: Witcher 3's chapter recaps — written like someone telling you a story, not summarizing a tutorial. Silas narrates it himself. Dry. A little sardonic. Already past the point of feeling bad about it.

This is how every run begins. There is no version where this does not happen. There is no version where someone else does it.

---

### Act 2 — The Charlatan

With the tome in hand and the windchime hanging from his cart, Silas becomes what the conjurer was: a traveling miracle worker. He is broke, morally compromised, and directionless — but alive, and moving.

Survival income from selling magical services is thin. He barely scrapes by. Over time Silas discovers:
- A loose **community of others** with minor real power of their own.
- The broader **spiritualist community** — mostly frauds, but some of them aren't.
- A growing collection of **trinkets, relics, and artifacts**, some useful, some dangerous.

The further he travels, the more he is drawn into a personal war against religion, gullibility, and the machinery of belief. What begins as survival becomes a vendetta.

**Branching through tools:** There is no fixed story fork. The player's path emerges from which tools they bond with, which boons they take, which towns they work, and what they are willing to sacrifice. Two runs will not tell the same story. The tools are the branches.

---

### Act 3 — The Reckoning

> *It's not until the end of the journey that he realizes it was never worth burning with hatred for these things.*

Silas let something — the voice, the book, his own grief — take over and destroy not only the lives of those around him, but his own. The destination matters less than the wreckage he leaves behind.

Multiple endings are possible depending on choices made throughout the run. (See [Endings](#endings).)

---

## Themes & Tone

| Theme | Expression |
|---|---|
| **Faith vs. Science** | The World's Fair looms as a symbol of technological progress. Silas's world is being made obsolete. He resents it — and yet he exploits the same blind belief he rails against. |
| **Exploitation of Belief** | Religion in this world has no magical power. Its *blind faith* — the sincere emotion of believers — does. The divine is absent; the human is everything. |
| **The False Prophet** | The conjurer is a false prophet archetype — promises transformation, demands everything, delivers nothing. Silas's vendetta against religion is personal, not philosophical. The irony that he becomes a version of the same thing is the spine of the story. |
| **Obsolescence & Worth** | Silas feels discarded by the changing world. The irony: he is more capable, more real, than almost anyone around him. He just can't see it. |
| **The Corrupting Bargain** | Every source of power in this game has a cost. Nothing is free. The question is always what you're willing to give up. |
| **Performative vs. Authentic** | The tension between real magic and chicanery runs through every encounter. Authenticity is more powerful and more dangerous. |

**Tone Reference:** Dark Gothic Americana. Think: muddy roads, lamplight, grief worn like a coat, a traveling man who smells like smoke and bad decisions.

---

## Characters

### Silas Fogg *(Protagonist)*
A young man who was a rock farmer and is now something else. Haunted. Competent in ways he doesn't fully understand. Deeply angry — at the world, at the conjurer, at himself. Over the course of the story he has the potential to become a monster, a charlatan, a saint, or something stranger.

### Enfeld *(The Spirit)*
Bound to the Dark Tome. Intelligent, ancient, self-interested. Enfeld presents himself as a guide and benefactor, but his agenda is his own. He cannot be fully trusted and both characters know it. The nature of his binding — and what it means for Silas — is a slow reveal.

**Core concept:** Enfeld is a symbiote demon. He needs a host. The host gets power. The relationship is genuinely mutually beneficial — until it isn't. He is not malevolent toward Silas specifically. He is indifferent to hosts as individuals. Silas is interesting right now. If Silas fails, someone else will be interesting next. The windchime will hang in a new window. The tongue will learn a new name. Enfeld is in it for the love of the game. You don't matter. There will always be Enfeld.

**The Focus:** Enfeld's vessel is made from the tongue and bones of The Conjurer. As part of his deal with Enfeld, Silas was required to kill the Conjurer and craft the focus himself — using one of his six starting bullets. The deal was never purely about guidance or revenge. It was about getting Silas to pull the trigger. Enfeld needed a host willing to kill to bind him. Silas obliged without fully understanding what he was agreeing to. The windchime he carries for the rest of the game is the first man he ever murdered, built by his own hands.

**Physical form:** Enfeld manifests as a windchime made of polished bone. Runes the color of oxblood are etched into each bone. The paddle that catches the wind is a desiccated tongue — larger than it should be for a human. When Enfeld speaks to Silas, the tongue undulates. Only Silas can hear him, but anyone nearby who witnesses the chime will see the tongue reanimate. It occasionally drools when animated.

**Bond & leveling:** Enfeld is not a tool — he is a companion system that runs in parallel to everything else. Silas always has Enfeld, in addition to whatever Divination Set or items he carries. Bond with Enfeld accumulates passively over the run. It is not chosen. The longer Silas survives, the deeper the bond grows — the windchime adds bones, the runes shift, the tongue becomes more present.

Bond levels unlock **boons** — the game term for benefits granted by Enfeld and other sources. These boons are real and meaningful. Ignoring Enfeld is not a viable strategy; his boons are part of what makes Silas competitive.

**The Revelation:** It is not immediately clear that Enfeld is feeding on Silas. The relationship presents as a fair exchange of power. Only at a certain bond level does the nature of the arrangement become apparent — the balance can be maintained, but it requires active effort. It is not a death sentence. It is a negotiation Silas did not know he was entering.

**The Doom Condition:** Enfeld is patient, but not indefinitely. If Silas is not moving toward a win state fast enough, Enfeld senses a failing host and begins to consume him. This is what Enfeld does. The Conjurer was not merely a fraud who happened to carry the tome — he was a previous host. Silas is next in a line. How many came before, and whether any of them ever actually won, is left for the player to wonder.

At maximum bond, Enfeld demands to be fed **Blind Faith after every encounter**. Failing to generate enough accelerates the **doom timer**. If the doom timer fills, the run ends — Enfeld consumes Silas and moves on to find a new host.

**The Tongue as Doom Indicator:** The state of Enfeld's tongue is a visual representation of how close Silas is to being consumed. It evolves in stages:

| Stage | Appearance | Doom State |
|---|---|---|
| **1** | Small, dried, human-sized. Hangs still. | Safe — bond is shallow, Enfeld is dormant |
| **2** | Larger. Begins to move more freely in the wind. | Bond deepening — boons available, no cost yet |
| **3** | Noticeably oversized. Begins to drool. | Revelation threshold — Silas understands the deal |
| **4** | Shape begins to morph. Less human. More deliberate. | Doom timer active — Blind Faith demands begin |
| **5** | Slavering, whip-like. Prehensile. Demonic. Strains toward Silas. | Critical — consumption imminent if not fed |

**Open question:** Is Enfeld the same entity across both story branches? Is Branch B's version of him more dangerous?

### The Conjurer *(Catalyst)*
The traveling miracle peddler who sets everything in motion. Dead by the end of Act 1.

He was Enfeld's previous host — a warlock to Enfeld's patron. When he took the deal, he understood exactly what he was entering. There are only two exits: become powerful enough that Enfeld cannot consume you — a lich, a cult leader, something legendary and unkillable, so far beyond mortal that the doom clock becomes irrelevant — or be consumed when the balance fails. Death or indefinite eternity on a razor's edge, with the glimmer of something extraordinary just far enough away to keep you moving.

He didn't make it. For an indeterminate stretch of time (days, decades, centuries — unknowable) he rode the edge, fed the tithe, extended his reach under Enfeld's influence. But the road is long and hard and demands literal daily sacrifice, and eventually the balance tipped. He has been on the wrong end of the doom clock for some time. Fading. Still running the only life he has left, because there is no other life — he is death-bound to Enfeld. This is what his existence is now.

When Silas walks in, Enfeld has already made his decision. The conjurer doesn't know it yet.

The moment Silas begins to listen to Enfeld, the patron cuts the connection. The conjurer reaches out mentally — the way he always has, the way that has always worked — and finds silence. Not a bad connection. A closed door. He is suddenly psychically deaf, dumb, and mute. Stripped of everything. Just a man caught mid-sentence with a stranger pointing a gun at him.

He understands exactly what that silence means.

**This is what Silas is looking at when he pulls the trigger.** He sees the proof of concept for failure. He knows the deal. He pulls the trigger anyway — because he believes he can be the one who makes it. Every host believed that. That's the real horror of Enfeld.

He is also the material Enfeld's focus is made from. Silas killed him — one of his six starting bullets — and crafted the windchime from his tongue and bones with his own hands. Whether he knew this fate was coming, or died believing he was simply being replaced, is worth defining.

---

## Core Gameplay Loop

> *Survive → Perform → Spend → Acquire → Repeat*

1. **Travel** — Move between towns on a map. Events can occur en route.
2. **Read the Town** — Learn what the people believe. What legends exist here? What fears? What void do they need filled?
3. **Prepare Your Show** — Assemble your available tools: real spells, trinkets, prestidigitation, blind faith reserves.
4. **Perform / Sell** — Offer services or run performances. Dice/card resolution determines outcome.
5. **Manage Resources** — Magic spent, blind faith gained or lost, shear will tested. Manage the fallout.
6. **Acquire** — Spend money on new items, information, or contacts. Find artifacts. Strike deals.

---

## Encounter System

### The Turn
Encounters are resolved through a dice-first, card-response loop:

1. **Roll your Divination Set** — the situation unfolds. The result determines how many cards you draw this turn.
2. **Draw cards** equal to the roll result.
3. **Play cards** from your hand to shape the outcome — spend Magic, invoke Blind Faith, deploy a totem, run a prestidigitation move.
4. **Resolve** — your played cards drain the NPC's Skepticism meter.

A bad roll doesn't end an encounter — it limits your options. A great roll hands you tools, but you still have to play them right.

### Encounter Types

**One-on-one** — The NPC has a fixed Skepticism pool. You chip away at it across multiple turns. Rewards careful play, reading the mark, resource management.

**Crowd performance** — Each roll sets the difficulty of that specific moment. The crowd is volatile. You string together a sequence of moments, each self-contained. High variance, high reward.

### The Gun
A special card that bypasses the encounter system entirely. Plays regardless of what you drew. The problem goes away.
- Costs **magical ammo** — a finite resource, not a standard consumable.
- Skips the encounter, which means skipping its rewards.
- Has narrative weight — using it is a choice, not just a mechanic.
- Usage likely feeds into ending conditions.

---

## Divination Sets

Your Divination Set is your dice — the object you use to open each turn. It is equipment. It has a history. It tells a story.

You can own multiple sets but can only attune to one at a time. Swapping is a strategic choice governed by the **Channeling** stat.

### How They Work
Each set produces a number (or range of numbers) that determines your card draw for the turn. The mechanical output is the same across all sets — what changes is the range, the variance, the odds, and the *feel*.

### Synergy: Archetypes & Blind Faith
Sets that produce archetype modifiers (like the Tarot deck) stack with Blind Faith bonuses. A Blind Faith vessel spent on a turn where the arcana already shifted your card types compounds — the modifier applies first, then Blind Faith amplifies the result. This is an intentional build path.

### Swapping Sets
Sets can only be swapped **before an encounter begins**. Choosing the right tool for the situation is part of the strategy. Once the roll happens, you're committed.

### Bond & Leveling
Using a Divination Set builds your **bond** with it. Bond is how sets level up — the more you use a tool, the more it responds to you.

However, leveling up is not purely beneficial. Boons and consequences are mixed in together. A set that levels up might become more powerful *and* more dangerous. This is intentional — the objects have histories, and histories have weight.

**Examples of level-up consequences:**
- The dead man's dice starts demanding things from you at bond level 3
- The scrying mirror becomes less predictable the deeper your bond goes — it starts showing you things you didn't ask for
- The gambler's deck begins stacking the odds in ways that feel personal — good runs feel too good, bad runs feel targeted

### Destroying a Set
A Divination Set can be broken down into **components** for upgrading other sets or items. Nothing is wasted. A weak set you've outgrown may be worth more as raw material than as a tool.

Destroying a set with a high bond level may have additional consequences. You built something with that object. Breaking it apart isn't neutral.

### Example Sets

| Set | Mechanic | Story |
|---|---|---|
| **Weighted d4** *(starter)* | Tends to roll 3. Enchanted: a 1 always becomes a 2. Never catastrophic, never great. | Silas's first real magic object. Humble. Rigged just enough to survive. |
| **Bone runes** | Pulled from a bag. High variance. Patterns across a run may unlock bonuses. | Taken from a hedge witch. The bones remember who cast them. |
| **Tarot deck** | Draw a card. The archetype modifies the *type* of cards you draw, not just the number. Stacks with Blind Faith. | Belonged to a New Orleans spiritualist. The arcana have opinions. |
| **Gambler's deck** | Draw a poker hand. Pair / straight / flush / full house each yield different draw counts. | A cardsharp's tools. The better the hand, the more you have to work with. |
| **Dead man's dice** | Rolls high more often than it should. Occasionally triggers a curse. At higher bond, starts making demands. | Someone lost their life over these. The debt isn't settled. |
| **Scrying mirror** | Range is unknowable at first. Patterns emerge over time — then start to shift again. | Belonged to a former enemy. Their spirit still inhabits it. Pulls numbers from the void. |

### Design Intent
The Divination Set is the primary vehicle for *objects telling stories*. Each acquisition has history. The player should remember where each set came from — not because the game tells them to, but because the object made them feel something.

The best sets have personality: they reward learning, they occasionally betray you, and they change the longer you carry them.

---

## Card Deck & Boon System

### The Deck
Silas's deck is split into two categories:

**Base cards** — always present. His starter tools: basic prestidigitation moves, cold reading techniques, a spell or two from the tome. These are the floor.

**Boon cards** — acquired through play. Each boon is a meaningful upgrade: a powerful spell, a compelling performance technique, a relic's effect made playable. Boons are never free.

### Tithe Cards
Every boon card enters the deck paired with a fixed set of **tithe cards** — Enfeld's cut, baked directly into the deck's probability. Draw a tithe card and Enfeld demands payment: Blind Faith, Magic, or another resource depending on the boon's nature and bond level.

This means the player cannot stack their deck with powerful cards without also accepting risk. The more boons acquired, the more tithes circulate in the deck. Great highs, dangerous lows.

**Failing to pay a tithe advances the doom timer.**

### Boon/Tithe Pairing
The cost of each boon is known before it's taken. The player is always presented with a choice — the boon on offer, and the exact tithe cards that come with it. There are no surprises. The bargain is clear. The player agreed to it.

This is thematically intentional. Every source of power in this game has a declared cost.

### Mitigation
Outside items can alter tithe cards — reducing what they demand, changing the resource type, or deferring payment. Enfeld does not care how his tithe is managed, only that it is paid. Using the power of others to keep his demands quiet is an entirely valid strategy. He is not offended by cleverness.

Mitigation items do not remove tithe cards. Only removing the associated boon removes its tithes.

### Removing Boons
A boon and its tithe cards are bound together. Remove the boon from the deck and its tithes leave with it. Giving up a boon to clean the deck is its own strategic cost — the power goes with it.

### Deck Composition as Strategy
A lean deck with a few strong boons and manageable tithes plays very differently from a bloated deck chasing maximum power with tithes everywhere. Both are viable. Both have failure modes. The ideal balance is personal — and shifts as the run progresses and the doom timer becomes a real concern.

---

## Resource Systems

### Magic
The rarest and most valuable resource. Real sorcery. Does not regenerate passively.

**Replenishment options (all have costs):**
- **Blood offerings** — forcibly taken from someone (moral cost, potential consequences), willfully given (requires trust/relationship), or residual magic from a dying/destroyed source.
- **Pacts with entities** — borrow power from nefarious beings. You will owe a favor. The favor may cost you more than the power was worth. You may be asked to sacrifice someone and receive nothing in return.
- **Destroying an artifact** — consume an object for its inherent power. Receive a curse.
- **Founts of power** — rare environmental finds. Luck.

### Blind Faith
Not religion — the sincere emotional belief of individuals. Collectible. Usable.

- Harvested through genuine emotional moments: a nun's prayer, a grieving widow's devotion, a child's fear of the dark.
- Can be stored in objects (a rosary, a carved token, a letter).
- Boosts believability of magical workings — makes chicanery look real and real magic look divine.
- Universal but weaker when used broadly; potent when matched to local belief.

**Example:** A nun shares her spiritual journey with Silas. As her emotion builds, she gives him her rosary. It now holds her blind faith. Silas can spend it for a power boost later, or hold onto the object itself as a vessel.

### Prestidigitation (Fake Magic)
When real magic is unavailable or too costly, Silas can attempt sleight of hand and theater.

> **Scene seed — The Tie:** At some point in Act 2, a figure in the spiritualist community teaches Silas a version of the following: a well-dressed man, eye contact, a slow rhythmic build — foot stomp, finger snap, chant. *"People are attracted to rhythm. The brain surrenders to a beat before the mind catches up."* This scene introduces or upgrades prestidigitation as a genuine tool. The technique has a real-world basis. It requires no magic whatsoever. See design reference note for full account.

- Lower impact than real magic.
- Higher risk of being caught. NPCs have individual **Gullibility** ratings.
- Success depends on: NPC gullibility, local belief alignment, preparation, available props.

---

## Stats

| Stat | Description |
|---|---|
| **Shear Will** | Resilience / health equivalent. Not granular hit points — reflects overall capacity to survive an ordeal. Inspired by Lichdom: a single event resolves as a binary outcome against your current will. |
| **Magic** | Your pool of real sorcery. Limited. Precious. (See Resource Systems.) |
| **Blind Faith** | Stored sincere belief from others. Boosts effectiveness of magical and fake workings. |
| **Armor** | Physical protection from harm. |
| **Channeling** | How many magical items or properties your body can actively make use of at once. Determines item "slots" for enchanted gear. |
| **Unnatural Fortitude** | You can die and return X times. Lose all Fortitude and die — the run ends. Permanent death. |

---

## Items & Equipment

Items can be: things to sell to clients, consumables that temporarily boost your power, or relics that have ongoing effects (which may help, hurt, or both).

The **Channeling** stat governs how many magical properties you can actively use. A necklace is just a necklace; a *magic chain* can hold multiple charms, but only as many as your Channeling allows. Stacking and compounding enchanted items is an intended build path.

### Spells & The Tome
- Spells degrade with use — each casting is weaker than the last.
- Spells can be recharged, but the price is significant.
- Runes and sigils are a mechanic — likely tied to spell preparation or object enchantment. (Needs development.)

### Starting Items (Silas's Inventory)
| Item | Notes |
|---|---|
| **The Dark Tome** | The initial source of Silas's power. Taken from the dead/fleeing conjurer. Contains a book of spells, each weakening with use. Enfeld is connected to this object. |
| **The Gun** | His father's old Colt single-action revolver. One of his last few possessions. Likely has narrative weight beyond damage output. |
| **The Poetic Book** | A small book of poetry Silas carried from the farm. A remnant of who he was before. May have latent power. |
| **$9.09** | Starting funds. |

### Acquirable Relics (Examples)
| Item | Notes |
|---|---|
| **The Worn Bible** | A bindable relic. Holds the story and technique of a man who understood rhythm as a tool of control. Each bond level reveals more of the story and deepens the prestidigitation technique. Requires no Magic. See design reference: *The Tie*. |

### Item Categories (For Sale / Use)
- Totems
- Charms
- Spells
- Curses
- Enchantments
- Soothsaying / Fortune-telling
- Brokering deals with deities and nefarious entities (on behalf of clients)

---

## The Reading Cart

Silas conducts his business from a **horse-drawn reading cart** — his mobile parlor, his stage, his home. It is upgradable across the run.

### The Encounter Space
One-on-one encounters take place inside the cart. The camera perspective is fixed:

- **Silas** sits behind a reading table, facing the NPC.
- **The NPC** sits across from him. Over the NPC's shoulder is the **customer entrance** — the cart's open door, framing a dark night outside.
- **Enfeld** hangs from the **window at Silas's right shoulder**, open to let in a crossbreeze. He dangles in the wind like a windchime.

The NPC is none the wiser. They hear a strange windchime somewhere nearby. They do not see what the player sees.

**Only the player's perspective frames Enfeld.** The tongue's current stage is always visible to the player over Silas's right shoulder — a constant, silent indicator of where the doom timer stands. The NPC never reacts to it directly, though they may comment on the sound, or feel inexplicably uneasy.

### Upgrades
The cart can be upgraded across the run — better appointments, new props, additional storage for items and relics. Upgrades may affect NPC first impressions, available services, and the believability of performances.

> *Upgrade details need development.*

---

## World & Towns

Towns actively shape what magic will land. Each location has a **local belief profile** — a set of legends, fears, spiritual traditions, and cultural background that influences how NPCs receive your work.

**Example:** A port town has deep legends of a dark beast living in a sea cave. Whether the beast is real or not, the people believe. A whale-bone totem carved with wards performs exceptionally here. A raccoon skin buried in peat bog for a month — probably not.

You have to work with what you carry and can afford. Some items are general-purpose but less convincing; others are extremely effective in the right locale and useless elsewhere.

### Belief Matching vs. Transgression

Every community presents a choice: meet their beliefs where they are, or push against them.

**Belief-matched approach** — using tools and techniques that speak the community's language. Lower difficulty, stable rolls, receptive NPCs. Lower Blind Faith yield. You are confirming what they already believe. Comfort is cheap.

**Transgressive approach** — using something the community finds disturbing, alien, or repulsive. Higher difficulty, worse baseline rolls, real risk of panic or exposure. Higher Blind Faith yield. Genuine fear and genuine wonder run on the same current. A community watching something they cannot explain generates far more raw belief than one nodding along to the familiar.

**Example — Rural Christian community:**
The Worn Bible opens to a random passage each turn; chapter and verse determine the base roll. Stable, efficient, low yield. Casting bones to consult a minor spirit is harder and riskier but pays significantly more Blind Faith. The devout widow and the lapsed churchgoer sitting next to her will not react the same way to either.

**Abandoned places of worship** are a special case:
- Can serve as a catalyst for gathering power.
- Can be used as a venue for a performance or shop, gaining bonuses.
- By filling the void left by a previous faith, you can draw on residual belief energy.

### NPC Gullibility
Individual characters have a Gullibility rating on a spectrum — from naive and credulous to a trained philosophical skeptic who will take you apart in public. Reading the room and choosing your mark matters.

---

## Services (The Shop)

Silas makes his living as a traveling miracle worker. Services he can offer:

- **Object enchantment** — imbuing purchased or found items with real or fake magical properties.
- **Blessings and wards** — protection from spirits, illness, bad luck.
- **Curses** — for those who want harm done.
- **Soothsaying** — reading fortunes. Cold reading + real vision if Magic is available.

> **Scene seed — The Black-Haired Boy:** A soothsaying encounter where Silas delivers a true reading via real Magic and the NPC rejects it — because the truth was unwelcome. No payment. Possibly accused of fraud. The mechanic this teaches: prestidigitation sometimes pays better than the truth. People do not always want accurate readings. They want comfortable ones. See design reference note for full account.
- **Deal brokering** — arranging agreements between clients and supernatural entities. High risk/reward.
- **Occult goods** — selling totems, charms, potions, minor enchantments.

The quality and impact of each service depends on: available resources, whether real magic is used, local belief alignment, and NPC receptiveness.

---

## Endings

Multiple endings are intended. Final destinations and conditions are not yet fully defined.

**Thematic intent:** The journey is ultimately about what Silas sacrifices to his anger and what, if anything, he reclaims. The Chicago World's Fair — bright, modern, hopeful — may serve as a literal or thematic destination in some endings.

**Possible ending axes:**
- Did Silas complete Enfeld's mission? What did it cost?
- What happened to the communities he moved through?
- Does he arrive at the Fair? As what?

---

### The Good Ending — Chicago, October 1893

Silas arrives at the Chicago World's Fair in a **fine cart**. Not magical, not transformed — just well-appointed. The kind of cart that says he made it. The balance with Enfeld holds. Not comfortably — it never will be comfortable — but it holds. He is not the conjurer. He did not fade. He rode the razor's edge long enough and hard enough that the edge is starting to feel like solid ground.

He is not a lich yet. He is not legendary yet. But he can see the road that leads there, and for the first time it looks like something a man could actually walk.

There is a **final hurdle** before he gets to feel it — one last thing to overcome on the threshold of the Fair. Then he's through.

He stands at the entrance to the most spectacular event in America. Electric lights. Crowds. The noise of a new century arriving. And somewhere on the fairgrounds, he sees one of the early **motor vehicles** on display — a curiosity, a prototype, something most people are laughing at.

Silas is not laughing. He sees exactly what it means. A motorized age means more roads, more towns, more marks, more mobility. The traveling charlatan with real power and a demon in his window is about to have the run of a continent.

It's a quiet ending. No divine confrontation. No explosion of light. Just a man who survived, adapted, and can see the road ahead stretching out for the next fifty years.

**Sequels / DLC:** Each subsequent chapter follows Silas into a new era — new setting, new technology, the same bone windchime. The second book Enfeld needs remains a through-line. The scope of each chapter is self-contained; the larger story accumulates across them.

> *The final hurdle needs definition. The specific nature of the Enfeld balance at this point needs definition.*

---

## Inspiration & References

| Source | What to Take From It |
|---|---|
| **Lichdom** | Health as willpower / survivability of a whole ordeal, not granular attrition. Binary "did you make it through?" resolution against your current will. |
| **Balatro** | Compounding modifier systems, items as data with hooks, emergent build complexity from simple rules. |
| **TTRPG pacing** | Encounter variety, moral weight of resource expenditure, faction/relationship consequences. |

---

## Open Questions

These are unresolved design or narrative issues that need answers before this section is locked.

- [ ] **Final title.** *The Charlatan*, *Fogg*, *The Book*, something else?
- [ ] **The Conjurer.** Is he dead in all branches? Does he appear later?
- [ ] **Runes/Sigils.** How do they work mechanically? Spell preparation? Object enchantment?
- [ ] **Divination Set components.** What are the component types when a set is destroyed? Are they generic or set-specific?
- [ ] **Bond consequences.** Define specific level-up boons and consequences for each example set.
- [ ] **Tarot archetypes.** Which arcana matter mechanically? Does the full Major Arcana apply or a subset?
- [ ] **Skepticism meter values.** How much Skepticism does a typical NPC have? How does it scale with NPC type and town?
- [ ] **Card types.** What is the full set of card categories in the starter deck?
- [ ] **Enfeld's true agenda.** What does he actually want?
- [ ] **Endings.** Define at least 3 distinct ending states.
- [ ] **Map structure.** Linear, branching, open world? How is travel handled?
- [ ] **Time pressure.** Is the World's Fair a real deadline mechanic, or only narrative?

---

*GDD Draft v0.1 — compiled from design notes. Subject to heavy revision.*
