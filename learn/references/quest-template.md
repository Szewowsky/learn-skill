# Quest Template — Learn Skill

Szablon transformacji planu nauki w format gamifikowany (questy z achievementami).

---

## Struktura pliku quest

```markdown
---
type: quest-chain
topic: "[TEMAT]"
slug: "[topic-slug]"
created: YYYY-MM-DD
notebook_id: "[notebook_id]"
version: 1
quests: [liczba questów]
source: learn-skill
---

# [TEMAT] — Quest Chain

[Ile questów], ~[łączny czas], od zera do [co umiesz na końcu].
Wymagania: [prerequisites z planu nauki].

---

## QUEST 1: [Nazwa questa] (~XX min)

**Cel:** [co się nauczysz — 1 zdanie]

**Źródło:** [tytuł filmu YouTube + link]

### Krok 1: [nazwa kroku]

- [ ] [konkretna instrukcja — co zrobić/obejrzeć/przeczytać]
- Obejrzyj fragment: [timestamp range, np. 0:00-12:30]

### Krok 2: [nazwa kroku]

- [ ] [instrukcja praktyczna — coś do zrobienia, nie tylko oglądania]
- Tip: [wskazówka z filmu]

### Krok 3: [nazwa kroku]

- [ ] [zadanie do wykonania — max 15 min]

### Sukces wygląda tak:
[Opis tego, co powinieneś rozumieć/umieć po tym queście. Konkretne, weryfikowalne.]

### Achievement: [Kreatywna Nazwa]
Odblokowałeś: [1 zdanie — co umiesz po tym queście]

> **Po ukończeniu:** wpisz `/learn-review [TOPIC_SLUG]` żeby sprawdzić zrozumienie i odblokować następny quest.

---

[... kolejne questy ...]

---

## Podsumowanie — Twoja ścieżka

| Quest | Czas | Achievement |
|-------|------|-------------|
| Quest 1: [nazwa] | ~XX min | [nazwa achievementu] |
| Quest 2: [nazwa] | ~XX min | [nazwa achievementu] |
| ... | ... | ... |
| **Łącznie** | **~XX min** | **X achievementów** |

**Po ukończeniu wszystkich questów będziesz:** [co konkretnie umiesz — 2-3 zdania]
```

---

## Zasady generowania questów

### Mapowanie plan nauki → questy

- **Prerequisites z planu** → Quest 0 lub intro sekcja (jeśli krótkie — wpleć w Quest 1)
- **Każdy major topic / dzień z planu** → osobny Quest
- **Quick wins z planu** → wcześniejsze questy (Quest 1-2), jako praktyczne kroki
- **Deep dives z planu** → późniejsze questy (ostatnie 1-2)
- **Każdy Quest = 1 sesja nauki** (15-45 min, nie więcej)

### Checkboxy

Każdy krok w queście ma checkbox `- [ ]`. To pozwala trackować progres.
Checkboxy = konkretne akcje (obejrzyj, zrób, przetestuj), nie abstrakcje (zrozum, przemyśl).

### Achievementy

- **Kreatywne** — nawiązujące do tematu, nie generyczne
- **Konkretne** — opisują nową umiejętność, nie "ukończyłeś quest"
- **Angażujące** — jak w grze: nazwy z charakterem

Przykłady dobrych achievementów:
- "Architekt Fundamentów" (po zrozumieniu basics)
- "Frontal Cortex" (po skonfigurowaniu system prompt)
- "Tkacz Sieci" (po połączeniu koncepcji)
- "Łowca Kontrowersji" (po znalezieniu contrarian views)

Przykłady złych achievementów:
- "Quest 1 ukończony" (generyczne)
- "Dobra robota" (puste)
- "Expert" (nierealistyczne po 30 min)

### Czas

- Realistyczne estymaty (raczej za dużo niż za mało)
- Oglądanie filmu = ~1.3x czas trwania (pauzy, notatki)
- Zadanie praktyczne = 10-20 min
- Cały quest = 15-45 min (sweet spot)
- Łączny czas quest chain = czas planu nauki + 20% na gamifikację

### Ton

- Jak tutorial do gry, nie podręcznik
- Polskie nazwy achievementów
- Bezpośredni zwrot do ucznia ("obejrzyj", "przetestuj", "sprawdź")
- Konkrety > abstrakcje
- Jeśli temat jest techniczny — analogie pomagają (styl Feynmana)

### Naming

- **Slug:** lowercase, polskie znaki → ASCII (ą→a, ć→c, ę→e, ł→l, ń→n, ó→o, ś→s, ź→z, ż→z), spacje → `-`, max 50 znaków
- **Nazwa pliku:** `YYYY-MM-DD_[slug].md`
- **Kolizja nazw:** jeśli plik istnieje → suffix `-v2`, `-v3` etc.
