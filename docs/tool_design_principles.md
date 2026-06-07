# Tool Design Principles

Distilled from studying Sublime Text, ImHex, ripgrep, jq, fzf, Fish shell, Vim/Helix,
Warp, and Zed — what separates beloved tools from merely functional ones.
These are principles for design decisions, not a feature list.

---

## 1. Perceived Responsiveness Trumps Raw Speed

The goal is not benchmarks — it is bounding every user-initiated action within ~100ms
and handling the rest asynchronously. Sublime Text renders text before you finish typing;
Fish shell runs syntax highlighting async so the prompt never freezes. Beyond 300ms,
users assume something broke. The feeling of speed matters more than the measurement.

*Sublime Text (C++ core, instant startup), Fish (async highlighting),
Zed (GPU rendering so scroll never stutters)*

---

## 2. Correctness Is Non-Negotiable

Speed and features are noise if the tool occasionally gives wrong answers. Ripgrep's
explicit priority order: correctness first, then speed. A tool you can't trust, you use
defensively. A tool you trust, you use generously — in CI, in pipelines, at 2am.

*Ripgrep (full .gitignore spec, proper Unicode always on), jq (deterministic filter
semantics, no hidden state), Helix (tree-sitter for accurate structural selection)*

---

## 3. Smart Defaults, Not Zero Config for Its Own Sake

The goal is not eliminating configuration — it is embedding the right decisions upfront.
Fish makes autosuggestions, color, and history work with zero config because those are
product choices, not plugin opportunities. The test: if every new user has to solve the
same setup problem, that solution belongs in the default.

*Fish (failures of defaults, not user negligence), Helix (LSP + tree-sitter built-in),
Ripgrep (ignores .gitignore and binary files by default)*

---

## 4. Pick a Side in the Composability Tension

Unix says "do one thing well." Beloved tools honor the spirit while choosing deliberately
where to draw the boundary. Ripgrep bundles encoding detection and ignore-file handling
because bundling them makes the common case dramatically better. jq stays narrow and lets
everything compose around it. The failure mode is trying to please both: half-composes,
half-bundles, benefits of neither.

*Ripgrep (deliberately violates Unix separability for UX wins), jq (pure composable
node — output is always valid JSON), fzf (one thing: fuzzy selection; exports via
stdout so anything uses it)*

---

## 5. Progressive Disclosure of Complexity

The new-user surface and the expert surface can coexist if complexity is layered, not
hidden. The command palette — first popularized by Sublime Text — is the canonical
example: a new user types a word and discovers a feature; a power user memorizes the
shortcut shown beside it. The UI teaches the shortcut as a side effect of use.

*Sublime Text (command palette — discoverability and shortcut teaching in one surface),
Fish (tab completion with descriptions), ImHex (basic editing → pattern language →
scripting → disassembler, each layer only appearing when needed)*

---

## 6. Keyboard-First as a Compounding Investment

Higher upfront cost, lower long-term friction. The payoff is flow state — hands never
leave the keyboard, context never breaks. Helix refines Vim's model with selection-first
editing: you see the affected region before committing the action, removing the most
common source of mistakes while preserving all the compounding benefits.

*Vim/Neovim (modal editing as a composable grammar), Helix (selection-first — see the
range before acting), fzf (type → filter → navigate → confirm, no mouse required)*

---

## 7. Output Is the Interface

For tools that produce output, its quality determines composability, debuggability, and
trust. Three layers matter: human readability (color, structure, sane line lengths),
machine composability (JSON mode, correct exit codes, stdout/stderr separation), and
signal-to-noise ratio. Warp makes terminal output navigable by grouping each command's
result into a discrete block.

*jq (colored structured output by default, pure pipe-composable), Ripgrep (file/line
context for humans; --json for machines), Warp (block-based output — each command's
result is a selectable unit)*

---

## 8. Extensibility Through a Domain Language

The most versatile tools give users a language to express domain intent, not just a
plugin slot to insert code. ImHex's Pattern Language lets users define arbitrary binary
structures — turning "hex editor" into "universal binary format analyzer." This is
different from a plugin API: it is a declarative vocabulary for the tool's domain that
any user can wield without being a contributor.

*ImHex (Pattern Language — define custom binary structures; community patterns for any
format), jq (filter DSL that composes into arbitrarily complex transformations), Vim
(Lua as first-class extension substrate; the modal grammar itself is composable)*

---

## 9. Predictability Respects Muscle Memory

Developers spending hours daily in a tool encode its behaviors into reflex. Violating
established conventions — even for good reasons — destroys that investment. Standard
flags, stdout for data / stderr for diagnostics, nonzero exit codes on failure, consistent
subcommand naming. When every tool in an ecosystem follows these conventions, they become
a shared grammar that reduces cognitive load to zero.

*Ripgrep (honors grep flag semantics where sensible), Git (consistent noun-verb structure;
exit codes reliable enough for scripting), Fish (uniform syntax — once understood,
discovery generalizes everywhere)*

---

## 10. The Interface Gets Out of the Way

The best tools minimize the distance between intent and result: no splash screens, no
mandatory wizards, no configuration that must precede use. Sublime Text's team
deliberately stayed small to maintain this clarity — fewer people means fewer features
fighting for screen space. Fish's "Law of User Focus": implementation convenience never
wins over user experience.

*Sublime Text (plugins augment the clean default, they do not replace it), Helix (open
it and edit; no ritual), Ripgrep (invoke it; it does the right thing with zero flags for
95% of searches)*

---

## 11. Opinionated Constraints Enable Creative Freedom

Fish's "configurability is the root of all evil" is not laziness — it is an argument that
endless configurability externalizes design failures onto users. When a tool makes a
definite choice, users stop debating the choice and start using the tool. Helix's lack of
a plugin system is also why users report lower configuration fatigue and faster
onboarding. Constraints concentrate creativity onto the actual work.

*Fish (rejected POSIX compatibility to be internally coherent), Helix (no plugin
ecosystem; LSP built-in, not bolted-on), jq (one data model — JSON in, JSON or text out)*

---

## 12. Love Lives in the Long Tail of Details

What separates beloved from merely functional is usually not the headline feature but the
accumulated small decisions. ImHex defaults dark "for people who value their retinas at
3am." Ripgrep shows context lines with separators so results read like code, not a log.
Fish suggests corrections for mistyped commands instead of printing `command not found`.
These details signal that the authors use their own tool and paid attention to friction.

---

## The Through-Line

Beloved tools share the conviction that the author's job is to solve the hard problem
once — not distribute it to every user. Speed, correctness, good defaults, and considered
output are all expressions of the same underlying ethic: respect for the person on the
other side of the prompt.

---

## Implications for dash_tools

Areas where these principles have the most leverage:

**Principle 7 — Output is the interface.** Code editors already benefit from syntax
highlighting. Plain-text output fields (hash values, encoded strings) could be improved:
monospaced font distinct from input, always-visible copy affordance, larger readable size.

**Principle 5 — Progressive disclosure.** Settings are a flat list. Tools with many modes
(JSON formatter, XML) could promote the most-used action and tuck advanced options
(indentation mode, XPath query) below the fold rather than in the same visual weight.

**Principle 3 — Smart defaults.** The autoRun toggle is global. A smarter default would
be autoRun on for fast tools, off by default for expensive ones (hash of large inputs,
regex over huge text).

**Principle 12 — Long tail of details.** High-signal small details: word/byte count
updating in real time in the string inspector, error messages that name the line and
suggest a fix, clipboard detection banner that explains why it matched not just that it
did.
