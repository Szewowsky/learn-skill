# Review Prompts — Learn Skill (Feedback Loop)

Prompty do oceny zrozumienia tematu po ukończeniu questa.

---

## 1. Quiz Generator

Generuje 2-3 pytania otwarte na podstawie materiału z questa. Uruchamiany po quest generation (Krok 6 w learn SKILL) — pytania pre-generowane z NotebookLM.

```
Na podstawie materiału dotyczącego tego JEDNEGO tematu: [QUEST_TOPIC]

Wygeneruj dokładnie 3 pytania otwarte testujące ZROZUMIENIE (nie pamięć).

Zasady:
- Pytania muszą wymagać wyjaśnienia "dlaczego" lub "jak", nie "co to jest"
- Każde pytanie powinno testować inny aspekt: (1) mechanizm/zasada, (2) zastosowanie praktyczne, (3) porównanie/trade-off
- Odpowiedź na każde pytanie powinna zmieścić się w 2-4 zdaniach
- Nie pytaj o definicje ani fakty do zapamiętania
- Język: polski

Format output (JSON):
{
  "quest_topic": "[temat]",
  "questions": [
    {
      "id": 1,
      "type": "mechanism",
      "question": "[pytanie]",
      "expected_key_points": ["punkt 1", "punkt 2"],
      "source_hint": "[z którego fragmentu/filmu pochodzi odpowiedź]"
    },
    {
      "id": 2,
      "type": "application",
      "question": "[pytanie]",
      "expected_key_points": ["punkt 1", "punkt 2"],
      "source_hint": "[źródło]"
    },
    {
      "id": 3,
      "type": "tradeoff",
      "question": "[pytanie]",
      "expected_key_points": ["punkt 1", "punkt 2"],
      "source_hint": "[źródło]"
    }
  ]
}
```

---

## 2. Feynman Probe Generator

Wybiera najtrudniejszy koncept z questa i generuje probe do wyjaśnienia "kumplowi".

```
Z tematu [QUEST_TOPIC] wybierz JEDEN koncept który jest:
- Najłatwiejszy do źle zrozumienia (częste misconceptions)
- Lub najważniejszy dla dalszej nauki (fundament pod kolejne questy)

Sformułuj pytanie w stylu: "Wytłumacz [koncept] kumplowi który nie zna tematu, w 2-3 zdaniach."

Format output (JSON):
{
  "concept": "[wybrany koncept]",
  "why_this_one": "[dlaczego ten - 1 zdanie]",
  "probe_question": "Wytłumacz [koncept] kumplowi który nie zna tematu, w 2-3 zdaniach.",
  "grading_rubric": {
    "clarity": "Czy ktoś bez kontekstu zrozumiałby wyjaśnienie?",
    "completeness": "Czy pokrywa kluczowy mechanizm/zasadę?",
    "correctness": "Czy nie ma błędów merytorycznych?",
    "simplicity": "Czy unika żargonu i niepotrzebnej złożoności?"
  }
}
```

---

## 3. Answer Grader

Ocenia odpowiedzi na quiz i Feynman probe. Zwraca score i feedback.

### 3a. Quiz Grader

```
Oceń odpowiedź ucznia na pytanie quizowe.

Pytanie: [QUESTION]
Oczekiwane kluczowe punkty: [EXPECTED_KEY_POINTS]
Odpowiedź ucznia: [STUDENT_ANSWER]

Oceń w skali 0-100:
- 90-100: Pokrywa wszystkie kluczowe punkty, pokazuje głębokie zrozumienie
- 70-89: Pokrywa większość punktów, drobne braki
- 50-69: Częściowe zrozumienie, istotne luki
- 0-49: Błędne lub powierzchowne

Format output (JSON):
{
  "score": [0-100],
  "strengths": ["co dobrze"],
  "gaps": ["czego brakuje"],
  "feedback": "[1 zdanie — co warto doprecyzować]"
}
```

### 3b. Feynman Grader

```
Oceń wyjaśnienie Feynmana.

Koncept: [CONCEPT]
Wyjaśnienie ucznia: [STUDENT_EXPLANATION]

Oceń każdy wymiar osobno (0-100), potem wylicz średnią:

1. **Jasność** (clarity): Czy ktoś bez kontekstu zrozumiałby?
2. **Kompletność** (completeness): Czy pokrywa kluczowy mechanizm?
3. **Poprawność** (correctness): Czy nie ma błędów merytorycznych?
4. **Prostota** (simplicity): Czy unika żargonu i niepotrzebnej złożoności?

Format output (JSON):
{
  "scores": {
    "clarity": [0-100],
    "completeness": [0-100],
    "correctness": [0-100],
    "simplicity": [0-100]
  },
  "feynman_score": [średnia z 4 wymiarów],
  "best_part": "[co było najlepsze w wyjaśnieniu]",
  "improvement": "[1 zdanie — co poprawić]"
}
```

---

## Composite Learning Score (CLS)

```
CLS = quiz_avg × 0.4 + feynman_score × 0.6
```

| CLS | Wynik | Akcja |
|-----|-------|-------|
| >= 80% | PASSED | Achievement unlocked, następny quest |
| 60-79% | SOFT PASS | Przechodzi, wraca za 3 dni do powtórki |
| < 60% | FAILED | Adaptacja: /feynman na słabe koncepty, powtórz Review Gate |
