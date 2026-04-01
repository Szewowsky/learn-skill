# Learn Skill — YouTube → NotebookLM → Gamifikowane Questy

![Learn Skill Banner](banner.png)

Skill do [Claude Code](https://claude.ai/code) który zamienia filmy z YouTube w strukturalny plan nauki z gamifikowanymi questami.

```
YouTube → NotebookLM → Plan nauki → Quest Chain → Feedback Loop (Quiz + Feynman)
```

## Co to robi

![Pipeline](pipeline.png)

1. **Szuka filmów** na YouTube na zadany temat (filtruje po views i długości)
2. **Tworzy notebook** w Google NotebookLM i dodaje filmy jako źródła
3. **Generuje plan nauki** — odpytuje NotebookLM jednym z 8 promptów (plan krok po kroku, plan na X dni, trend extraction, FAQ, syntetyzator, contrarian finder)
4. **Tworzy quest chain** — gamifikowane questy z achievementami, checkboxami i estymacją czasu
5. **Buduje feedback loop** — pre-generowane pytania quiz + Feynman probe per quest
6. **Sprawdza zrozumienie** (`/learn-review`) — quiz, Feynman probe, CLS scoring, adaptacja

## Dla kogo

- Używasz Claude Code (CLI, desktop, VS Code, JetBrains)
- Chcesz uczyć się z YouTube w uporządkowany sposób
- Lubisz gamifikację (questy, achievementy, progres tracking)
- Masz konto Google (potrzebne do NotebookLM)

## Wymagania

| Narzędzie | Po co | Instalacja |
|-----------|-------|------------|
| [Claude Code](https://claude.ai/code) | Uruchamianie skilla | [Instrukcja](https://docs.anthropic.com/en/docs/claude-code) |
| Python 3.x | Skrypt youtube_search.py | Zazwyczaj preinstalowany |
| [yt-dlp](https://github.com/yt-dlp/yt-dlp) | Szukanie filmów na YouTube | `brew install yt-dlp` |
| [notebooklm-py](https://github.com/teng-lin/notebooklm-py) | Interakcja z NotebookLM | `pipx install "notebooklm-py[browser]"` |
| Konto Google | Autoryzacja NotebookLM | Przeglądarka do OAuth |

## Instalacja

### Quick install

```bash
git clone https://github.com/Szewowsky/learn-skill.git
cd learn-skill
chmod +x install.sh
./install.sh /ścieżka/do/twojego/projektu
```

Installer:
- Kopiuje pliki do `.claude/skills/` i `.claude/commands/`
- Sprawdza czy masz yt-dlp i notebooklm
- Dodaje `learn-output/` do `.gitignore`
- Jest idempotentny (`--force` żeby nadpisać)

### Manual install

Jeśli wolisz ręcznie:

```bash
# W katalogu twojego projektu:
mkdir -p .claude/skills/learn/scripts .claude/skills/learn/references
mkdir -p .claude/skills/learn-review .claude/commands

# Skopiuj z repo learn-skill/:
cp learn/SKILL.md .claude/skills/learn/
cp learn/scripts/youtube_search.py .claude/skills/learn/scripts/
cp learn/references/*.md .claude/skills/learn/references/
cp learn-review/SKILL.md .claude/skills/learn-review/
cp commands/learn.md .claude/commands/
cp commands/learn-review.md .claude/commands/
```

### Update

```bash
cd learn-skill
git pull
./install.sh /ścieżka/do/projektu --force
```

### Uninstall

```bash
rm -rf .claude/skills/learn .claude/skills/learn-review
rm .claude/commands/learn.md .claude/commands/learn-review.md
```

## Pierwszy start

```bash
# 1. Zainstaluj zależności (jeśli nie masz)
brew install yt-dlp
pipx install "notebooklm-py[browser]"

# 2. Zaloguj się do Google (jednorazowo, otwiera przeglądarkę)
notebooklm login

# 3. Sprawdź czy działa
notebooklm auth check

# 4. Gotowe — w Claude Code wpisz:
/learn AI agents
```

## Użycie

### /learn [temat]

Główny flow — od szukania filmów do questów:

```
/learn Kubernetes dla początkujących
/learn prompt engineering techniques
/learn automatyzacja marketingu
```

Skill poprowadzi cię krok po kroku — wybierasz filmy, prompt, decydujesz czy chcesz questy.

### /learn-review [slug]

Sprawdza zrozumienie po ukończeniu questa:

```
/learn-review kubernetes-dla-poczatkujacych
/learn-review                                    # pokaże listę dostępnych planów
/learn-review ./learn-output/2026-03-28_ai-agents_feedback-loop.md  # ścieżka bezpośrednia
```

## Dostępne prompty do nauki

| # | Prompt | Co robi |
|---|--------|---------|
| 1 | Plan nauki krok po kroku | Roadmapa od basics do advanced z cytatami |
| 2 | Plan na X dni | Nauka rozłożona na dni (30-45 min/dzień) |
| 3 | Trend Extraction | Powtarzające się wątki z wielu filmów |
| 4 | FAQ (15 pytań) | Pytania z perspektywy: początkujący, praktyk, sceptyk |
| 5 | Syntetyzator wielu filmów | Zgody, różnice, luki między filmami |
| 6 | Contrarian Finder | Zaskakujące i sprzeczne z mainstreamem wnioski |

## Gamifikacja

Quest chain to plan nauki rozbity na sesje 15-45 min z:

- **Checkboxy** `- [ ]` — trackuj progres
- **Achievementy** — kreatywne nazwy po polsku ("Architekt Fundamentów", "Łowca Kontrowersji")
- **Estymacja czasu** — realistyczna (oglądanie = 1.3x film, zadanie = 10-20 min)
- **CLS Scoring** — Composite Learning Score = quiz × 0.4 + feynman × 0.6
- **Feedback loop** — pre-generowane pytania quiz + Feynman probe per quest

## Pliki wyjściowe

```
learn-output/
├── 2026-03-28_ai-agents.md                    # Quest chain
└── 2026-03-28_ai-agents_feedback-loop.md      # Stan nauki + pytania
```

Naming: `YYYY-MM-DD_[slug].md` — slug = lowercase, bez polskich znaków, max 50 znaków.
Kolizja: suffix `-v2`, `-v3` jeśli plik już istnieje.

## Konfiguracja

| Opcja | Jak ustawić | Default |
|-------|-------------|---------|
| Output directory | `export LEARN_OUTPUT_DIR=/ścieżka` | `./learn-output/` |

## Troubleshooting

| Problem | Rozwiązanie |
|---------|-------------|
| `notebooklm: command not found` | `pipx install "notebooklm-py[browser]"` |
| `yt-dlp: command not found` | `brew install yt-dlp` |
| Auth expired | `notebooklm login` (ponowna autoryzacja) |
| 0 wyników z YouTube | Spróbuj szerszy temat lub angielskie keywords |
| NotebookLM nie dodaje filmu | Film może być region-locked lub prywatny — pomiń |
| Rate limit Google | Poczekaj 5-10 min i spróbuj ponownie |
| Brak przeglądarki (SSH/WSL) | NotebookLM wymaga przeglądarki do OAuth — zaloguj się na maszynie z GUI |
| `/learn-review` nie znajduje planu | Podaj pełną ścieżkę lub sprawdź `learn-output/` |

## Prywatność i bezpieczeństwo

- **Auth tokens** — przechowywane lokalnie przez notebooklm CLI w `~/.notebooklm/`, NIE w repo
- **Pliki wyjściowe** — mogą zawierać prywatne notatki. Dodaj `learn-output/` do `.gitignore` (installer robi to automatycznie)
- **Skill nie wymaga API keys** — autoryzacja przez OAuth w przeglądarce
- **YouTube search** — tylko read-only zapytania, zero modyfikacji

## Ograniczenia

- Tylko YouTube jako źródło filmów (NotebookLM wspiera więcej, ale skill skupia się na YT)
- Wymaga przeglądarki do jednorazowego OAuth Google
- notebooklm-py korzysta z undocumented Google RPC API — aktywnie maintained (3k+ stars), ale może się zmienić
- Max 50 źródeł per notebook (limit NotebookLM Free)
- Przetwarzanie filmu w NotebookLM: 30-90 sekund per film
- **Wspierane:** macOS, Linux
- **Nietestowane:** WSL
- **Brak wsparcia:** natywny Windows

## Contributing

Issues i PR welcome. Przed PR:

1. Przetestuj `install.sh` na czystym katalogu
2. Sprawdź czy `/learn [temat]` przechodzi full flow
3. Opisz co zmieniłeś i dlaczego

## Licencja

MIT — szczegóły w [LICENSE](LICENSE).

## Autor

Robert Szewczyk — [LinkedIn](https://www.linkedin.com/in/szewczykrobert27/) | [YouTube](https://www.youtube.com/@skutecznieefektywny)
