# Feedback Loop Template — Learn Skill

Szablon pliku stanu nauki generowanego w Kroku 6 `/learn` i aktualizowanego przez `/learn-review`.

Plik zapisywany obok quest chain w output directory.

---

## Szablon

```markdown
---
type: feedback-loop
topic: "{{TEMAT}}"
slug: "{{TOPIC_SLUG}}"
created: {{CREATED_DATE}}
notebook_id: "{{NOTEBOOKLM_ID}}"
quest_file: "{{QUEST_FILENAME}}"
version: 1
status: active
source: learn-skill
---

# {{TEMAT}} - Feedback Loop

Quest chain: {{QUEST_FILENAME}}

## Stan nauki

| Quest | Status | Quiz | Feynman | CLS | Data |
|-------|--------|------|---------|-----|------|
{{QUEST_ROWS}}

Legenda statusów: `pending` | `passed` (>= 80%) | `soft-pass` (60-79%, powtórka za 3 dni) | `failed` (< 60%) | `adapted` (po adaptacji)

## Pre-generowane pytania

{{PER_QUEST_QUESTIONS}}

## Historia review

_Brak review - uruchom `/learn-review {{TOPIC_SLUG}}` po ukończeniu questa._
```

---

## Zasady generowania

### Quest rows

Generuj po jednym wierszu na quest z quest chain. Pierwszy quest = `pending`, reszta = `-` (nie rozpoczęte).

Przykład:
```
| Quest 1: Fundamenty | pending | - | - | - | - |
| Quest 2: Praktyka | - | - | - | - | - |
| Quest 3: Deep dive | - | - | - | - | - |
```

### Pre-generowane pytania

Dla KAŻDEGO questa wygeneruj blok z pytaniami używając promptów z `review-prompts.md`:

```markdown
### Quest 1: [Nazwa]

**Quiz:**
1. [pytanie mechanizm] — expected: [kluczowe punkty]
2. [pytanie zastosowanie] — expected: [kluczowe punkty]
3. [pytanie trade-off] — expected: [kluczowe punkty]

**Feynman probe:**
Koncept: [wybrany koncept]
Pytanie: "Wytłumacz [koncept] kumplowi który nie zna tematu, w 2-3 zdaniach."
```

### Status flow

```
pending → (review) → passed / soft-pass / failed
failed → (adaptacja + re-review) → adapted → passed / soft-pass
soft-pass → (powtórka po 3 dniach) → passed / soft-pass / failed
```

### Historia review — format wpisu

Po każdym review `/learn-review` dodaj wpis:

```markdown
### [DATA] - Quest X: [Nazwa]

**Quiz:** X/100
- Q1 (mechanism): X/100 — [feedback]
- Q2 (application): X/100 — [feedback]
- Q3 (tradeoff): X/100 — [feedback]

**Feynman:** X/100
- Jasność: X/100 | Kompletność: X/100 | Poprawność: X/100 | Prostota: X/100
- Koncept: [jaki]
- Najlepsze: [co było dobre]
- Do poprawy: [co poprawić]

**CLS: X% → [PASSED/SOFT PASS/FAILED]**

[Jeśli FAILED:]
**Adaptacja:** Przeczytaj wyjaśnienia słabych konceptów i powtórz Review Gate
```
